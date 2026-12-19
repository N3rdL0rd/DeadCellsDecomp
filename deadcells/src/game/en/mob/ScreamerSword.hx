// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class ScreamerSword extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.ScreamerSword);
    public static var __eclids: Array<Int> = [49729, 38538];

    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var scr: en.mob.Screamer;
    public var area: tool.Area;
    public var isActivated: Bool;

    public function new(scr: en.mob.Screamer, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }) {
        super(scr._level, 0, scr.cy);
        this.isActivated = false;
        this.scr = scr;
        this.inf = inf;
        super.disableAllPhysics(true);
        this.baseWeight = 0.0;
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.set_team(this._level.teamMob);
        this.isAlwaysUpdated = true;
    }

    public override function init(): Void {
        super.init();
        this.area = new tool.Area(24.0, cast(this.inf.props.height, Float) * 24.0);
        this.area.setRelativePos(this, 0.0, 0.0);
    }

    public function prepare(xp: Float): Void {
        this.cy = this.scr.cy;
        this.yr = this.scr.yr;
        super.setPosPixel(xp, (this.cy + this.yr) * 24.0);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return this.sprScaleY;
        }, function(_setV: Dynamic): Void {
            this.sprScaleY = cast(_setV, Float);
        }, null, 1.0, cast(this.inf.props.duration, Float) * 1000.0);
        var t: Tween = _tween;
        _tween.onUpdate = function(): Void { this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0; };
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(652214272, (cast(this.inf.props.duration, Float) + cast(this.inf.props.stayDuration, Float)) * this.cd.baseFps, false);
        this.isActivated = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "screamerSword", 0.5, cast 1, Const.DP_ROOM_MAIN_BACK, null, null, null);
        this.sprScaleY = 0.0;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleY = this.sprScaleY;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "goBackIn") {
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.sprScaleY;
            }, function(_setV: Dynamic): Void {
                this.sprScaleY = cast(_setV, Float);
            }, null, 0.0, cast(this.inf.props.duration, Float) * 1000.0);
            var t: Tween = _tween;
            _tween.onUpdate = function(): Void { this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0; };
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(658505728, (cast(this.inf.props.duration, Float) + 0.1) * this.cd.baseFps, false);
        }
        if (k == "disable") {
            this.isActivated = false;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.isActivated) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var36: tool.Team = this._team;
            e = var36.opponentsIterator.reset(var36);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var area2: tool.Area = this.area;
            var var41: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (area2.isCircle) {
                        var var14: Float;
                        if (area2.relativeTo == null) {
                            var14 = area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var19: Bool;
                        if (var14 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var71: Float;
                            if (area2.relativeTo == null) {
                                var71 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var71 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var19 = var71 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        var var23: Bool;
                        if (var19) {
                            var var102: Float;
                            if (area2.relativeTo == null) {
                                var102 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var102 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var102 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var23 = var102 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            var var159: Float;
                            if (area2.relativeTo == null) {
                                var159 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var159 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var159 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = var159 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var41 = false;
                        }
                    } else {
                        var var221: Float;
                        if (area2.relativeTo == null) {
                            var221 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var221 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var272: Bool;
                        if (var221 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx * 0.5) {
                            var var247: Float;
                            if (area2.relativeTo == null) {
                                var247 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var247 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var272 = var247 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx * 0.5;
                        } else {
                            var272 = false;
                        }
                        var var327: Bool;
                        if (var272) {
                            var var274: Float;
                            if (area2.relativeTo == null) {
                                var274 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var274 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var274 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var327 = var274 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var327 = false;
                        }
                        if (var327) {
                            var var329: Float;
                            if (area2.relativeTo == null) {
                                var329 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var329 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var329 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = var329 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var13: Float;
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var402: Float;
                        if (area2.relativeTo == null) {
                            var402 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var402 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var402 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var444: Float;
                        var444 = (e1.cx + e1.xr) * 24.0;
                        var var454: Float;
                        var454 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var41 = (var13 - var444) * (var13 - var444) + (var402 - var454) * (var402 - var454) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        var var482: Float;
                        if (area2.relativeTo == null) {
                            var482 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var482 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var540: Bool;
                        if ((e1.cx + e1.xr) * 24.0 >= var482 - area2.widPx * 0.5 - e1.radius * 0.75) {
                            var var512: Float;
                            if (area2.relativeTo == null) {
                                var512 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var512 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var540 = (e1.cx + e1.xr) * 24.0 < var512 + area2.widPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var540 = false;
                        }
                        var var598: Bool;
                        if (var540) {
                            var var543: Float;
                            if (area2.relativeTo == null) {
                                var543 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var543 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var543 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var598 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var543 - area2.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            var598 = false;
                        }
                        if (var598) {
                            var var601: Float;
                            if (area2.relativeTo == null) {
                                var601 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var601 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var601 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var601 + area2.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var41 = false;
                        }
                    }
                }
            } else {
                var41 = false;
            }
            if (var41 && !e1.cd._hasSetF(660602880, 0.5 * e1.cd.baseFps, false)) {
                var scr2: en.mob.Screamer = this.scr;
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.scr, this.inf.power, Std.int((scr2.brutalityTier + scr2.survivalTier + scr2.tacticTier) / 3.0));
                ad.addTag(7);
                ad.addTag(9);
                ad.addTag(14);
                tool.atk.AttackUtils.hit(ad, e1);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function getCLID(): Int {
        return en.mob.ScreamerSword.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var v: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.inf;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            if (v.chargeAnim != null) {
                fbits = fbits | 1;
            }
            if (v.chargeAnimSpd != null) {
                fbits = fbits | 2;
            }
            if (v.execAnim != null) {
                fbits = fbits | 4;
            }
            if (v.execAnimSpd != null) {
                fbits = fbits | 8;
            }
            if (v.fxId != null) {
                fbits = fbits | 16;
            }
            if (v.id != null) {
                fbits = fbits | 32;
            }
            if (v.power != null) {
                fbits = fbits | 64;
            }
            if (v.props != null) {
                fbits = fbits | 128;
            }
            if (v.sfxCharge != null) {
                fbits = fbits | 256;
            }
            if (v.sfxHit != null) {
                fbits = fbits | 512;
            }
            if (v.sfxRelease != null) {
                fbits = fbits | 1024;
            }
            var var61: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var61;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var61);
                @:privateAccess out5.pos += 4;
            }
            var var90: Int = (v.allowInAir ? 1 : 0);
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = var90;
            var var100: Int = (v.allowSameSkillNearby ? 1 : 0);
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = var100;
            var vBreachResistance: Float = v.breachResistance;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), vBreachResistance);
            } else {
                var bytesAlignBuffer: hl.Bytes;
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vBreachResistance);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
            var vCharge: Float = v.charge;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vCharge);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vCharge);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            if (fbits & 1 != 0) {
                var vChargeAnim: String;
                vChargeAnim = v.chargeAnim;
                if (vChargeAnim == null) {
                    var out10: haxe.io.BytesBuffer;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    var b7: hl.Bytes;
                    b7 = (@:privateAccess out10.b);
                    var pos7: Int;
                    pos7 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos7 + 1;
                    b7[pos7] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(vChargeAnim, null);
                    var var174: Int;
                    var174 = ofString2.length + 1;
                    if (var174 >= 0 && var174 < 128) {
                        var out11: haxe.io.BytesBuffer;
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        var b8: hl.Bytes;
                        b8 = (@:privateAccess out11.b);
                        var pos8: Int;
                        pos8 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos8 + 1;
                        b8[pos8] = var174;
                    } else {
                        var out12: haxe.io.BytesBuffer;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        var b9: hl.Bytes;
                        b9 = (@:privateAccess out12.b);
                        var pos9: Int;
                        pos9 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos9 + 1;
                        b9[pos9] = 128;
                        var out13: haxe.io.BytesBuffer;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var174);
                        @:privateAccess out13.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
            if (fbits & 2 != 0) {
                if (v.chargeAnimSpd == null) {
                    var out14: haxe.io.BytesBuffer;
                    out14 = __ctx.out;
                    if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                        (@:privateAccess out14.__expand(0));
                    }
                    var b10: hl.Bytes;
                    b10 = (@:privateAccess out14.b);
                    var pos10: Int;
                    pos10 = (@:privateAccess out14.pos);
                    @:privateAccess out14.pos = pos10 + 1;
                    b10[pos10] = 0;
                } else {
                    var out15: haxe.io.BytesBuffer;
                    out15 = __ctx.out;
                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                        (@:privateAccess out15.__expand(0));
                    }
                    var b11: hl.Bytes;
                    b11 = (@:privateAccess out15.b);
                    var pos11: Int;
                    pos11 = (@:privateAccess out15.pos);
                    @:privateAccess out15.pos = pos11 + 1;
                    b11[pos11] = 1;
                    var vChargeAnimSpd: Float;
                    vChargeAnimSpd = cast(v.chargeAnimSpd, Float);
                    var out16: haxe.io.BytesBuffer;
                    out16 = __ctx.out;
                    if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                        (@:privateAccess out16.__expand(0));
                    }
                    if ((@:privateAccess out16.pos) & 3 == 0) {
                        (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), vChargeAnimSpd);
                    } else {
                        var bytesAlignBuffer3: hl.Bytes;
                        bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer3.setF32(0, vChargeAnimSpd);
                        ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out16.pos += 4;
                }
            }
            var vCoolDown: Float = v.coolDown;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            if ((@:privateAccess out17.pos) & 3 == 0) {
                (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), vCoolDown);
            } else {
                var bytesAlignBuffer4: hl.Bytes;
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vCoolDown);
                ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out17.pos += 4;
            var var287: Int = (v.disableAnnounceFx ? 1 : 0);
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out18.b);
            var pos12: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos12 + 1;
            b12[pos12] = var287;
            if (fbits & 4 != 0) {
                var vExecAnim: String;
                vExecAnim = v.execAnim;
                if (vExecAnim == null) {
                    var out19: haxe.io.BytesBuffer;
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    var b13: hl.Bytes;
                    b13 = (@:privateAccess out19.b);
                    var pos13: Int;
                    pos13 = (@:privateAccess out19.pos);
                    @:privateAccess out19.pos = pos13 + 1;
                    b13[pos13] = 0;
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(vExecAnim, null);
                    var var313: Int;
                    var313 = ofString3.length + 1;
                    if (var313 >= 0 && var313 < 128) {
                        var out20: haxe.io.BytesBuffer;
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        var b14: hl.Bytes;
                        b14 = (@:privateAccess out20.b);
                        var pos14: Int;
                        pos14 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos14 + 1;
                        b14[pos14] = var313;
                    } else {
                        var out21: haxe.io.BytesBuffer;
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                            (@:privateAccess out21.__expand(0));
                        }
                        var b15: hl.Bytes;
                        b15 = (@:privateAccess out21.b);
                        var pos15: Int;
                        pos15 = (@:privateAccess out21.pos);
                        @:privateAccess out21.pos = pos15 + 1;
                        b15[pos15] = 128;
                        var out22: haxe.io.BytesBuffer;
                        out22 = __ctx.out;
                        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                            (@:privateAccess out22.__expand(0));
                        }
                        (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var313);
                        @:privateAccess out22.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 8 != 0) {
                if (v.execAnimSpd == null) {
                    var out23: haxe.io.BytesBuffer;
                    out23 = __ctx.out;
                    if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                        (@:privateAccess out23.__expand(0));
                    }
                    var b16: hl.Bytes;
                    b16 = (@:privateAccess out23.b);
                    var pos16: Int;
                    pos16 = (@:privateAccess out23.pos);
                    @:privateAccess out23.pos = pos16 + 1;
                    b16[pos16] = 0;
                } else {
                    var out24: haxe.io.BytesBuffer;
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    var b17: hl.Bytes;
                    b17 = (@:privateAccess out24.b);
                    var pos17: Int;
                    pos17 = (@:privateAccess out24.pos);
                    @:privateAccess out24.pos = pos17 + 1;
                    b17[pos17] = 1;
                    var vExecAnimSpd: Float;
                    vExecAnimSpd = cast(v.execAnimSpd, Float);
                    var out25: haxe.io.BytesBuffer;
                    out25 = __ctx.out;
                    if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                        (@:privateAccess out25.__expand(0));
                    }
                    if ((@:privateAccess out25.pos) & 3 == 0) {
                        (@:privateAccess out25.b).setF32((@:privateAccess out25.pos), vExecAnimSpd);
                    } else {
                        var bytesAlignBuffer5: hl.Bytes;
                        bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer5.setF32(0, vExecAnimSpd);
                        ((@:privateAccess out25.b)).blit((@:privateAccess out25.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out25.pos += 4;
                }
            }
            if (fbits & 16 != 0) {
                var vFxId: String;
                vFxId = v.fxId;
                if (vFxId == null) {
                    var out26: haxe.io.BytesBuffer;
                    out26 = __ctx.out;
                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                        (@:privateAccess out26.__expand(0));
                    }
                    var b18: hl.Bytes;
                    b18 = (@:privateAccess out26.b);
                    var pos18: Int;
                    pos18 = (@:privateAccess out26.pos);
                    @:privateAccess out26.pos = pos18 + 1;
                    b18[pos18] = 0;
                } else {
                    var ofString4: haxe.io.Bytes;
                    ofString4 = haxe.io.Bytes.ofString(vFxId, null);
                    var var415: Int;
                    var415 = ofString4.length + 1;
                    if (var415 >= 0 && var415 < 128) {
                        var out27: haxe.io.BytesBuffer;
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        var b19: hl.Bytes;
                        b19 = (@:privateAccess out27.b);
                        var pos19: Int;
                        pos19 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos19 + 1;
                        b19[pos19] = var415;
                    } else {
                        var out28: haxe.io.BytesBuffer;
                        out28 = __ctx.out;
                        if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                            (@:privateAccess out28.__expand(0));
                        }
                        var b20: hl.Bytes;
                        b20 = (@:privateAccess out28.b);
                        var pos20: Int;
                        pos20 = (@:privateAccess out28.pos);
                        @:privateAccess out28.pos = pos20 + 1;
                        b20[pos20] = 128;
                        var out29: haxe.io.BytesBuffer;
                        out29 = __ctx.out;
                        if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                            (@:privateAccess out29.__expand(0));
                        }
                        (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), var415);
                        @:privateAccess out29.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
            var vHitFrame: Int = v.hitFrame;
            if (vHitFrame >= 0 && vHitFrame < 128) {
                var out30: haxe.io.BytesBuffer;
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                var b21: hl.Bytes;
                b21 = (@:privateAccess out30.b);
                var pos21: Int;
                pos21 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos21 + 1;
                b21[pos21] = vHitFrame;
            } else {
                var out31: haxe.io.BytesBuffer;
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out31.b);
                var pos22: Int;
                pos22 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos22 + 1;
                b22[pos22] = 128;
                var out32: haxe.io.BytesBuffer;
                out32 = __ctx.out;
                if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                    (@:privateAccess out32.__expand(0));
                }
                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), vHitFrame);
                @:privateAccess out32.pos += 4;
            }
            if (fbits & 32 != 0) {
                var vId: String;
                vId = v.id;
                if (vId == null) {
                    var out33: haxe.io.BytesBuffer;
                    out33 = __ctx.out;
                    if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                        (@:privateAccess out33.__expand(0));
                    }
                    var b23: hl.Bytes;
                    b23 = (@:privateAccess out33.b);
                    var pos23: Int;
                    pos23 = (@:privateAccess out33.pos);
                    @:privateAccess out33.pos = pos23 + 1;
                    b23[pos23] = 0;
                } else {
                    var ofString5: haxe.io.Bytes;
                    ofString5 = haxe.io.Bytes.ofString(vId, null);
                    var var498: Int;
                    var498 = ofString5.length + 1;
                    if (var498 >= 0 && var498 < 128) {
                        var out34: haxe.io.BytesBuffer;
                        out34 = __ctx.out;
                        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                            (@:privateAccess out34.__expand(0));
                        }
                        var b24: hl.Bytes;
                        b24 = (@:privateAccess out34.b);
                        var pos24: Int;
                        pos24 = (@:privateAccess out34.pos);
                        @:privateAccess out34.pos = pos24 + 1;
                        b24[pos24] = var498;
                    } else {
                        var out35: haxe.io.BytesBuffer;
                        out35 = __ctx.out;
                        if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                            (@:privateAccess out35.__expand(0));
                        }
                        var b25: hl.Bytes;
                        b25 = (@:privateAccess out35.b);
                        var pos25: Int;
                        pos25 = (@:privateAccess out35.pos);
                        @:privateAccess out35.pos = pos25 + 1;
                        b25[pos25] = 128;
                        var out36: haxe.io.BytesBuffer;
                        out36 = __ctx.out;
                        if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                            (@:privateAccess out36.__expand(0));
                        }
                        (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), var498);
                        @:privateAccess out36.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                }
            }
            var var534: Int = (v.ignoreGlobalCD ? 1 : 0);
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out37.b);
            var pos26: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos26 + 1;
            b26[pos26] = var534;
            var vLockAiAfter: Float = v.lockAiAfter;
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                (@:privateAccess out38.__expand(0));
            }
            if ((@:privateAccess out38.pos) & 3 == 0) {
                (@:privateAccess out38.b).setF32((@:privateAccess out38.pos), vLockAiAfter);
            } else {
                var bytesAlignBuffer6: hl.Bytes;
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, vLockAiAfter);
                ((@:privateAccess out38.b)).blit((@:privateAccess out38.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out38.pos += 4;
            var var571: Int = (v.manual ? 1 : 0);
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out39.b);
            var pos27: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos27 + 1;
            b27[pos27] = var571;
            if (fbits & 64 != 0) {
                __ctx.addDynamic(v.power);
            }
            if (fbits & 128 != 0) {
                var v1: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                v1 = v.props;
                if (v1 == null) {
                    var out40: haxe.io.BytesBuffer;
                    out40 = __ctx.out;
                    if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                        (@:privateAccess out40.__expand(0));
                    }
                    var b28: hl.Bytes;
                    b28 = (@:privateAccess out40.b);
                    var pos28: Int;
                    pos28 = (@:privateAccess out40.pos);
                    @:privateAccess out40.pos = pos28 + 1;
                    b28[pos28] = 0;
                } else {
                    var fbits1: Int;
                    fbits1 = 0;
                    if (v1.ang != null) {
                        fbits1 = fbits1 | 1;
                    }
                    if (v1.bump != null) {
                        fbits1 = fbits1 | 2;
                    }
                    if (v1.canCancelOtherSkills != null) {
                        fbits1 = fbits1 | 4;
                    }
                    if (v1.canTriggerThroughWall != null) {
                        fbits1 = fbits1 | 8;
                    }
                    if (v1.chance != null) {
                        fbits1 = fbits1 | 16;
                    }
                    if (v1.count != null) {
                        fbits1 = fbits1 | 32;
                    }
                    if (v1.delay != null) {
                        fbits1 = fbits1 | 64;
                    }
                    if (v1.distance != null) {
                        fbits1 = fbits1 | 128;
                    }
                    if (v1.dps != null) {
                        fbits1 = fbits1 | 256;
                    }
                    if (v1.duration != null) {
                        fbits1 = fbits1 | 512;
                    }
                    if (v1.duration2 != null) {
                        fbits1 = fbits1 | 1024;
                    }
                    if (v1.effectCD != null) {
                        fbits1 = fbits1 | 2048;
                    }
                    if (v1.frict != null) {
                        fbits1 = fbits1 | 4096;
                    }
                    if (v1.height != null) {
                        fbits1 = fbits1 | 8192;
                    }
                    if (v1.life != null) {
                        fbits1 = fbits1 | 16384;
                    }
                    if (v1.lock != null) {
                        fbits1 = fbits1 | 32768;
                    }
                    if (v1.max != null) {
                        fbits1 = fbits1 | 65536;
                    }
                    if (v1.mob != null) {
                        fbits1 = fbits1 | 131072;
                    }
                    if (v1.move != null) {
                        fbits1 = fbits1 | 262144;
                    }
                    if (v1.power2 != null) {
                        fbits1 = fbits1 | 524288;
                    }
                    if (v1.range != null) {
                        fbits1 = fbits1 | 1048576;
                    }
                    if (v1.speed != null) {
                        fbits1 = fbits1 | 2097152;
                    }
                    if (v1.stayDuration != null) {
                        fbits1 = fbits1 | 4194304;
                    }
                    if (v1.stunTime != null) {
                        fbits1 = fbits1 | 8388608;
                    }
                    if (v1.tick != null) {
                        fbits1 = fbits1 | 16777216;
                    }
                    if (v1.triggerDelay != null) {
                        fbits1 = fbits1 | 33554432;
                    }
                    if (v1.triggerDelay2 != null) {
                        fbits1 = fbits1 | 67108864;
                    }
                    if (v1.triggerDistance != null) {
                        fbits1 = fbits1 | 134217728;
                    }
                    if (v1.width != null) {
                        fbits1 = fbits1 | 268435456;
                    }
                    if (v1.x != null) {
                        fbits1 = fbits1 | 536870912;
                    }
                    if (v1.y != null) {
                        fbits1 = fbits1 | 1073741824;
                    }
                    var var688: Int;
                    var688 = fbits1 + 1;
                    if (fbits1 + 1 >= 0 && fbits1 + 1 < 128) {
                        var out41: haxe.io.BytesBuffer;
                        out41 = __ctx.out;
                        if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                            (@:privateAccess out41.__expand(0));
                        }
                        var b29: hl.Bytes;
                        b29 = (@:privateAccess out41.b);
                        var pos29: Int;
                        pos29 = (@:privateAccess out41.pos);
                        @:privateAccess out41.pos = pos29 + 1;
                        b29[pos29] = var688;
                    } else {
                        var out42: haxe.io.BytesBuffer;
                        out42 = __ctx.out;
                        if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                            (@:privateAccess out42.__expand(0));
                        }
                        var b30: hl.Bytes;
                        b30 = (@:privateAccess out42.b);
                        var pos30: Int;
                        pos30 = (@:privateAccess out42.pos);
                        @:privateAccess out42.pos = pos30 + 1;
                        b30[pos30] = 128;
                        var out43: haxe.io.BytesBuffer;
                        out43 = __ctx.out;
                        if ((@:privateAccess out43.size) < (@:privateAccess out43.pos) + 4) {
                            (@:privateAccess out43.__expand(0));
                        }
                        (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), var688);
                        @:privateAccess out43.pos += 4;
                    }
                    if (fbits1 & 1 != 0) {
                        if (v1.ang == null) {
                            var out44: haxe.io.BytesBuffer;
                            out44 = __ctx.out;
                            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                (@:privateAccess out44.__expand(0));
                            }
                            var b31: hl.Bytes;
                            b31 = (@:privateAccess out44.b);
                            var pos31: Int;
                            pos31 = (@:privateAccess out44.pos);
                            @:privateAccess out44.pos = pos31 + 1;
                            b31[pos31] = 0;
                        } else {
                            var out45: haxe.io.BytesBuffer;
                            out45 = __ctx.out;
                            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                (@:privateAccess out45.__expand(0));
                            }
                            var b32: hl.Bytes;
                            b32 = (@:privateAccess out45.b);
                            var pos32: Int;
                            pos32 = (@:privateAccess out45.pos);
                            @:privateAccess out45.pos = pos32 + 1;
                            b32[pos32] = 1;
                            var v1Ang: Float;
                            v1Ang = cast(v1.ang, Float);
                            var out46: haxe.io.BytesBuffer;
                            out46 = __ctx.out;
                            if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                                (@:privateAccess out46.__expand(0));
                            }
                            if ((@:privateAccess out46.pos) & 3 == 0) {
                                (@:privateAccess out46.b).setF32((@:privateAccess out46.pos), v1Ang);
                            } else {
                                var bytesAlignBuffer7: hl.Bytes;
                                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer7.setF32(0, v1Ang);
                                ((@:privateAccess out46.b)).blit((@:privateAccess out46.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out46.pos += 4;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (v1.bump == null) {
                            var out47: haxe.io.BytesBuffer;
                            out47 = __ctx.out;
                            if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                                (@:privateAccess out47.__expand(0));
                            }
                            var b33: hl.Bytes;
                            b33 = (@:privateAccess out47.b);
                            var pos33: Int;
                            pos33 = (@:privateAccess out47.pos);
                            @:privateAccess out47.pos = pos33 + 1;
                            b33[pos33] = 0;
                        } else {
                            var out48: haxe.io.BytesBuffer;
                            out48 = __ctx.out;
                            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                (@:privateAccess out48.__expand(0));
                            }
                            var b34: hl.Bytes;
                            b34 = (@:privateAccess out48.b);
                            var pos34: Int;
                            pos34 = (@:privateAccess out48.pos);
                            @:privateAccess out48.pos = pos34 + 1;
                            b34[pos34] = 1;
                            var v1Bump: Float;
                            v1Bump = cast(v1.bump, Float);
                            var out49: haxe.io.BytesBuffer;
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.size) < (@:privateAccess out49.pos) + 4) {
                                (@:privateAccess out49.__expand(0));
                            }
                            if ((@:privateAccess out49.pos) & 3 == 0) {
                                (@:privateAccess out49.b).setF32((@:privateAccess out49.pos), v1Bump);
                            } else {
                                var bytesAlignBuffer8: hl.Bytes;
                                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer8.setF32(0, v1Bump);
                                ((@:privateAccess out49.b)).blit((@:privateAccess out49.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out49.pos += 4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        if (v1.canCancelOtherSkills == null) {
                            var out50: haxe.io.BytesBuffer;
                            out50 = __ctx.out;
                            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                (@:privateAccess out50.__expand(0));
                            }
                            var b35: hl.Bytes;
                            b35 = (@:privateAccess out50.b);
                            var pos35: Int;
                            pos35 = (@:privateAccess out50.pos);
                            @:privateAccess out50.pos = pos35 + 1;
                            b35[pos35] = 0;
                        } else {
                            var out51: haxe.io.BytesBuffer;
                            out51 = __ctx.out;
                            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                (@:privateAccess out51.__expand(0));
                            }
                            var b36: hl.Bytes;
                            b36 = (@:privateAccess out51.b);
                            var pos36: Int;
                            pos36 = (@:privateAccess out51.pos);
                            @:privateAccess out51.pos = pos36 + 1;
                            b36[pos36] = 1;
                            var var842: Int;
                            var842 = (cast(v1.canCancelOtherSkills, Bool) ? 1 : 0);
                            var out52: haxe.io.BytesBuffer;
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                                (@:privateAccess out52.__expand(0));
                            }
                            var b37: hl.Bytes;
                            b37 = (@:privateAccess out52.b);
                            var pos37: Int;
                            pos37 = (@:privateAccess out52.pos);
                            @:privateAccess out52.pos = pos37 + 1;
                            b37[pos37] = var842;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        if (v1.canTriggerThroughWall == null) {
                            var out53: haxe.io.BytesBuffer;
                            out53 = __ctx.out;
                            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                (@:privateAccess out53.__expand(0));
                            }
                            var b38: hl.Bytes;
                            b38 = (@:privateAccess out53.b);
                            var pos38: Int;
                            pos38 = (@:privateAccess out53.pos);
                            @:privateAccess out53.pos = pos38 + 1;
                            b38[pos38] = 0;
                        } else {
                            var out54: haxe.io.BytesBuffer;
                            out54 = __ctx.out;
                            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                (@:privateAccess out54.__expand(0));
                            }
                            var b39: hl.Bytes;
                            b39 = (@:privateAccess out54.b);
                            var pos39: Int;
                            pos39 = (@:privateAccess out54.pos);
                            @:privateAccess out54.pos = pos39 + 1;
                            b39[pos39] = 1;
                            var var875: Int;
                            var875 = (cast(v1.canTriggerThroughWall, Bool) ? 1 : 0);
                            var out55: haxe.io.BytesBuffer;
                            out55 = __ctx.out;
                            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                                (@:privateAccess out55.__expand(0));
                            }
                            var b40: hl.Bytes;
                            b40 = (@:privateAccess out55.b);
                            var pos40: Int;
                            pos40 = (@:privateAccess out55.pos);
                            @:privateAccess out55.pos = pos40 + 1;
                            b40[pos40] = var875;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (v1.chance == null) {
                            var out56: haxe.io.BytesBuffer;
                            out56 = __ctx.out;
                            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                (@:privateAccess out56.__expand(0));
                            }
                            var b41: hl.Bytes;
                            b41 = (@:privateAccess out56.b);
                            var pos41: Int;
                            pos41 = (@:privateAccess out56.pos);
                            @:privateAccess out56.pos = pos41 + 1;
                            b41[pos41] = 0;
                        } else {
                            var out57: haxe.io.BytesBuffer;
                            out57 = __ctx.out;
                            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                (@:privateAccess out57.__expand(0));
                            }
                            var b42: hl.Bytes;
                            b42 = (@:privateAccess out57.b);
                            var pos42: Int;
                            pos42 = (@:privateAccess out57.pos);
                            @:privateAccess out57.pos = pos42 + 1;
                            b42[pos42] = 1;
                            var v1Chance: Float;
                            v1Chance = cast(v1.chance, Float);
                            var out58: haxe.io.BytesBuffer;
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                                (@:privateAccess out58.__expand(0));
                            }
                            if ((@:privateAccess out58.pos) & 3 == 0) {
                                (@:privateAccess out58.b).setF32((@:privateAccess out58.pos), v1Chance);
                            } else {
                                var bytesAlignBuffer9: hl.Bytes;
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer9.setF32(0, v1Chance);
                                ((@:privateAccess out58.b)).blit((@:privateAccess out58.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out58.pos += 4;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        if (v1.count == null) {
                            var out59: haxe.io.BytesBuffer;
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            var b43: hl.Bytes;
                            b43 = (@:privateAccess out59.b);
                            var pos43: Int;
                            pos43 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos43 + 1;
                            b43[pos43] = 0;
                        } else {
                            var out60: haxe.io.BytesBuffer;
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                (@:privateAccess out60.__expand(0));
                            }
                            var b44: hl.Bytes;
                            b44 = (@:privateAccess out60.b);
                            var pos44: Int;
                            pos44 = (@:privateAccess out60.pos);
                            @:privateAccess out60.pos = pos44 + 1;
                            b44[pos44] = 1;
                            var v1Count: Int;
                            v1Count = cast(v1.count, Int);
                            if (v1Count >= 0 && v1Count < 128) {
                                var out61: haxe.io.BytesBuffer;
                                out61 = __ctx.out;
                                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                    (@:privateAccess out61.__expand(0));
                                }
                                var b45: hl.Bytes;
                                b45 = (@:privateAccess out61.b);
                                var pos45: Int;
                                pos45 = (@:privateAccess out61.pos);
                                @:privateAccess out61.pos = pos45 + 1;
                                b45[pos45] = v1Count;
                            } else {
                                var out62: haxe.io.BytesBuffer;
                                out62 = __ctx.out;
                                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                    (@:privateAccess out62.__expand(0));
                                }
                                var b46: hl.Bytes;
                                b46 = (@:privateAccess out62.b);
                                var pos46: Int;
                                pos46 = (@:privateAccess out62.pos);
                                @:privateAccess out62.pos = pos46 + 1;
                                b46[pos46] = 128;
                                var out63: haxe.io.BytesBuffer;
                                out63 = __ctx.out;
                                if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                                    (@:privateAccess out63.__expand(0));
                                }
                                (@:privateAccess out63.b).setI32((@:privateAccess out63.pos), v1Count);
                                @:privateAccess out63.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        if (v1.delay == null) {
                            var out64: haxe.io.BytesBuffer;
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            var b47: hl.Bytes;
                            b47 = (@:privateAccess out64.b);
                            var pos47: Int;
                            pos47 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos47 + 1;
                            b47[pos47] = 0;
                        } else {
                            var out65: haxe.io.BytesBuffer;
                            out65 = __ctx.out;
                            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                (@:privateAccess out65.__expand(0));
                            }
                            var b48: hl.Bytes;
                            b48 = (@:privateAccess out65.b);
                            var pos48: Int;
                            pos48 = (@:privateAccess out65.pos);
                            @:privateAccess out65.pos = pos48 + 1;
                            b48[pos48] = 1;
                            var v1Delay: Float;
                            v1Delay = cast(v1.delay, Float);
                            var out66: haxe.io.BytesBuffer;
                            out66 = __ctx.out;
                            if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                                (@:privateAccess out66.__expand(0));
                            }
                            if ((@:privateAccess out66.pos) & 3 == 0) {
                                (@:privateAccess out66.b).setF32((@:privateAccess out66.pos), v1Delay);
                            } else {
                                var bytesAlignBuffer10: hl.Bytes;
                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer10.setF32(0, v1Delay);
                                ((@:privateAccess out66.b)).blit((@:privateAccess out66.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out66.pos += 4;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (v1.distance == null) {
                            var out67: haxe.io.BytesBuffer;
                            out67 = __ctx.out;
                            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                                (@:privateAccess out67.__expand(0));
                            }
                            var b49: hl.Bytes;
                            b49 = (@:privateAccess out67.b);
                            var pos49: Int;
                            pos49 = (@:privateAccess out67.pos);
                            @:privateAccess out67.pos = pos49 + 1;
                            b49[pos49] = 0;
                        } else {
                            var out68: haxe.io.BytesBuffer;
                            out68 = __ctx.out;
                            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                                (@:privateAccess out68.__expand(0));
                            }
                            var b50: hl.Bytes;
                            b50 = (@:privateAccess out68.b);
                            var pos50: Int;
                            pos50 = (@:privateAccess out68.pos);
                            @:privateAccess out68.pos = pos50 + 1;
                            b50[pos50] = 1;
                            var v1Distance: Float;
                            v1Distance = cast(v1.distance, Float);
                            var out69: haxe.io.BytesBuffer;
                            out69 = __ctx.out;
                            if ((@:privateAccess out69.size) < (@:privateAccess out69.pos) + 4) {
                                (@:privateAccess out69.__expand(0));
                            }
                            if ((@:privateAccess out69.pos) & 3 == 0) {
                                (@:privateAccess out69.b).setF32((@:privateAccess out69.pos), v1Distance);
                            } else {
                                var bytesAlignBuffer11: hl.Bytes;
                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer11.setF32(0, v1Distance);
                                ((@:privateAccess out69.b)).blit((@:privateAccess out69.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out69.pos += 4;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        if (v1.dps == null) {
                            var out70: haxe.io.BytesBuffer;
                            out70 = __ctx.out;
                            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                (@:privateAccess out70.__expand(0));
                            }
                            var b51: hl.Bytes;
                            b51 = (@:privateAccess out70.b);
                            var pos51: Int;
                            pos51 = (@:privateAccess out70.pos);
                            @:privateAccess out70.pos = pos51 + 1;
                            b51[pos51] = 0;
                        } else {
                            var out71: haxe.io.BytesBuffer;
                            out71 = __ctx.out;
                            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                                (@:privateAccess out71.__expand(0));
                            }
                            var b52: hl.Bytes;
                            b52 = (@:privateAccess out71.b);
                            var pos52: Int;
                            pos52 = (@:privateAccess out71.pos);
                            @:privateAccess out71.pos = pos52 + 1;
                            b52[pos52] = 1;
                            var v1Dps: Int;
                            v1Dps = cast(v1.dps, Int);
                            if (v1Dps >= 0 && v1Dps < 128) {
                                var out72: haxe.io.BytesBuffer;
                                out72 = __ctx.out;
                                if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                    (@:privateAccess out72.__expand(0));
                                }
                                var b53: hl.Bytes;
                                b53 = (@:privateAccess out72.b);
                                var pos53: Int;
                                pos53 = (@:privateAccess out72.pos);
                                @:privateAccess out72.pos = pos53 + 1;
                                b53[pos53] = v1Dps;
                            } else {
                                var out73: haxe.io.BytesBuffer;
                                out73 = __ctx.out;
                                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                    (@:privateAccess out73.__expand(0));
                                }
                                var b54: hl.Bytes;
                                b54 = (@:privateAccess out73.b);
                                var pos54: Int;
                                pos54 = (@:privateAccess out73.pos);
                                @:privateAccess out73.pos = pos54 + 1;
                                b54[pos54] = 128;
                                var out74: haxe.io.BytesBuffer;
                                out74 = __ctx.out;
                                if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                                    (@:privateAccess out74.__expand(0));
                                }
                                (@:privateAccess out74.b).setI32((@:privateAccess out74.pos), v1Dps);
                                @:privateAccess out74.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        if (v1.duration == null) {
                            var out75: haxe.io.BytesBuffer;
                            out75 = __ctx.out;
                            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                                (@:privateAccess out75.__expand(0));
                            }
                            var b55: hl.Bytes;
                            b55 = (@:privateAccess out75.b);
                            var pos55: Int;
                            pos55 = (@:privateAccess out75.pos);
                            @:privateAccess out75.pos = pos55 + 1;
                            b55[pos55] = 0;
                        } else {
                            var out76: haxe.io.BytesBuffer;
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                (@:privateAccess out76.__expand(0));
                            }
                            var b56: hl.Bytes;
                            b56 = (@:privateAccess out76.b);
                            var pos56: Int;
                            pos56 = (@:privateAccess out76.pos);
                            @:privateAccess out76.pos = pos56 + 1;
                            b56[pos56] = 1;
                            var v1Duration: Float;
                            v1Duration = cast(v1.duration, Float);
                            var out77: haxe.io.BytesBuffer;
                            out77 = __ctx.out;
                            if ((@:privateAccess out77.size) < (@:privateAccess out77.pos) + 4) {
                                (@:privateAccess out77.__expand(0));
                            }
                            if ((@:privateAccess out77.pos) & 3 == 0) {
                                (@:privateAccess out77.b).setF32((@:privateAccess out77.pos), v1Duration);
                            } else {
                                var bytesAlignBuffer12: hl.Bytes;
                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer12.setF32(0, v1Duration);
                                ((@:privateAccess out77.b)).blit((@:privateAccess out77.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out77.pos += 4;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (v1.duration2 == null) {
                            var out78: haxe.io.BytesBuffer;
                            out78 = __ctx.out;
                            if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                (@:privateAccess out78.__expand(0));
                            }
                            var b57: hl.Bytes;
                            b57 = (@:privateAccess out78.b);
                            var pos57: Int;
                            pos57 = (@:privateAccess out78.pos);
                            @:privateAccess out78.pos = pos57 + 1;
                            b57[pos57] = 0;
                        } else {
                            var out79: haxe.io.BytesBuffer;
                            out79 = __ctx.out;
                            if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                                (@:privateAccess out79.__expand(0));
                            }
                            var b58: hl.Bytes;
                            b58 = (@:privateAccess out79.b);
                            var pos58: Int;
                            pos58 = (@:privateAccess out79.pos);
                            @:privateAccess out79.pos = pos58 + 1;
                            b58[pos58] = 1;
                            var v1Duration2: Float;
                            v1Duration2 = cast(v1.duration2, Float);
                            var out80: haxe.io.BytesBuffer;
                            out80 = __ctx.out;
                            if ((@:privateAccess out80.size) < (@:privateAccess out80.pos) + 4) {
                                (@:privateAccess out80.__expand(0));
                            }
                            if ((@:privateAccess out80.pos) & 3 == 0) {
                                (@:privateAccess out80.b).setF32((@:privateAccess out80.pos), v1Duration2);
                            } else {
                                var bytesAlignBuffer13: hl.Bytes;
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer13.setF32(0, v1Duration2);
                                ((@:privateAccess out80.b)).blit((@:privateAccess out80.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out80.pos += 4;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (v1.effectCD == null) {
                            var out81: haxe.io.BytesBuffer;
                            out81 = __ctx.out;
                            if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                (@:privateAccess out81.__expand(0));
                            }
                            var b59: hl.Bytes;
                            b59 = (@:privateAccess out81.b);
                            var pos59: Int;
                            pos59 = (@:privateAccess out81.pos);
                            @:privateAccess out81.pos = pos59 + 1;
                            b59[pos59] = 0;
                        } else {
                            var out82: haxe.io.BytesBuffer;
                            out82 = __ctx.out;
                            if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                                (@:privateAccess out82.__expand(0));
                            }
                            var b60: hl.Bytes;
                            b60 = (@:privateAccess out82.b);
                            var pos60: Int;
                            pos60 = (@:privateAccess out82.pos);
                            @:privateAccess out82.pos = pos60 + 1;
                            b60[pos60] = 1;
                            var v1EffectCD: Float;
                            v1EffectCD = cast(v1.effectCD, Float);
                            var out83: haxe.io.BytesBuffer;
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                                (@:privateAccess out83.__expand(0));
                            }
                            if ((@:privateAccess out83.pos) & 3 == 0) {
                                (@:privateAccess out83.b).setF32((@:privateAccess out83.pos), v1EffectCD);
                            } else {
                                var bytesAlignBuffer14: hl.Bytes;
                                bytesAlignBuffer14 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer14.setF32(0, v1EffectCD);
                                ((@:privateAccess out83.b)).blit((@:privateAccess out83.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out83.pos += 4;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (v1.frict == null) {
                            var out84: haxe.io.BytesBuffer;
                            out84 = __ctx.out;
                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                (@:privateAccess out84.__expand(0));
                            }
                            var b61: hl.Bytes;
                            b61 = (@:privateAccess out84.b);
                            var pos61: Int;
                            pos61 = (@:privateAccess out84.pos);
                            @:privateAccess out84.pos = pos61 + 1;
                            b61[pos61] = 0;
                        } else {
                            var out85: haxe.io.BytesBuffer;
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                (@:privateAccess out85.__expand(0));
                            }
                            var b62: hl.Bytes;
                            b62 = (@:privateAccess out85.b);
                            var pos62: Int;
                            pos62 = (@:privateAccess out85.pos);
                            @:privateAccess out85.pos = pos62 + 1;
                            b62[pos62] = 1;
                            var v1Frict: Float;
                            v1Frict = cast(v1.frict, Float);
                            var out86: haxe.io.BytesBuffer;
                            out86 = __ctx.out;
                            if ((@:privateAccess out86.size) < (@:privateAccess out86.pos) + 4) {
                                (@:privateAccess out86.__expand(0));
                            }
                            if ((@:privateAccess out86.pos) & 3 == 0) {
                                (@:privateAccess out86.b).setF32((@:privateAccess out86.pos), v1Frict);
                            } else {
                                var bytesAlignBuffer15: hl.Bytes;
                                bytesAlignBuffer15 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer15.setF32(0, v1Frict);
                                ((@:privateAccess out86.b)).blit((@:privateAccess out86.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out86.pos += 4;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (v1.height == null) {
                            var out87: haxe.io.BytesBuffer;
                            out87 = __ctx.out;
                            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                (@:privateAccess out87.__expand(0));
                            }
                            var b63: hl.Bytes;
                            b63 = (@:privateAccess out87.b);
                            var pos63: Int;
                            pos63 = (@:privateAccess out87.pos);
                            @:privateAccess out87.pos = pos63 + 1;
                            b63[pos63] = 0;
                        } else {
                            var out88: haxe.io.BytesBuffer;
                            out88 = __ctx.out;
                            if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                                (@:privateAccess out88.__expand(0));
                            }
                            var b64: hl.Bytes;
                            b64 = (@:privateAccess out88.b);
                            var pos64: Int;
                            pos64 = (@:privateAccess out88.pos);
                            @:privateAccess out88.pos = pos64 + 1;
                            b64[pos64] = 1;
                            var v1Height: Float;
                            v1Height = cast(v1.height, Float);
                            var out89: haxe.io.BytesBuffer;
                            out89 = __ctx.out;
                            if ((@:privateAccess out89.size) < (@:privateAccess out89.pos) + 4) {
                                (@:privateAccess out89.__expand(0));
                            }
                            if ((@:privateAccess out89.pos) & 3 == 0) {
                                (@:privateAccess out89.b).setF32((@:privateAccess out89.pos), v1Height);
                            } else {
                                var bytesAlignBuffer16: hl.Bytes;
                                bytesAlignBuffer16 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer16.setF32(0, v1Height);
                                ((@:privateAccess out89.b)).blit((@:privateAccess out89.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out89.pos += 4;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (v1.life == null) {
                            var out90: haxe.io.BytesBuffer;
                            out90 = __ctx.out;
                            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                (@:privateAccess out90.__expand(0));
                            }
                            var b65: hl.Bytes;
                            b65 = (@:privateAccess out90.b);
                            var pos65: Int;
                            pos65 = (@:privateAccess out90.pos);
                            @:privateAccess out90.pos = pos65 + 1;
                            b65[pos65] = 0;
                        } else {
                            var out91: haxe.io.BytesBuffer;
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                (@:privateAccess out91.__expand(0));
                            }
                            var b66: hl.Bytes;
                            b66 = (@:privateAccess out91.b);
                            var pos66: Int;
                            pos66 = (@:privateAccess out91.pos);
                            @:privateAccess out91.pos = pos66 + 1;
                            b66[pos66] = 1;
                            var v1Life: Float;
                            v1Life = cast(v1.life, Float);
                            var out92: haxe.io.BytesBuffer;
                            out92 = __ctx.out;
                            if ((@:privateAccess out92.size) < (@:privateAccess out92.pos) + 4) {
                                (@:privateAccess out92.__expand(0));
                            }
                            if ((@:privateAccess out92.pos) & 3 == 0) {
                                (@:privateAccess out92.b).setF32((@:privateAccess out92.pos), v1Life);
                            } else {
                                var bytesAlignBuffer17: hl.Bytes;
                                bytesAlignBuffer17 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer17.setF32(0, v1Life);
                                ((@:privateAccess out92.b)).blit((@:privateAccess out92.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out92.pos += 4;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (v1.lock == null) {
                            var out93: haxe.io.BytesBuffer;
                            out93 = __ctx.out;
                            if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                (@:privateAccess out93.__expand(0));
                            }
                            var b67: hl.Bytes;
                            b67 = (@:privateAccess out93.b);
                            var pos67: Int;
                            pos67 = (@:privateAccess out93.pos);
                            @:privateAccess out93.pos = pos67 + 1;
                            b67[pos67] = 0;
                        } else {
                            var out94: haxe.io.BytesBuffer;
                            out94 = __ctx.out;
                            if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                                (@:privateAccess out94.__expand(0));
                            }
                            var b68: hl.Bytes;
                            b68 = (@:privateAccess out94.b);
                            var pos68: Int;
                            pos68 = (@:privateAccess out94.pos);
                            @:privateAccess out94.pos = pos68 + 1;
                            b68[pos68] = 1;
                            var v1Lock: Float;
                            v1Lock = cast(v1.lock, Float);
                            var out95: haxe.io.BytesBuffer;
                            out95 = __ctx.out;
                            if ((@:privateAccess out95.size) < (@:privateAccess out95.pos) + 4) {
                                (@:privateAccess out95.__expand(0));
                            }
                            if ((@:privateAccess out95.pos) & 3 == 0) {
                                (@:privateAccess out95.b).setF32((@:privateAccess out95.pos), v1Lock);
                            } else {
                                var bytesAlignBuffer18: hl.Bytes;
                                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer18.setF32(0, v1Lock);
                                ((@:privateAccess out95.b)).blit((@:privateAccess out95.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out95.pos += 4;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        if (v1.max == null) {
                            var out96: haxe.io.BytesBuffer;
                            out96 = __ctx.out;
                            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                (@:privateAccess out96.__expand(0));
                            }
                            var b69: hl.Bytes;
                            b69 = (@:privateAccess out96.b);
                            var pos69: Int;
                            pos69 = (@:privateAccess out96.pos);
                            @:privateAccess out96.pos = pos69 + 1;
                            b69[pos69] = 0;
                        } else {
                            var out97: haxe.io.BytesBuffer;
                            out97 = __ctx.out;
                            if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                                (@:privateAccess out97.__expand(0));
                            }
                            var b70: hl.Bytes;
                            b70 = (@:privateAccess out97.b);
                            var pos70: Int;
                            pos70 = (@:privateAccess out97.pos);
                            @:privateAccess out97.pos = pos70 + 1;
                            b70[pos70] = 1;
                            var v1Max: Int;
                            v1Max = cast(v1.max, Int);
                            if (v1Max >= 0 && v1Max < 128) {
                                var out98: haxe.io.BytesBuffer;
                                out98 = __ctx.out;
                                if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                                    (@:privateAccess out98.__expand(0));
                                }
                                var b71: hl.Bytes;
                                b71 = (@:privateAccess out98.b);
                                var pos71: Int;
                                pos71 = (@:privateAccess out98.pos);
                                @:privateAccess out98.pos = pos71 + 1;
                                b71[pos71] = v1Max;
                            } else {
                                var out99: haxe.io.BytesBuffer;
                                out99 = __ctx.out;
                                if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                    (@:privateAccess out99.__expand(0));
                                }
                                var b72: hl.Bytes;
                                b72 = (@:privateAccess out99.b);
                                var pos72: Int;
                                pos72 = (@:privateAccess out99.pos);
                                @:privateAccess out99.pos = pos72 + 1;
                                b72[pos72] = 128;
                                var out100: haxe.io.BytesBuffer;
                                out100 = __ctx.out;
                                if ((@:privateAccess out100.size) < (@:privateAccess out100.pos) + 4) {
                                    (@:privateAccess out100.__expand(0));
                                }
                                (@:privateAccess out100.b).setI32((@:privateAccess out100.pos), v1Max);
                                @:privateAccess out100.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        var v1Mob: String;
                        v1Mob = v1.mob;
                        if (v1Mob == null) {
                            var out101: haxe.io.BytesBuffer;
                            out101 = __ctx.out;
                            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                (@:privateAccess out101.__expand(0));
                            }
                            var b73: hl.Bytes;
                            b73 = (@:privateAccess out101.b);
                            var pos73: Int;
                            pos73 = (@:privateAccess out101.pos);
                            @:privateAccess out101.pos = pos73 + 1;
                            b73[pos73] = 0;
                        } else {
                            var ofString6: haxe.io.Bytes;
                            ofString6 = haxe.io.Bytes.ofString(v1Mob, null);
                            var var1563: Int;
                            var1563 = ofString6.length + 1;
                            if (var1563 >= 0 && var1563 < 128) {
                                var out102: haxe.io.BytesBuffer;
                                out102 = __ctx.out;
                                if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                    (@:privateAccess out102.__expand(0));
                                }
                                var b74: hl.Bytes;
                                b74 = (@:privateAccess out102.b);
                                var pos74: Int;
                                pos74 = (@:privateAccess out102.pos);
                                @:privateAccess out102.pos = pos74 + 1;
                                b74[pos74] = var1563;
                            } else {
                                var out103: haxe.io.BytesBuffer;
                                out103 = __ctx.out;
                                if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                                    (@:privateAccess out103.__expand(0));
                                }
                                var b75: hl.Bytes;
                                b75 = (@:privateAccess out103.b);
                                var pos75: Int;
                                pos75 = (@:privateAccess out103.pos);
                                @:privateAccess out103.pos = pos75 + 1;
                                b75[pos75] = 128;
                                var out104: haxe.io.BytesBuffer;
                                out104 = __ctx.out;
                                if ((@:privateAccess out104.size) < (@:privateAccess out104.pos) + 4) {
                                    (@:privateAccess out104.__expand(0));
                                }
                                (@:privateAccess out104.b).setI32((@:privateAccess out104.pos), var1563);
                                @:privateAccess out104.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                        }
                    }
                    if (fbits1 & 262144 != 0) {
                        if (v1.move == null) {
                            var out105: haxe.io.BytesBuffer;
                            out105 = __ctx.out;
                            if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                                (@:privateAccess out105.__expand(0));
                            }
                            var b76: hl.Bytes;
                            b76 = (@:privateAccess out105.b);
                            var pos76: Int;
                            pos76 = (@:privateAccess out105.pos);
                            @:privateAccess out105.pos = pos76 + 1;
                            b76[pos76] = 0;
                        } else {
                            var out106: haxe.io.BytesBuffer;
                            out106 = __ctx.out;
                            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                                (@:privateAccess out106.__expand(0));
                            }
                            var b77: hl.Bytes;
                            b77 = (@:privateAccess out106.b);
                            var pos77: Int;
                            pos77 = (@:privateAccess out106.pos);
                            @:privateAccess out106.pos = pos77 + 1;
                            b77[pos77] = 1;
                            var v1Move: Float;
                            v1Move = cast(v1.move, Float);
                            var out107: haxe.io.BytesBuffer;
                            out107 = __ctx.out;
                            if ((@:privateAccess out107.size) < (@:privateAccess out107.pos) + 4) {
                                (@:privateAccess out107.__expand(0));
                            }
                            if ((@:privateAccess out107.pos) & 3 == 0) {
                                (@:privateAccess out107.b).setF32((@:privateAccess out107.pos), v1Move);
                            } else {
                                var bytesAlignBuffer19: hl.Bytes;
                                bytesAlignBuffer19 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer19.setF32(0, v1Move);
                                ((@:privateAccess out107.b)).blit((@:privateAccess out107.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out107.pos += 4;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        __ctx.addDynamic(v1.power2);
                    }
                    if (fbits1 & 1048576 != 0) {
                        if (v1.range == null) {
                            var out108: haxe.io.BytesBuffer;
                            out108 = __ctx.out;
                            if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                (@:privateAccess out108.__expand(0));
                            }
                            var b78: hl.Bytes;
                            b78 = (@:privateAccess out108.b);
                            var pos78: Int;
                            pos78 = (@:privateAccess out108.pos);
                            @:privateAccess out108.pos = pos78 + 1;
                            b78[pos78] = 0;
                        } else {
                            var out109: haxe.io.BytesBuffer;
                            out109 = __ctx.out;
                            if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                (@:privateAccess out109.__expand(0));
                            }
                            var b79: hl.Bytes;
                            b79 = (@:privateAccess out109.b);
                            var pos79: Int;
                            pos79 = (@:privateAccess out109.pos);
                            @:privateAccess out109.pos = pos79 + 1;
                            b79[pos79] = 1;
                            var v1Range: Int;
                            v1Range = cast(v1.range, Int);
                            if (v1Range >= 0 && v1Range < 128) {
                                var out110: haxe.io.BytesBuffer;
                                out110 = __ctx.out;
                                if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                    (@:privateAccess out110.__expand(0));
                                }
                                var b80: hl.Bytes;
                                b80 = (@:privateAccess out110.b);
                                var pos80: Int;
                                pos80 = (@:privateAccess out110.pos);
                                @:privateAccess out110.pos = pos80 + 1;
                                b80[pos80] = v1Range;
                            } else {
                                var out111: haxe.io.BytesBuffer;
                                out111 = __ctx.out;
                                if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                                    (@:privateAccess out111.__expand(0));
                                }
                                var b81: hl.Bytes;
                                b81 = (@:privateAccess out111.b);
                                var pos81: Int;
                                pos81 = (@:privateAccess out111.pos);
                                @:privateAccess out111.pos = pos81 + 1;
                                b81[pos81] = 128;
                                var out112: haxe.io.BytesBuffer;
                                out112 = __ctx.out;
                                if ((@:privateAccess out112.size) < (@:privateAccess out112.pos) + 4) {
                                    (@:privateAccess out112.__expand(0));
                                }
                                (@:privateAccess out112.b).setI32((@:privateAccess out112.pos), v1Range);
                                @:privateAccess out112.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        if (v1.speed == null) {
                            var out113: haxe.io.BytesBuffer;
                            out113 = __ctx.out;
                            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                (@:privateAccess out113.__expand(0));
                            }
                            var b82: hl.Bytes;
                            b82 = (@:privateAccess out113.b);
                            var pos82: Int;
                            pos82 = (@:privateAccess out113.pos);
                            @:privateAccess out113.pos = pos82 + 1;
                            b82[pos82] = 0;
                        } else {
                            var out114: haxe.io.BytesBuffer;
                            out114 = __ctx.out;
                            if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                (@:privateAccess out114.__expand(0));
                            }
                            var b83: hl.Bytes;
                            b83 = (@:privateAccess out114.b);
                            var pos83: Int;
                            pos83 = (@:privateAccess out114.pos);
                            @:privateAccess out114.pos = pos83 + 1;
                            b83[pos83] = 1;
                            var v1Speed: Float;
                            v1Speed = cast(v1.speed, Float);
                            var out115: haxe.io.BytesBuffer;
                            out115 = __ctx.out;
                            if ((@:privateAccess out115.size) < (@:privateAccess out115.pos) + 4) {
                                (@:privateAccess out115.__expand(0));
                            }
                            if ((@:privateAccess out115.pos) & 3 == 0) {
                                (@:privateAccess out115.b).setF32((@:privateAccess out115.pos), v1Speed);
                            } else {
                                var bytesAlignBuffer20: hl.Bytes;
                                bytesAlignBuffer20 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer20.setF32(0, v1Speed);
                                ((@:privateAccess out115.b)).blit((@:privateAccess out115.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out115.pos += 4;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (v1.stayDuration == null) {
                            var out116: haxe.io.BytesBuffer;
                            out116 = __ctx.out;
                            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                (@:privateAccess out116.__expand(0));
                            }
                            var b84: hl.Bytes;
                            b84 = (@:privateAccess out116.b);
                            var pos84: Int;
                            pos84 = (@:privateAccess out116.pos);
                            @:privateAccess out116.pos = pos84 + 1;
                            b84[pos84] = 0;
                        } else {
                            var out117: haxe.io.BytesBuffer;
                            out117 = __ctx.out;
                            if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                                (@:privateAccess out117.__expand(0));
                            }
                            var b85: hl.Bytes;
                            b85 = (@:privateAccess out117.b);
                            var pos85: Int;
                            pos85 = (@:privateAccess out117.pos);
                            @:privateAccess out117.pos = pos85 + 1;
                            b85[pos85] = 1;
                            var v1StayDuration: Float;
                            v1StayDuration = cast(v1.stayDuration, Float);
                            var out118: haxe.io.BytesBuffer;
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.size) < (@:privateAccess out118.pos) + 4) {
                                (@:privateAccess out118.__expand(0));
                            }
                            if ((@:privateAccess out118.pos) & 3 == 0) {
                                (@:privateAccess out118.b).setF32((@:privateAccess out118.pos), v1StayDuration);
                            } else {
                                var bytesAlignBuffer21: hl.Bytes;
                                bytesAlignBuffer21 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer21.setF32(0, v1StayDuration);
                                ((@:privateAccess out118.b)).blit((@:privateAccess out118.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out118.pos += 4;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (v1.stunTime == null) {
                            var out119: haxe.io.BytesBuffer;
                            out119 = __ctx.out;
                            if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                (@:privateAccess out119.__expand(0));
                            }
                            var b86: hl.Bytes;
                            b86 = (@:privateAccess out119.b);
                            var pos86: Int;
                            pos86 = (@:privateAccess out119.pos);
                            @:privateAccess out119.pos = pos86 + 1;
                            b86[pos86] = 0;
                        } else {
                            var out120: haxe.io.BytesBuffer;
                            out120 = __ctx.out;
                            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                                (@:privateAccess out120.__expand(0));
                            }
                            var b87: hl.Bytes;
                            b87 = (@:privateAccess out120.b);
                            var pos87: Int;
                            pos87 = (@:privateAccess out120.pos);
                            @:privateAccess out120.pos = pos87 + 1;
                            b87[pos87] = 1;
                            var v1StunTime: Float;
                            v1StunTime = cast(v1.stunTime, Float);
                            var out121: haxe.io.BytesBuffer;
                            out121 = __ctx.out;
                            if ((@:privateAccess out121.size) < (@:privateAccess out121.pos) + 4) {
                                (@:privateAccess out121.__expand(0));
                            }
                            if ((@:privateAccess out121.pos) & 3 == 0) {
                                (@:privateAccess out121.b).setF32((@:privateAccess out121.pos), v1StunTime);
                            } else {
                                var bytesAlignBuffer22: hl.Bytes;
                                bytesAlignBuffer22 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer22.setF32(0, v1StunTime);
                                ((@:privateAccess out121.b)).blit((@:privateAccess out121.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out121.pos += 4;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (v1.tick == null) {
                            var out122: haxe.io.BytesBuffer;
                            out122 = __ctx.out;
                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                (@:privateAccess out122.__expand(0));
                            }
                            var b88: hl.Bytes;
                            b88 = (@:privateAccess out122.b);
                            var pos88: Int;
                            pos88 = (@:privateAccess out122.pos);
                            @:privateAccess out122.pos = pos88 + 1;
                            b88[pos88] = 0;
                        } else {
                            var out123: haxe.io.BytesBuffer;
                            out123 = __ctx.out;
                            if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                                (@:privateAccess out123.__expand(0));
                            }
                            var b89: hl.Bytes;
                            b89 = (@:privateAccess out123.b);
                            var pos89: Int;
                            pos89 = (@:privateAccess out123.pos);
                            @:privateAccess out123.pos = pos89 + 1;
                            b89[pos89] = 1;
                            var v1Tick: Float;
                            v1Tick = cast(v1.tick, Float);
                            var out124: haxe.io.BytesBuffer;
                            out124 = __ctx.out;
                            if ((@:privateAccess out124.size) < (@:privateAccess out124.pos) + 4) {
                                (@:privateAccess out124.__expand(0));
                            }
                            if ((@:privateAccess out124.pos) & 3 == 0) {
                                (@:privateAccess out124.b).setF32((@:privateAccess out124.pos), v1Tick);
                            } else {
                                var bytesAlignBuffer23: hl.Bytes;
                                bytesAlignBuffer23 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer23.setF32(0, v1Tick);
                                ((@:privateAccess out124.b)).blit((@:privateAccess out124.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out124.pos += 4;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (v1.triggerDelay == null) {
                            var out125: haxe.io.BytesBuffer;
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            var b90: hl.Bytes;
                            b90 = (@:privateAccess out125.b);
                            var pos90: Int;
                            pos90 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos90 + 1;
                            b90[pos90] = 0;
                        } else {
                            var out126: haxe.io.BytesBuffer;
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                (@:privateAccess out126.__expand(0));
                            }
                            var b91: hl.Bytes;
                            b91 = (@:privateAccess out126.b);
                            var pos91: Int;
                            pos91 = (@:privateAccess out126.pos);
                            @:privateAccess out126.pos = pos91 + 1;
                            b91[pos91] = 1;
                            var v1TriggerDelay: Float;
                            v1TriggerDelay = cast(v1.triggerDelay, Float);
                            var out127: haxe.io.BytesBuffer;
                            out127 = __ctx.out;
                            if ((@:privateAccess out127.size) < (@:privateAccess out127.pos) + 4) {
                                (@:privateAccess out127.__expand(0));
                            }
                            if ((@:privateAccess out127.pos) & 3 == 0) {
                                (@:privateAccess out127.b).setF32((@:privateAccess out127.pos), v1TriggerDelay);
                            } else {
                                var bytesAlignBuffer24: hl.Bytes;
                                bytesAlignBuffer24 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer24.setF32(0, v1TriggerDelay);
                                ((@:privateAccess out127.b)).blit((@:privateAccess out127.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out127.pos += 4;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (v1.triggerDelay2 == null) {
                            var out128: haxe.io.BytesBuffer;
                            out128 = __ctx.out;
                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                (@:privateAccess out128.__expand(0));
                            }
                            var b92: hl.Bytes;
                            b92 = (@:privateAccess out128.b);
                            var pos92: Int;
                            pos92 = (@:privateAccess out128.pos);
                            @:privateAccess out128.pos = pos92 + 1;
                            b92[pos92] = 0;
                        } else {
                            var out129: haxe.io.BytesBuffer;
                            out129 = __ctx.out;
                            if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                                (@:privateAccess out129.__expand(0));
                            }
                            var b93: hl.Bytes;
                            b93 = (@:privateAccess out129.b);
                            var pos93: Int;
                            pos93 = (@:privateAccess out129.pos);
                            @:privateAccess out129.pos = pos93 + 1;
                            b93[pos93] = 1;
                            var v1TriggerDelay2: Float;
                            v1TriggerDelay2 = cast(v1.triggerDelay2, Float);
                            var out130: haxe.io.BytesBuffer;
                            out130 = __ctx.out;
                            if ((@:privateAccess out130.size) < (@:privateAccess out130.pos) + 4) {
                                (@:privateAccess out130.__expand(0));
                            }
                            if ((@:privateAccess out130.pos) & 3 == 0) {
                                (@:privateAccess out130.b).setF32((@:privateAccess out130.pos), v1TriggerDelay2);
                            } else {
                                var bytesAlignBuffer25: hl.Bytes;
                                bytesAlignBuffer25 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer25.setF32(0, v1TriggerDelay2);
                                ((@:privateAccess out130.b)).blit((@:privateAccess out130.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out130.pos += 4;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (v1.triggerDistance == null) {
                            var out131: haxe.io.BytesBuffer;
                            out131 = __ctx.out;
                            if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                                (@:privateAccess out131.__expand(0));
                            }
                            var b94: hl.Bytes;
                            b94 = (@:privateAccess out131.b);
                            var pos94: Int;
                            pos94 = (@:privateAccess out131.pos);
                            @:privateAccess out131.pos = pos94 + 1;
                            b94[pos94] = 0;
                        } else {
                            var out132: haxe.io.BytesBuffer;
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                (@:privateAccess out132.__expand(0));
                            }
                            var b95: hl.Bytes;
                            b95 = (@:privateAccess out132.b);
                            var pos95: Int;
                            pos95 = (@:privateAccess out132.pos);
                            @:privateAccess out132.pos = pos95 + 1;
                            b95[pos95] = 1;
                            var v1TriggerDistance: Float;
                            v1TriggerDistance = cast(v1.triggerDistance, Float);
                            var out133: haxe.io.BytesBuffer;
                            out133 = __ctx.out;
                            if ((@:privateAccess out133.size) < (@:privateAccess out133.pos) + 4) {
                                (@:privateAccess out133.__expand(0));
                            }
                            if ((@:privateAccess out133.pos) & 3 == 0) {
                                (@:privateAccess out133.b).setF32((@:privateAccess out133.pos), v1TriggerDistance);
                            } else {
                                var bytesAlignBuffer26: hl.Bytes;
                                bytesAlignBuffer26 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer26.setF32(0, v1TriggerDistance);
                                ((@:privateAccess out133.b)).blit((@:privateAccess out133.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out133.pos += 4;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (v1.width == null) {
                            var out134: haxe.io.BytesBuffer;
                            out134 = __ctx.out;
                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                (@:privateAccess out134.__expand(0));
                            }
                            var b96: hl.Bytes;
                            b96 = (@:privateAccess out134.b);
                            var pos96: Int;
                            pos96 = (@:privateAccess out134.pos);
                            @:privateAccess out134.pos = pos96 + 1;
                            b96[pos96] = 0;
                        } else {
                            var out135: haxe.io.BytesBuffer;
                            out135 = __ctx.out;
                            if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                                (@:privateAccess out135.__expand(0));
                            }
                            var b97: hl.Bytes;
                            b97 = (@:privateAccess out135.b);
                            var pos97: Int;
                            pos97 = (@:privateAccess out135.pos);
                            @:privateAccess out135.pos = pos97 + 1;
                            b97[pos97] = 1;
                            var v1Width: Float;
                            v1Width = cast(v1.width, Float);
                            var out136: haxe.io.BytesBuffer;
                            out136 = __ctx.out;
                            if ((@:privateAccess out136.size) < (@:privateAccess out136.pos) + 4) {
                                (@:privateAccess out136.__expand(0));
                            }
                            if ((@:privateAccess out136.pos) & 3 == 0) {
                                (@:privateAccess out136.b).setF32((@:privateAccess out136.pos), v1Width);
                            } else {
                                var bytesAlignBuffer27: hl.Bytes;
                                bytesAlignBuffer27 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer27.setF32(0, v1Width);
                                ((@:privateAccess out136.b)).blit((@:privateAccess out136.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out136.pos += 4;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (v1.x == null) {
                            var out137: haxe.io.BytesBuffer;
                            out137 = __ctx.out;
                            if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                (@:privateAccess out137.__expand(0));
                            }
                            var b98: hl.Bytes;
                            b98 = (@:privateAccess out137.b);
                            var pos98: Int;
                            pos98 = (@:privateAccess out137.pos);
                            @:privateAccess out137.pos = pos98 + 1;
                            b98[pos98] = 0;
                        } else {
                            var out138: haxe.io.BytesBuffer;
                            out138 = __ctx.out;
                            if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                                (@:privateAccess out138.__expand(0));
                            }
                            var b99: hl.Bytes;
                            b99 = (@:privateAccess out138.b);
                            var pos99: Int;
                            pos99 = (@:privateAccess out138.pos);
                            @:privateAccess out138.pos = pos99 + 1;
                            b99[pos99] = 1;
                            var v1X: Float;
                            v1X = cast(v1.x, Float);
                            var out139: haxe.io.BytesBuffer;
                            out139 = __ctx.out;
                            if ((@:privateAccess out139.size) < (@:privateAccess out139.pos) + 4) {
                                (@:privateAccess out139.__expand(0));
                            }
                            if ((@:privateAccess out139.pos) & 3 == 0) {
                                (@:privateAccess out139.b).setF32((@:privateAccess out139.pos), v1X);
                            } else {
                                var bytesAlignBuffer28: hl.Bytes;
                                bytesAlignBuffer28 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer28.setF32(0, v1X);
                                ((@:privateAccess out139.b)).blit((@:privateAccess out139.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out139.pos += 4;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (v1.y == null) {
                            var out140: haxe.io.BytesBuffer;
                            out140 = __ctx.out;
                            if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                (@:privateAccess out140.__expand(0));
                            }
                            var b100: hl.Bytes;
                            b100 = (@:privateAccess out140.b);
                            var pos100: Int;
                            pos100 = (@:privateAccess out140.pos);
                            @:privateAccess out140.pos = pos100 + 1;
                            b100[pos100] = 0;
                        } else {
                            var out141: haxe.io.BytesBuffer;
                            out141 = __ctx.out;
                            if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                                (@:privateAccess out141.__expand(0));
                            }
                            var b101: hl.Bytes;
                            b101 = (@:privateAccess out141.b);
                            var pos101: Int;
                            pos101 = (@:privateAccess out141.pos);
                            @:privateAccess out141.pos = pos101 + 1;
                            b101[pos101] = 1;
                            var v1Y: Float;
                            v1Y = cast(v1.y, Float);
                            var out142: haxe.io.BytesBuffer;
                            out142 = __ctx.out;
                            if ((@:privateAccess out142.size) < (@:privateAccess out142.pos) + 4) {
                                (@:privateAccess out142.__expand(0));
                            }
                            if ((@:privateAccess out142.pos) & 3 == 0) {
                                (@:privateAccess out142.b).setF32((@:privateAccess out142.pos), v1Y);
                            } else {
                                var bytesAlignBuffer29: hl.Bytes;
                                bytesAlignBuffer29 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer29.setF32(0, v1Y);
                                ((@:privateAccess out142.b)).blit((@:privateAccess out142.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out142.pos += 4;
                        }
                    }
                }
            }
            var vRadius: Float = v.radius;
            var out143: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out143.size) < (@:privateAccess out143.pos) + 4) {
                (@:privateAccess out143.__expand(0));
            }
            if ((@:privateAccess out143.pos) & 3 == 0) {
                (@:privateAccess out143.b).setF32((@:privateAccess out143.pos), vRadius);
            } else {
                var bytesAlignBuffer30: hl.Bytes;
                bytesAlignBuffer30 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer30.setF32(0, vRadius);
                ((@:privateAccess out143.b)).blit((@:privateAccess out143.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out143.pos += 4;
            if (fbits & 256 != 0) {
                var vSfxCharge: String;
                vSfxCharge = v.sfxCharge;
                if (vSfxCharge == null) {
                    var out144: haxe.io.BytesBuffer;
                    out144 = __ctx.out;
                    if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                        (@:privateAccess out144.__expand(0));
                    }
                    var b102: hl.Bytes;
                    b102 = (@:privateAccess out144.b);
                    var pos102: Int;
                    pos102 = (@:privateAccess out144.pos);
                    @:privateAccess out144.pos = pos102 + 1;
                    b102[pos102] = 0;
                } else {
                    var ofString7: haxe.io.Bytes;
                    ofString7 = haxe.io.Bytes.ofString(vSfxCharge, null);
                    var var2250: Int;
                    var2250 = ofString7.length + 1;
                    if (var2250 >= 0 && var2250 < 128) {
                        var out145: haxe.io.BytesBuffer;
                        out145 = __ctx.out;
                        if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                            (@:privateAccess out145.__expand(0));
                        }
                        var b103: hl.Bytes;
                        b103 = (@:privateAccess out145.b);
                        var pos103: Int;
                        pos103 = (@:privateAccess out145.pos);
                        @:privateAccess out145.pos = pos103 + 1;
                        b103[pos103] = var2250;
                    } else {
                        var out146: haxe.io.BytesBuffer;
                        out146 = __ctx.out;
                        if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                            (@:privateAccess out146.__expand(0));
                        }
                        var b104: hl.Bytes;
                        b104 = (@:privateAccess out146.b);
                        var pos104: Int;
                        pos104 = (@:privateAccess out146.pos);
                        @:privateAccess out146.pos = pos104 + 1;
                        b104[pos104] = 128;
                        var out147: haxe.io.BytesBuffer;
                        out147 = __ctx.out;
                        if ((@:privateAccess out147.size) < (@:privateAccess out147.pos) + 4) {
                            (@:privateAccess out147.__expand(0));
                        }
                        (@:privateAccess out147.b).setI32((@:privateAccess out147.pos), var2250);
                        @:privateAccess out147.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
            if (fbits & 512 != 0) {
                var vSfxHit: String;
                vSfxHit = v.sfxHit;
                if (vSfxHit == null) {
                    var out148: haxe.io.BytesBuffer;
                    out148 = __ctx.out;
                    if ((@:privateAccess out148.pos) == (@:privateAccess out148.size)) {
                        (@:privateAccess out148.__expand(0));
                    }
                    var b105: hl.Bytes;
                    b105 = (@:privateAccess out148.b);
                    var pos105: Int;
                    pos105 = (@:privateAccess out148.pos);
                    @:privateAccess out148.pos = pos105 + 1;
                    b105[pos105] = 0;
                } else {
                    var ofString8: haxe.io.Bytes;
                    ofString8 = haxe.io.Bytes.ofString(vSfxHit, null);
                    var var2302: Int;
                    var2302 = ofString8.length + 1;
                    if (var2302 >= 0 && var2302 < 128) {
                        var out149: haxe.io.BytesBuffer;
                        out149 = __ctx.out;
                        if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                            (@:privateAccess out149.__expand(0));
                        }
                        var b106: hl.Bytes;
                        b106 = (@:privateAccess out149.b);
                        var pos106: Int;
                        pos106 = (@:privateAccess out149.pos);
                        @:privateAccess out149.pos = pos106 + 1;
                        b106[pos106] = var2302;
                    } else {
                        var out150: haxe.io.BytesBuffer;
                        out150 = __ctx.out;
                        if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                            (@:privateAccess out150.__expand(0));
                        }
                        var b107: hl.Bytes;
                        b107 = (@:privateAccess out150.b);
                        var pos107: Int;
                        pos107 = (@:privateAccess out150.pos);
                        @:privateAccess out150.pos = pos107 + 1;
                        b107[pos107] = 128;
                        var out151: haxe.io.BytesBuffer;
                        out151 = __ctx.out;
                        if ((@:privateAccess out151.size) < (@:privateAccess out151.pos) + 4) {
                            (@:privateAccess out151.__expand(0));
                        }
                        (@:privateAccess out151.b).setI32((@:privateAccess out151.pos), var2302);
                        @:privateAccess out151.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
            if (fbits & 1024 != 0) {
                var vSfxRelease: String;
                vSfxRelease = v.sfxRelease;
                if (vSfxRelease == null) {
                    var out152: haxe.io.BytesBuffer;
                    out152 = __ctx.out;
                    if ((@:privateAccess out152.pos) == (@:privateAccess out152.size)) {
                        (@:privateAccess out152.__expand(0));
                    }
                    var b108: hl.Bytes;
                    b108 = (@:privateAccess out152.b);
                    var pos108: Int;
                    pos108 = (@:privateAccess out152.pos);
                    @:privateAccess out152.pos = pos108 + 1;
                    b108[pos108] = 0;
                } else {
                    var ofString9: haxe.io.Bytes;
                    ofString9 = haxe.io.Bytes.ofString(vSfxRelease, null);
                    var var2354: Int;
                    var2354 = ofString9.length + 1;
                    if (var2354 >= 0 && var2354 < 128) {
                        var out153: haxe.io.BytesBuffer;
                        out153 = __ctx.out;
                        if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                            (@:privateAccess out153.__expand(0));
                        }
                        var b109: hl.Bytes;
                        b109 = (@:privateAccess out153.b);
                        var pos109: Int;
                        pos109 = (@:privateAccess out153.pos);
                        @:privateAccess out153.pos = pos109 + 1;
                        b109[pos109] = var2354;
                    } else {
                        var out154: haxe.io.BytesBuffer;
                        out154 = __ctx.out;
                        if ((@:privateAccess out154.pos) == (@:privateAccess out154.size)) {
                            (@:privateAccess out154.__expand(0));
                        }
                        var b110: hl.Bytes;
                        b110 = (@:privateAccess out154.b);
                        var pos110: Int;
                        pos110 = (@:privateAccess out154.pos);
                        @:privateAccess out154.pos = pos110 + 1;
                        b110[pos110] = 128;
                        var out155: haxe.io.BytesBuffer;
                        out155 = __ctx.out;
                        if ((@:privateAccess out155.size) < (@:privateAccess out155.pos) + 4) {
                            (@:privateAccess out155.__expand(0));
                        }
                        (@:privateAccess out155.b).setI32((@:privateAccess out155.pos), var2354);
                        @:privateAccess out155.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                }
            }
        }
        __ctx.addKnownRef(this.scr);
        var var2390: Int = (this.isActivated ? 1 : 0);
        var out156: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out156.pos) == (@:privateAccess out156.size)) {
            (@:privateAccess out156.__expand(0));
        }
        var b111: hl.Bytes = (@:privateAccess out156.b);
        var pos111: Int = (@:privateAccess out156.pos);
        @:privateAccess out156.pos = pos111 + 1;
        b111[pos111] = var2390;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("inf");
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(22);
        var7[0] = cast { name: "allowInAir", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "allowSameSkillNearby", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "breachResistance", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "charge", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[4] = cast { name: "chargeAnim", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[5] = cast { name: "chargeAnimSpd", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var7[6] = cast { name: "coolDown", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[7] = cast { name: "disableAnnounceFx", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[8] = cast { name: "execAnim", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[9] = cast { name: "execAnimSpd", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var7[10] = cast { name: "fxId", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[11] = cast { name: "hitFrame", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[12] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[13] = cast { name: "ignoreGlobalCD", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[14] = cast { name: "lockAiAfter", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[15] = cast { name: "manual", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[16] = cast { name: "power", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var var100: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var100.name = "props";
        var100.opt = false;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(31);
        var11[0] = cast { name: "ang", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[1] = cast { name: "bump", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[2] = cast { name: "canCancelOtherSkills", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var11[3] = cast { name: "canTriggerThroughWall", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var11[4] = cast { name: "chance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[5] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[6] = cast { name: "delay", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[7] = cast { name: "distance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[8] = cast { name: "dps", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[9] = cast { name: "duration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[10] = cast { name: "duration2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[11] = cast { name: "effectCD", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[12] = cast { name: "frict", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[13] = cast { name: "height", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[14] = cast { name: "life", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[15] = cast { name: "lock", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[16] = cast { name: "max", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[17] = cast { name: "mob", opt: false, type: hxbit.PropTypeDesc.PString };
        var11[18] = cast { name: "move", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[19] = cast { name: "power2", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var11[20] = cast { name: "range", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[21] = cast { name: "speed", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[22] = cast { name: "stayDuration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[23] = cast { name: "stunTime", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[24] = cast { name: "tick", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[25] = cast { name: "triggerDelay", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[26] = cast { name: "triggerDelay2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[27] = cast { name: "triggerDistance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[28] = cast { name: "width", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[29] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[30] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var100.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11));
        var7[17] = var100;
        var7[18] = cast { name: "radius", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[19] = cast { name: "sfxCharge", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[20] = cast { name: "sfxHit", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[21] = cast { name: "sfxRelease", opt: false, type: hxbit.PropTypeDesc.PString };
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("scr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Screamer"));
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.ScreamerSword.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var80: Int = __ctx.input.get(__ctx.inPos++);
        if (var80 == 128) {
            var80 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var80;
        var v0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var mob: String;
        if (var80 == 0) {
            v0 = null;
        } else {
            fbits--;
            var sfxRelease: String = null;
            var sfxHit: String = null;
            var sfxCharge: String = null;
            var y: Null<Float>;
            var x: Null<Float>;
            var width: Null<Float>;
            var triggerDistance: Null<Float>;
            var triggerDelay2: Null<Float>;
            var triggerDelay: Null<Float>;
            var tick: Null<Float>;
            var stunTime: Null<Float>;
            var stayDuration: Null<Float>;
            var speed: Null<Float>;
            var range: Null<Int>;
            var power2: Dynamic;
            var move: Null<Float>;
            var max: Null<Int>;
            var lock: Null<Float>;
            var life: Null<Float>;
            var height: Null<Float>;
            var frict: Null<Float>;
            var effectCD: Null<Float>;
            var duration2: Null<Float>;
            var duration: Null<Float>;
            var dps: Null<Int>;
            var distance: Null<Float>;
            var delay: Null<Float>;
            var count: Null<Int>;
            var chance: Null<Float>;
            var canTriggerThroughWall: Null<Bool>;
            var canCancelOtherSkills: Null<Bool>;
            var bump: Null<Float>;
            var ang: Null<Float>;
            var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = null;
            var power: Dynamic = null;
            var id: String = null;
            var fxId: String = null;
            var execAnimSpd: Null<Float> = null;
            var execAnim: String = null;
            var chargeAnimSpd: Null<Float> = null;
            var chargeAnim: String = null;
            var allowInAir: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var allowSameSkillNearby: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var breachResistance: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var charge: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                var var116: Int;
                var116 = __ctx.input.get(__ctx.inPos++);
                if (var116 == 128) {
                    var116 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var27: String;
                if (var116 == 0) {
                    var27 = null;
                } else {
                    var27 = __ctx.input.getString(__ctx.inPos, var116 - 1, null);
                    __ctx.inPos += var116 - 1;
                }
                chargeAnim = var27;
            }
            if (fbits & 2 != 0) {
                if (__ctx.input.get(__ctx.inPos++) == 0) {
                    chargeAnimSpd = null;
                } else {
                    var float: Float;
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    chargeAnimSpd = float;
                }
            }
            var coolDown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var disableAnnounceFx: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            if (fbits & 4 != 0) {
                var var162: Int;
                var162 = __ctx.input.get(__ctx.inPos++);
                if (var162 == 128) {
                    var162 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var172: String;
                if (var162 == 0) {
                    var172 = null;
                } else {
                    var172 = __ctx.input.getString(__ctx.inPos, var162 - 1, null);
                    __ctx.inPos += var162 - 1;
                }
                execAnim = var172;
            }
            if (fbits & 8 != 0) {
                if (__ctx.input.get(__ctx.inPos++) == 0) {
                    execAnimSpd = null;
                } else {
                    var float2: Float;
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    execAnimSpd = float2;
                }
            }
            if (fbits & 16 != 0) {
                var var202: Int;
                var202 = __ctx.input.get(__ctx.inPos++);
                if (var202 == 128) {
                    var202 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var212: String;
                if (var202 == 0) {
                    var212 = null;
                } else {
                    var212 = __ctx.input.getString(__ctx.inPos, var202 - 1, null);
                    __ctx.inPos += var202 - 1;
                }
                fxId = var212;
            }
            var hitFrame: Int = __ctx.input.get(__ctx.inPos++);
            if (hitFrame == 128) {
                hitFrame = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 32 != 0) {
                var var237: Int;
                var237 = __ctx.input.get(__ctx.inPos++);
                if (var237 == 128) {
                    var237 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var245: String;
                if (var237 == 0) {
                    var245 = null;
                } else {
                    var245 = __ctx.input.getString(__ctx.inPos, var237 - 1, null);
                    __ctx.inPos += var237 - 1;
                }
                id = var245;
            }
            var ignoreGlobalCD: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var lockAiAfter: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var manual: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            if (fbits & 64 != 0) {
                power = __ctx.getDynamic();
            }
            if (fbits & 128 != 0) {
                var var279: Int;
                var279 = __ctx.input.get(__ctx.inPos++);
                if (var279 == 128) {
                    var279 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var fbits1: Int;
                fbits1 = var279;
                if (var279 == 0) {
                    props = null;
                } else {
                    fbits1--;
                    y = null;
                    x = null;
                    width = null;
                    triggerDistance = null;
                    triggerDelay2 = null;
                    triggerDelay = null;
                    tick = null;
                    stunTime = null;
                    stayDuration = null;
                    speed = null;
                    range = null;
                    power2 = null;
                    move = null;
                    mob = null;
                    max = null;
                    lock = null;
                    life = null;
                    height = null;
                    frict = null;
                    effectCD = null;
                    duration2 = null;
                    duration = null;
                    dps = null;
                    distance = null;
                    delay = null;
                    count = null;
                    chance = null;
                    canTriggerThroughWall = null;
                    canCancelOtherSkills = null;
                    bump = null;
                    ang = null;
                    if (fbits1 & 1 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            ang = null;
                        } else {
                            var float3: Float;
                            float3 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            ang = float3;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            bump = null;
                        } else {
                            var float4: Float;
                            float4 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            bump = float4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        var get2: Int;
                        get2 = __ctx.input.get(__ctx.inPos++);
                        if (get2 == 0) {
                            canCancelOtherSkills = null;
                        } else {
                            canCancelOtherSkills = __ctx.input.get(__ctx.inPos++) != 0;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        var get3: Int;
                        get3 = __ctx.input.get(__ctx.inPos++);
                        if (get3 == 0) {
                            canTriggerThroughWall = null;
                        } else {
                            canTriggerThroughWall = __ctx.input.get(__ctx.inPos++) != 0;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            chance = null;
                        } else {
                            var float5: Float;
                            float5 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            chance = float5;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        var get4: Int;
                        get4 = __ctx.input.get(__ctx.inPos++);
                        if (get4 == 0) {
                            count = null;
                        } else {
                            var var384: Int;
                            var384 = __ctx.input.get(__ctx.inPos++);
                            if (var384 == 128) {
                                var384 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            count = var384;
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            delay = null;
                        } else {
                            var float6: Float;
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            delay = float6;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            distance = null;
                        } else {
                            var float7: Float;
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            distance = float7;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        var get5: Int;
                        get5 = __ctx.input.get(__ctx.inPos++);
                        if (get5 == 0) {
                            dps = null;
                        } else {
                            var var440: Int;
                            var440 = __ctx.input.get(__ctx.inPos++);
                            if (var440 == 128) {
                                var440 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            dps = var440;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            duration = null;
                        } else {
                            var float8: Float;
                            float8 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration = float8;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            duration2 = null;
                        } else {
                            var float9: Float;
                            float9 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration2 = float9;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            effectCD = null;
                        } else {
                            var float10: Float;
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            effectCD = float10;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            frict = null;
                        } else {
                            var float11: Float;
                            float11 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            frict = float11;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            height = null;
                        } else {
                            var float12: Float;
                            float12 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            height = float12;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            life = null;
                        } else {
                            var float13: Float;
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            life = float13;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            lock = null;
                        } else {
                            var float14: Float;
                            float14 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            lock = float14;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        var get6: Int;
                        get6 = __ctx.input.get(__ctx.inPos++);
                        if (get6 == 0) {
                            max = null;
                        } else {
                            var var582: Int;
                            var582 = __ctx.input.get(__ctx.inPos++);
                            if (var582 == 128) {
                                var582 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            max = var582;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        var var598: Int;
                        var598 = __ctx.input.get(__ctx.inPos++);
                        if (var598 == 128) {
                            var598 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var29: String;
                        if (var598 == 0) {
                            var29 = null;
                        } else {
                            var29 = __ctx.input.getString(__ctx.inPos, var598 - 1, null);
                            __ctx.inPos += var598 - 1;
                        }
                        mob = var29;
                    }
                    if (fbits1 & 262144 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            move = null;
                        } else {
                            var float15: Float;
                            float15 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            move = float15;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        power2 = __ctx.getDynamic();
                    }
                    if (fbits1 & 1048576 != 0) {
                        var get7: Int;
                        get7 = __ctx.input.get(__ctx.inPos++);
                        if (get7 == 0) {
                            range = null;
                        } else {
                            var var647: Int;
                            var647 = __ctx.input.get(__ctx.inPos++);
                            if (var647 == 128) {
                                var647 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            range = var647;
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            speed = null;
                        } else {
                            var float16: Float;
                            float16 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            speed = float16;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            stayDuration = null;
                        } else {
                            var float17: Float;
                            float17 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stayDuration = float17;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            stunTime = null;
                        } else {
                            var float18: Float;
                            float18 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stunTime = float18;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            tick = null;
                        } else {
                            var float19: Float;
                            float19 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            tick = float19;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            triggerDelay = null;
                        } else {
                            var float20: Float;
                            float20 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay = float20;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            triggerDelay2 = null;
                        } else {
                            var float21: Float;
                            float21 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay2 = float21;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            triggerDistance = null;
                        } else {
                            var float22: Float;
                            float22 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDistance = float22;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            width = null;
                        } else {
                            var float23: Float;
                            float23 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            width = float23;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            x = null;
                        } else {
                            var float24: Float;
                            float24 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            x = float24;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            y = null;
                        } else {
                            var float25: Float;
                            float25 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            y = float25;
                        }
                    }
                    props = { ang: ang, bump: bump, canCancelOtherSkills: canCancelOtherSkills, canTriggerThroughWall: canTriggerThroughWall, chance: chance, count: count, delay: delay, distance: distance, dps: dps, duration: duration, duration2: duration2, effectCD: effectCD, frict: frict, height: height, life: life, lock: lock, max: max, mob: mob, move: move, power2: power2, range: range, speed: speed, stayDuration: stayDuration, stunTime: stunTime, tick: tick, triggerDelay: triggerDelay, triggerDelay2: triggerDelay2, triggerDistance: triggerDistance, width: width, x: x, y: y };
                }
            }
            var radius: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 256 != 0) {
                var var839: Int;
                var839 = __ctx.input.get(__ctx.inPos++);
                if (var839 == 128) {
                    var839 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var849: String;
                if (var839 == 0) {
                    var849 = null;
                } else {
                    var849 = __ctx.input.getString(__ctx.inPos, var839 - 1, null);
                    __ctx.inPos += var839 - 1;
                }
                sfxCharge = var849;
            }
            if (fbits & 512 != 0) {
                var var863: Int;
                var863 = __ctx.input.get(__ctx.inPos++);
                if (var863 == 128) {
                    var863 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var873: String;
                if (var863 == 0) {
                    var873 = null;
                } else {
                    var873 = __ctx.input.getString(__ctx.inPos, var863 - 1, null);
                    __ctx.inPos += var863 - 1;
                }
                sfxHit = var873;
            }
            if (fbits & 1024 != 0) {
                var var887: Int;
                var887 = __ctx.input.get(__ctx.inPos++);
                if (var887 == 128) {
                    var887 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var897: String;
                if (var887 == 0) {
                    var897 = null;
                } else {
                    var897 = __ctx.input.getString(__ctx.inPos, var887 - 1, null);
                    __ctx.inPos += var887 - 1;
                }
                sfxRelease = var897;
            }
            v0 = { allowInAir: allowInAir, allowSameSkillNearby: allowSameSkillNearby, breachResistance: breachResistance, charge: charge, chargeAnim: chargeAnim, chargeAnimSpd: chargeAnimSpd, coolDown: coolDown, disableAnnounceFx: disableAnnounceFx, execAnim: execAnim, execAnimSpd: execAnimSpd, fxId: fxId, hitFrame: hitFrame, id: id, ignoreGlobalCD: ignoreGlobalCD, lockAiAfter: lockAiAfter, manual: manual, power: power, props: props, radius: radius, sfxCharge: sfxCharge, sfxHit: sfxHit, sfxRelease: sfxRelease };
        }
        this.inf = v0;
        this.scr = (cast __ctx.getRef(en.mob.Screamer, en.mob.Screamer.__clid) : en.mob.Screamer);
        this.isActivated = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ScreamerSword.__eclids;
    }
}
