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
        super.setAffectS(21, 99999.0, 0.0, null);
        super.setAffectS(18, 99999.0, 0.0, null);
        super.set_team(this._level.teamMob);
        this.isAlwaysUpdated = true;
    }

    public override function init(): Void {
        super.init();
        this.area = new tool.Area(24.0, cast(this.inf.props.height, Float) * 24.0);
        this.area.setRelativePos(this, 0.0, 0.0);
    }

    public function prepare(xp: Float): Void {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        this.cy = this.scr.cy;
        this.yr = this.scr.yr;
        super.setPosPixel(xp, (this.cy + this.yr) * 24.0);
        var tw2: Tweenie = this.tw;
        var var10: (Void -> Dynamic) = () -> this.sprScaleY;
        if (var10 == null) {
            var11 = null;
        } else {
            var11 = () -> cast(var10(), Float);
        }
        var var12: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
        var13 = var12;
        var _tween: Tween = Tweenie.inlineL357(tw2, var11, var13, null, 1.0, cast(this.inf.props.duration, Float) * 1000.0);
        var t: Tween = _tween;
        _tween.onUpdate = () -> this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        var var54: Float = Math.ffloor((cast(this.inf.props.duration, Float) + cast(this.inf.props.stayDuration, Float)) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(652214272);
        if (get2 == null || var54 >= get2.frames || !false) {
            if (var54 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var54;
                } else {
                    cdInst = new tool.Cooldown.CdInst(652214272, var54);
                    cd2.fastCheck.set(652214272, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, idx);
        if (k == "goBackIn") {
            var tw2: Tweenie = this.tw;
            var var8: (Void -> Dynamic) = () -> this.sprScaleY;
            if (var8 == null) {
                var9 = null;
            } else {
                var9 = () -> cast(var8(), Float);
            }
            var var10: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
            var11 = var10;
            var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, 0.0, cast(this.inf.props.duration, Float) * 1000.0);
            var t: Tween = _tween;
            _tween.onUpdate = () -> this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0;
            var cd2: tool.Cooldown = this.cd;
            var var44: Float = Math.ffloor((cast(this.inf.props.duration, Float) + 0.1) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(658505728);
            if (get2 == null || var44 >= get2.frames || !false) {
                if (var44 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var44;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(658505728, var44);
                        cd2.fastCheck.set(658505728, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (k == "disable") {
            this.isActivated = false;
        }
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var var14: Float;
        var relativeTo2: Entity;
        var var71: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var102: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var23: Bool;
        var var159: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var41: Bool;
        var var221: Float;
        var relativeTo8: Entity;
        var var247: Float;
        var relativeTo9: Entity;
        var var272: Bool;
        var var274: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var327: Bool;
        var var329: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var13: Float;
        var relativeTo14: Entity;
        var var402: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var444: Float;
        var var454: Float;
        var var482: Float;
        var relativeTo17: Entity;
        var var512: Float;
        var relativeTo18: Entity;
        var var540: Bool;
        var var543: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var598: Bool;
        var var601: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var663: Bool;
        var var668: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var687: Bool;
        super.fixedUpdate();
        if (!this.isActivated) {
            return;
        }
        if (this._team == null) {
            e = null;
        } else {
            var var36: tool.Team = this._team;
            e = var36.opponentsIterator.reset(var36);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var area2: tool.Area = this.area;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var14 = area2.x;
                        } else {
                            relativeTo2 = area2.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var14 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area2.relativeTo == null) {
                                var71 = area2.x;
                            } else {
                                relativeTo3 = area2.relativeTo;
                                var71 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var19 = var71 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (area2.relativeTo == null) {
                                var102 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = area2.relativeTo;
                                    var102 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo5 = area2.relativeTo;
                                    var102 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var23 = var102 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        if (var23) {
                            if (area2.relativeTo == null) {
                                var159 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = area2.relativeTo;
                                    var159 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo7 = area2.relativeTo;
                                    var159 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var41 = var159 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var41 = false;
                        }
                    } else {
                        if (area2.relativeTo == null) {
                            var221 = area2.x;
                        } else {
                            relativeTo8 = area2.relativeTo;
                            var221 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var221 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx * 0.5) {
                            if (area2.relativeTo == null) {
                                var247 = area2.x;
                            } else {
                                relativeTo9 = area2.relativeTo;
                                var247 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var272 = var247 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx * 0.5;
                        } else {
                            var272 = false;
                        }
                        if (var272) {
                            if (area2.relativeTo == null) {
                                var274 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = area2.relativeTo;
                                    var274 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo11 = area2.relativeTo;
                                    var274 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var327 = var274 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var327 = false;
                        }
                        if (var327) {
                            if (area2.relativeTo == null) {
                                var329 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = area2.relativeTo;
                                    var329 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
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
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            relativeTo14 = area2.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (area2.relativeTo == null) {
                            var402 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = area2.relativeTo;
                                var402 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                relativeTo16 = area2.relativeTo;
                                var402 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var444 = (e1.cx + e1.xr) * 24.0;
                        var454 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var41 = (var13 - var444) * (var13 - var444) + (var402 - var454) * (var402 - var454) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        if (area2.relativeTo == null) {
                            var482 = area2.x;
                        } else {
                            relativeTo17 = area2.relativeTo;
                            var482 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if ((e1.cx + e1.xr) * 24.0 >= var482 - area2.widPx * 0.5 - e1.radius * 0.75) {
                            if (area2.relativeTo == null) {
                                var512 = area2.x;
                            } else {
                                relativeTo18 = area2.relativeTo;
                                var512 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var540 = (e1.cx + e1.xr) * 24.0 < var512 + area2.widPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var540 = false;
                        }
                        if (var540) {
                            if (area2.relativeTo == null) {
                                var543 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = area2.relativeTo;
                                    var543 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo20 = area2.relativeTo;
                                    var543 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var598 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var543 - area2.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            var598 = false;
                        }
                        if (var598) {
                            if (area2.relativeTo == null) {
                                var601 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = area2.relativeTo;
                                    var601 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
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
            if (var41) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var660: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(660602880)) {
                    var663 = true;
                } else {
                    var668 = Math.ffloor(var660 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(660602880);
                    if (get2 == null || var668 >= get2.frames || !false) {
                        if (var668 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var668;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(660602880, var668);
                                e1Cd.fastCheck.set(660602880, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var663 = false;
                }
                var687 = !var663;
            } else {
                var687 = false;
            }
            if (var687) {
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
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        var vChargeAnim: String;
        var out10: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ofString2: haxe.io.Bytes;
        var var174: Int;
        var out11: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out12: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out13: haxe.io.BytesBuffer;
        var out14: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var vChargeAnimSpd: Float;
        var out16: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        var bytesAlignBuffer4: hl.Bytes;
        var vExecAnim: String;
        var out19: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ofString3: haxe.io.Bytes;
        var var313: Int;
        var out20: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out21: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out22: haxe.io.BytesBuffer;
        var out23: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out24: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var vExecAnimSpd: Float;
        var out25: haxe.io.BytesBuffer;
        var bytesAlignBuffer5: hl.Bytes;
        var vFxId: String;
        var out26: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ofString4: haxe.io.Bytes;
        var var415: Int;
        var out27: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out28: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out29: haxe.io.BytesBuffer;
        var out30: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out31: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out32: haxe.io.BytesBuffer;
        var vId: String;
        var out33: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ofString5: haxe.io.Bytes;
        var var498: Int;
        var out34: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out35: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out36: haxe.io.BytesBuffer;
        var bytesAlignBuffer6: hl.Bytes;
        var v1: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var out40: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var fbits1: Int;
        var var688: Int;
        var out41: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var out42: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var out43: haxe.io.BytesBuffer;
        var out44: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out45: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var v1Ang: Float;
        var out46: haxe.io.BytesBuffer;
        var bytesAlignBuffer7: hl.Bytes;
        var out47: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out48: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var v1Bump: Float;
        var out49: haxe.io.BytesBuffer;
        var bytesAlignBuffer8: hl.Bytes;
        var out50: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var out51: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var var842: Int;
        var out52: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out53: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var out54: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var var875: Int;
        var out55: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var out56: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var out57: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var v1Chance: Float;
        var out58: haxe.io.BytesBuffer;
        var bytesAlignBuffer9: hl.Bytes;
        var out59: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var out60: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var v1Count: Int;
        var out61: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var out62: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var out63: haxe.io.BytesBuffer;
        var out64: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var out65: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var v1Delay: Float;
        var out66: haxe.io.BytesBuffer;
        var bytesAlignBuffer10: hl.Bytes;
        var out67: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var out68: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var v1Distance: Float;
        var out69: haxe.io.BytesBuffer;
        var bytesAlignBuffer11: hl.Bytes;
        var out70: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var out71: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos52: Int;
        var v1Dps: Int;
        var out72: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos53: Int;
        var out73: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos54: Int;
        var out74: haxe.io.BytesBuffer;
        var out75: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos55: Int;
        var out76: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos56: Int;
        var v1Duration: Float;
        var out77: haxe.io.BytesBuffer;
        var bytesAlignBuffer12: hl.Bytes;
        var out78: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos57: Int;
        var out79: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos58: Int;
        var v1Duration2: Float;
        var out80: haxe.io.BytesBuffer;
        var bytesAlignBuffer13: hl.Bytes;
        var out81: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos59: Int;
        var out82: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos60: Int;
        var v1EffectCD: Float;
        var out83: haxe.io.BytesBuffer;
        var bytesAlignBuffer14: hl.Bytes;
        var out84: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos61: Int;
        var out85: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos62: Int;
        var v1Frict: Float;
        var out86: haxe.io.BytesBuffer;
        var bytesAlignBuffer15: hl.Bytes;
        var out87: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos63: Int;
        var out88: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos64: Int;
        var v1Height: Float;
        var out89: haxe.io.BytesBuffer;
        var bytesAlignBuffer16: hl.Bytes;
        var out90: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos65: Int;
        var out91: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos66: Int;
        var v1Life: Float;
        var out92: haxe.io.BytesBuffer;
        var bytesAlignBuffer17: hl.Bytes;
        var out93: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos67: Int;
        var out94: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos68: Int;
        var v1Lock: Float;
        var out95: haxe.io.BytesBuffer;
        var bytesAlignBuffer18: hl.Bytes;
        var out96: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos69: Int;
        var out97: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos70: Int;
        var v1Max: Int;
        var out98: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos71: Int;
        var out99: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos72: Int;
        var out100: haxe.io.BytesBuffer;
        var v1Mob: String;
        var out101: haxe.io.BytesBuffer;
        var b73: hl.Bytes;
        var pos73: Int;
        var ofString6: haxe.io.Bytes;
        var var1563: Int;
        var out102: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos74: Int;
        var out103: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos75: Int;
        var out104: haxe.io.BytesBuffer;
        var out105: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos76: Int;
        var out106: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos77: Int;
        var v1Move: Float;
        var out107: haxe.io.BytesBuffer;
        var bytesAlignBuffer19: hl.Bytes;
        var out108: haxe.io.BytesBuffer;
        var b78: hl.Bytes;
        var pos78: Int;
        var out109: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos79: Int;
        var v1Range: Int;
        var out110: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos80: Int;
        var out111: haxe.io.BytesBuffer;
        var b81: hl.Bytes;
        var pos81: Int;
        var out112: haxe.io.BytesBuffer;
        var out113: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos82: Int;
        var out114: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos83: Int;
        var v1Speed: Float;
        var out115: haxe.io.BytesBuffer;
        var bytesAlignBuffer20: hl.Bytes;
        var out116: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos84: Int;
        var out117: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos85: Int;
        var v1StayDuration: Float;
        var out118: haxe.io.BytesBuffer;
        var bytesAlignBuffer21: hl.Bytes;
        var out119: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos86: Int;
        var out120: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos87: Int;
        var v1StunTime: Float;
        var out121: haxe.io.BytesBuffer;
        var bytesAlignBuffer22: hl.Bytes;
        var out122: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos88: Int;
        var out123: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos89: Int;
        var v1Tick: Float;
        var out124: haxe.io.BytesBuffer;
        var bytesAlignBuffer23: hl.Bytes;
        var out125: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos90: Int;
        var out126: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos91: Int;
        var v1TriggerDelay: Float;
        var out127: haxe.io.BytesBuffer;
        var bytesAlignBuffer24: hl.Bytes;
        var out128: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos92: Int;
        var out129: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos93: Int;
        var v1TriggerDelay2: Float;
        var out130: haxe.io.BytesBuffer;
        var bytesAlignBuffer25: hl.Bytes;
        var out131: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos94: Int;
        var out132: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos95: Int;
        var v1TriggerDistance: Float;
        var out133: haxe.io.BytesBuffer;
        var bytesAlignBuffer26: hl.Bytes;
        var out134: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos96: Int;
        var out135: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos97: Int;
        var v1Width: Float;
        var out136: haxe.io.BytesBuffer;
        var bytesAlignBuffer27: hl.Bytes;
        var out137: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos98: Int;
        var out138: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos99: Int;
        var v1X: Float;
        var out139: haxe.io.BytesBuffer;
        var bytesAlignBuffer28: hl.Bytes;
        var out140: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos100: Int;
        var out141: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos101: Int;
        var v1Y: Float;
        var out142: haxe.io.BytesBuffer;
        var bytesAlignBuffer29: hl.Bytes;
        var bytesAlignBuffer30: hl.Bytes;
        var vSfxCharge: String;
        var out144: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos102: Int;
        var ofString7: haxe.io.Bytes;
        var var2250: Int;
        var out145: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos103: Int;
        var out146: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos104: Int;
        var out147: haxe.io.BytesBuffer;
        var vSfxHit: String;
        var out148: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos105: Int;
        var ofString8: haxe.io.Bytes;
        var var2302: Int;
        var out149: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos106: Int;
        var out150: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos107: Int;
        var out151: haxe.io.BytesBuffer;
        var vSfxRelease: String;
        var out152: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos108: Int;
        var ofString9: haxe.io.Bytes;
        var var2354: Int;
        var out153: haxe.io.BytesBuffer;
        var b109: hl.Bytes;
        var pos109: Int;
        var out154: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos110: Int;
        var out155: haxe.io.BytesBuffer;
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
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var61;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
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
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vCharge);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            if (fbits & 1 != 0) {
                vChargeAnim = v.chargeAnim;
                if (vChargeAnim == null) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b7 = (@:privateAccess out10.b);
                    pos7 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos7 + 1;
                    b7[pos7] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(vChargeAnim, null);
                    var174 = ofString2.length + 1;
                    if (var174 >= 0 && var174 < 128) {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b8 = (@:privateAccess out11.b);
                        pos8 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos8 + 1;
                        b8[pos8] = var174;
                    } else {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b9 = (@:privateAccess out12.b);
                        pos9 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos9 + 1;
                        b9[pos9] = 128;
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
                    out14 = __ctx.out;
                    if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                        (@:privateAccess out14.__expand(0));
                    }
                    b10 = (@:privateAccess out14.b);
                    pos10 = (@:privateAccess out14.pos);
                    @:privateAccess out14.pos = pos10 + 1;
                    b10[pos10] = 0;
                } else {
                    out15 = __ctx.out;
                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                        (@:privateAccess out15.__expand(0));
                    }
                    b11 = (@:privateAccess out15.b);
                    pos11 = (@:privateAccess out15.pos);
                    @:privateAccess out15.pos = pos11 + 1;
                    b11[pos11] = 1;
                    vChargeAnimSpd = cast(v.chargeAnimSpd, Float);
                    out16 = __ctx.out;
                    if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                        (@:privateAccess out16.__expand(0));
                    }
                    if ((@:privateAccess out16.pos) & 3 == 0) {
                        (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), vChargeAnimSpd);
                    } else {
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
                vExecAnim = v.execAnim;
                if (vExecAnim == null) {
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    b13 = (@:privateAccess out19.b);
                    pos13 = (@:privateAccess out19.pos);
                    @:privateAccess out19.pos = pos13 + 1;
                    b13[pos13] = 0;
                } else {
                    ofString3 = haxe.io.Bytes.ofString(vExecAnim, null);
                    var313 = ofString3.length + 1;
                    if (var313 >= 0 && var313 < 128) {
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        b14 = (@:privateAccess out20.b);
                        pos14 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos14 + 1;
                        b14[pos14] = var313;
                    } else {
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                            (@:privateAccess out21.__expand(0));
                        }
                        b15 = (@:privateAccess out21.b);
                        pos15 = (@:privateAccess out21.pos);
                        @:privateAccess out21.pos = pos15 + 1;
                        b15[pos15] = 128;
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
                    out23 = __ctx.out;
                    if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                        (@:privateAccess out23.__expand(0));
                    }
                    b16 = (@:privateAccess out23.b);
                    pos16 = (@:privateAccess out23.pos);
                    @:privateAccess out23.pos = pos16 + 1;
                    b16[pos16] = 0;
                } else {
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    b17 = (@:privateAccess out24.b);
                    pos17 = (@:privateAccess out24.pos);
                    @:privateAccess out24.pos = pos17 + 1;
                    b17[pos17] = 1;
                    vExecAnimSpd = cast(v.execAnimSpd, Float);
                    out25 = __ctx.out;
                    if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                        (@:privateAccess out25.__expand(0));
                    }
                    if ((@:privateAccess out25.pos) & 3 == 0) {
                        (@:privateAccess out25.b).setF32((@:privateAccess out25.pos), vExecAnimSpd);
                    } else {
                        bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer5.setF32(0, vExecAnimSpd);
                        ((@:privateAccess out25.b)).blit((@:privateAccess out25.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out25.pos += 4;
                }
            }
            if (fbits & 16 != 0) {
                vFxId = v.fxId;
                if (vFxId == null) {
                    out26 = __ctx.out;
                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                        (@:privateAccess out26.__expand(0));
                    }
                    b18 = (@:privateAccess out26.b);
                    pos18 = (@:privateAccess out26.pos);
                    @:privateAccess out26.pos = pos18 + 1;
                    b18[pos18] = 0;
                } else {
                    ofString4 = haxe.io.Bytes.ofString(vFxId, null);
                    var415 = ofString4.length + 1;
                    if (var415 >= 0 && var415 < 128) {
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        b19 = (@:privateAccess out27.b);
                        pos19 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos19 + 1;
                        b19[pos19] = var415;
                    } else {
                        out28 = __ctx.out;
                        if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                            (@:privateAccess out28.__expand(0));
                        }
                        b20 = (@:privateAccess out28.b);
                        pos20 = (@:privateAccess out28.pos);
                        @:privateAccess out28.pos = pos20 + 1;
                        b20[pos20] = 128;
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
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                b21 = (@:privateAccess out30.b);
                pos21 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos21 + 1;
                b21[pos21] = vHitFrame;
            } else {
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                b22 = (@:privateAccess out31.b);
                pos22 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos22 + 1;
                b22[pos22] = 128;
                out32 = __ctx.out;
                if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                    (@:privateAccess out32.__expand(0));
                }
                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), vHitFrame);
                @:privateAccess out32.pos += 4;
            }
            if (fbits & 32 != 0) {
                vId = v.id;
                if (vId == null) {
                    out33 = __ctx.out;
                    if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                        (@:privateAccess out33.__expand(0));
                    }
                    b23 = (@:privateAccess out33.b);
                    pos23 = (@:privateAccess out33.pos);
                    @:privateAccess out33.pos = pos23 + 1;
                    b23[pos23] = 0;
                } else {
                    ofString5 = haxe.io.Bytes.ofString(vId, null);
                    var498 = ofString5.length + 1;
                    if (var498 >= 0 && var498 < 128) {
                        out34 = __ctx.out;
                        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                            (@:privateAccess out34.__expand(0));
                        }
                        b24 = (@:privateAccess out34.b);
                        pos24 = (@:privateAccess out34.pos);
                        @:privateAccess out34.pos = pos24 + 1;
                        b24[pos24] = var498;
                    } else {
                        out35 = __ctx.out;
                        if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                            (@:privateAccess out35.__expand(0));
                        }
                        b25 = (@:privateAccess out35.b);
                        pos25 = (@:privateAccess out35.pos);
                        @:privateAccess out35.pos = pos25 + 1;
                        b25[pos25] = 128;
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
                v1 = v.props;
                if (v1 == null) {
                    out40 = __ctx.out;
                    if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                        (@:privateAccess out40.__expand(0));
                    }
                    b28 = (@:privateAccess out40.b);
                    pos28 = (@:privateAccess out40.pos);
                    @:privateAccess out40.pos = pos28 + 1;
                    b28[pos28] = 0;
                } else {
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
                    var688 = fbits1 + 1;
                    if (fbits1 + 1 >= 0 && fbits1 + 1 < 128) {
                        out41 = __ctx.out;
                        if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                            (@:privateAccess out41.__expand(0));
                        }
                        b29 = (@:privateAccess out41.b);
                        pos29 = (@:privateAccess out41.pos);
                        @:privateAccess out41.pos = pos29 + 1;
                        b29[pos29] = var688;
                    } else {
                        out42 = __ctx.out;
                        if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                            (@:privateAccess out42.__expand(0));
                        }
                        b30 = (@:privateAccess out42.b);
                        pos30 = (@:privateAccess out42.pos);
                        @:privateAccess out42.pos = pos30 + 1;
                        b30[pos30] = 128;
                        out43 = __ctx.out;
                        if ((@:privateAccess out43.size) < (@:privateAccess out43.pos) + 4) {
                            (@:privateAccess out43.__expand(0));
                        }
                        (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), var688);
                        @:privateAccess out43.pos += 4;
                    }
                    if (fbits1 & 1 != 0) {
                        if (v1.ang == null) {
                            out44 = __ctx.out;
                            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                (@:privateAccess out44.__expand(0));
                            }
                            b31 = (@:privateAccess out44.b);
                            pos31 = (@:privateAccess out44.pos);
                            @:privateAccess out44.pos = pos31 + 1;
                            b31[pos31] = 0;
                        } else {
                            out45 = __ctx.out;
                            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                (@:privateAccess out45.__expand(0));
                            }
                            b32 = (@:privateAccess out45.b);
                            pos32 = (@:privateAccess out45.pos);
                            @:privateAccess out45.pos = pos32 + 1;
                            b32[pos32] = 1;
                            v1Ang = cast(v1.ang, Float);
                            out46 = __ctx.out;
                            if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                                (@:privateAccess out46.__expand(0));
                            }
                            if ((@:privateAccess out46.pos) & 3 == 0) {
                                (@:privateAccess out46.b).setF32((@:privateAccess out46.pos), v1Ang);
                            } else {
                                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer7.setF32(0, v1Ang);
                                ((@:privateAccess out46.b)).blit((@:privateAccess out46.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out46.pos += 4;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (v1.bump == null) {
                            out47 = __ctx.out;
                            if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                                (@:privateAccess out47.__expand(0));
                            }
                            b33 = (@:privateAccess out47.b);
                            pos33 = (@:privateAccess out47.pos);
                            @:privateAccess out47.pos = pos33 + 1;
                            b33[pos33] = 0;
                        } else {
                            out48 = __ctx.out;
                            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                (@:privateAccess out48.__expand(0));
                            }
                            b34 = (@:privateAccess out48.b);
                            pos34 = (@:privateAccess out48.pos);
                            @:privateAccess out48.pos = pos34 + 1;
                            b34[pos34] = 1;
                            v1Bump = cast(v1.bump, Float);
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.size) < (@:privateAccess out49.pos) + 4) {
                                (@:privateAccess out49.__expand(0));
                            }
                            if ((@:privateAccess out49.pos) & 3 == 0) {
                                (@:privateAccess out49.b).setF32((@:privateAccess out49.pos), v1Bump);
                            } else {
                                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer8.setF32(0, v1Bump);
                                ((@:privateAccess out49.b)).blit((@:privateAccess out49.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out49.pos += 4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        if (v1.canCancelOtherSkills == null) {
                            out50 = __ctx.out;
                            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                (@:privateAccess out50.__expand(0));
                            }
                            b35 = (@:privateAccess out50.b);
                            pos35 = (@:privateAccess out50.pos);
                            @:privateAccess out50.pos = pos35 + 1;
                            b35[pos35] = 0;
                        } else {
                            out51 = __ctx.out;
                            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                (@:privateAccess out51.__expand(0));
                            }
                            b36 = (@:privateAccess out51.b);
                            pos36 = (@:privateAccess out51.pos);
                            @:privateAccess out51.pos = pos36 + 1;
                            b36[pos36] = 1;
                            var842 = (cast(v1.canCancelOtherSkills, Bool) ? 1 : 0);
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                                (@:privateAccess out52.__expand(0));
                            }
                            b37 = (@:privateAccess out52.b);
                            pos37 = (@:privateAccess out52.pos);
                            @:privateAccess out52.pos = pos37 + 1;
                            b37[pos37] = var842;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        if (v1.canTriggerThroughWall == null) {
                            out53 = __ctx.out;
                            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                (@:privateAccess out53.__expand(0));
                            }
                            b38 = (@:privateAccess out53.b);
                            pos38 = (@:privateAccess out53.pos);
                            @:privateAccess out53.pos = pos38 + 1;
                            b38[pos38] = 0;
                        } else {
                            out54 = __ctx.out;
                            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                (@:privateAccess out54.__expand(0));
                            }
                            b39 = (@:privateAccess out54.b);
                            pos39 = (@:privateAccess out54.pos);
                            @:privateAccess out54.pos = pos39 + 1;
                            b39[pos39] = 1;
                            var875 = (cast(v1.canTriggerThroughWall, Bool) ? 1 : 0);
                            out55 = __ctx.out;
                            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                                (@:privateAccess out55.__expand(0));
                            }
                            b40 = (@:privateAccess out55.b);
                            pos40 = (@:privateAccess out55.pos);
                            @:privateAccess out55.pos = pos40 + 1;
                            b40[pos40] = var875;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (v1.chance == null) {
                            out56 = __ctx.out;
                            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                (@:privateAccess out56.__expand(0));
                            }
                            b41 = (@:privateAccess out56.b);
                            pos41 = (@:privateAccess out56.pos);
                            @:privateAccess out56.pos = pos41 + 1;
                            b41[pos41] = 0;
                        } else {
                            out57 = __ctx.out;
                            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                (@:privateAccess out57.__expand(0));
                            }
                            b42 = (@:privateAccess out57.b);
                            pos42 = (@:privateAccess out57.pos);
                            @:privateAccess out57.pos = pos42 + 1;
                            b42[pos42] = 1;
                            v1Chance = cast(v1.chance, Float);
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                                (@:privateAccess out58.__expand(0));
                            }
                            if ((@:privateAccess out58.pos) & 3 == 0) {
                                (@:privateAccess out58.b).setF32((@:privateAccess out58.pos), v1Chance);
                            } else {
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer9.setF32(0, v1Chance);
                                ((@:privateAccess out58.b)).blit((@:privateAccess out58.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out58.pos += 4;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        if (v1.count == null) {
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            b43 = (@:privateAccess out59.b);
                            pos43 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos43 + 1;
                            b43[pos43] = 0;
                        } else {
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                (@:privateAccess out60.__expand(0));
                            }
                            b44 = (@:privateAccess out60.b);
                            pos44 = (@:privateAccess out60.pos);
                            @:privateAccess out60.pos = pos44 + 1;
                            b44[pos44] = 1;
                            v1Count = cast(v1.count, Int);
                            if (v1Count >= 0 && v1Count < 128) {
                                out61 = __ctx.out;
                                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                    (@:privateAccess out61.__expand(0));
                                }
                                b45 = (@:privateAccess out61.b);
                                pos45 = (@:privateAccess out61.pos);
                                @:privateAccess out61.pos = pos45 + 1;
                                b45[pos45] = v1Count;
                            } else {
                                out62 = __ctx.out;
                                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                    (@:privateAccess out62.__expand(0));
                                }
                                b46 = (@:privateAccess out62.b);
                                pos46 = (@:privateAccess out62.pos);
                                @:privateAccess out62.pos = pos46 + 1;
                                b46[pos46] = 128;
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
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            b47 = (@:privateAccess out64.b);
                            pos47 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos47 + 1;
                            b47[pos47] = 0;
                        } else {
                            out65 = __ctx.out;
                            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                (@:privateAccess out65.__expand(0));
                            }
                            b48 = (@:privateAccess out65.b);
                            pos48 = (@:privateAccess out65.pos);
                            @:privateAccess out65.pos = pos48 + 1;
                            b48[pos48] = 1;
                            v1Delay = cast(v1.delay, Float);
                            out66 = __ctx.out;
                            if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                                (@:privateAccess out66.__expand(0));
                            }
                            if ((@:privateAccess out66.pos) & 3 == 0) {
                                (@:privateAccess out66.b).setF32((@:privateAccess out66.pos), v1Delay);
                            } else {
                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer10.setF32(0, v1Delay);
                                ((@:privateAccess out66.b)).blit((@:privateAccess out66.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out66.pos += 4;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (v1.distance == null) {
                            out67 = __ctx.out;
                            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                                (@:privateAccess out67.__expand(0));
                            }
                            b49 = (@:privateAccess out67.b);
                            pos49 = (@:privateAccess out67.pos);
                            @:privateAccess out67.pos = pos49 + 1;
                            b49[pos49] = 0;
                        } else {
                            out68 = __ctx.out;
                            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                                (@:privateAccess out68.__expand(0));
                            }
                            b50 = (@:privateAccess out68.b);
                            pos50 = (@:privateAccess out68.pos);
                            @:privateAccess out68.pos = pos50 + 1;
                            b50[pos50] = 1;
                            v1Distance = cast(v1.distance, Float);
                            out69 = __ctx.out;
                            if ((@:privateAccess out69.size) < (@:privateAccess out69.pos) + 4) {
                                (@:privateAccess out69.__expand(0));
                            }
                            if ((@:privateAccess out69.pos) & 3 == 0) {
                                (@:privateAccess out69.b).setF32((@:privateAccess out69.pos), v1Distance);
                            } else {
                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer11.setF32(0, v1Distance);
                                ((@:privateAccess out69.b)).blit((@:privateAccess out69.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out69.pos += 4;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        if (v1.dps == null) {
                            out70 = __ctx.out;
                            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                (@:privateAccess out70.__expand(0));
                            }
                            b51 = (@:privateAccess out70.b);
                            pos51 = (@:privateAccess out70.pos);
                            @:privateAccess out70.pos = pos51 + 1;
                            b51[pos51] = 0;
                        } else {
                            out71 = __ctx.out;
                            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                                (@:privateAccess out71.__expand(0));
                            }
                            b52 = (@:privateAccess out71.b);
                            pos52 = (@:privateAccess out71.pos);
                            @:privateAccess out71.pos = pos52 + 1;
                            b52[pos52] = 1;
                            v1Dps = cast(v1.dps, Int);
                            if (v1Dps >= 0 && v1Dps < 128) {
                                out72 = __ctx.out;
                                if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                    (@:privateAccess out72.__expand(0));
                                }
                                b53 = (@:privateAccess out72.b);
                                pos53 = (@:privateAccess out72.pos);
                                @:privateAccess out72.pos = pos53 + 1;
                                b53[pos53] = v1Dps;
                            } else {
                                out73 = __ctx.out;
                                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                    (@:privateAccess out73.__expand(0));
                                }
                                b54 = (@:privateAccess out73.b);
                                pos54 = (@:privateAccess out73.pos);
                                @:privateAccess out73.pos = pos54 + 1;
                                b54[pos54] = 128;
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
                            out75 = __ctx.out;
                            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                                (@:privateAccess out75.__expand(0));
                            }
                            b55 = (@:privateAccess out75.b);
                            pos55 = (@:privateAccess out75.pos);
                            @:privateAccess out75.pos = pos55 + 1;
                            b55[pos55] = 0;
                        } else {
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                (@:privateAccess out76.__expand(0));
                            }
                            b56 = (@:privateAccess out76.b);
                            pos56 = (@:privateAccess out76.pos);
                            @:privateAccess out76.pos = pos56 + 1;
                            b56[pos56] = 1;
                            v1Duration = cast(v1.duration, Float);
                            out77 = __ctx.out;
                            if ((@:privateAccess out77.size) < (@:privateAccess out77.pos) + 4) {
                                (@:privateAccess out77.__expand(0));
                            }
                            if ((@:privateAccess out77.pos) & 3 == 0) {
                                (@:privateAccess out77.b).setF32((@:privateAccess out77.pos), v1Duration);
                            } else {
                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer12.setF32(0, v1Duration);
                                ((@:privateAccess out77.b)).blit((@:privateAccess out77.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out77.pos += 4;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (v1.duration2 == null) {
                            out78 = __ctx.out;
                            if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                (@:privateAccess out78.__expand(0));
                            }
                            b57 = (@:privateAccess out78.b);
                            pos57 = (@:privateAccess out78.pos);
                            @:privateAccess out78.pos = pos57 + 1;
                            b57[pos57] = 0;
                        } else {
                            out79 = __ctx.out;
                            if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                                (@:privateAccess out79.__expand(0));
                            }
                            b58 = (@:privateAccess out79.b);
                            pos58 = (@:privateAccess out79.pos);
                            @:privateAccess out79.pos = pos58 + 1;
                            b58[pos58] = 1;
                            v1Duration2 = cast(v1.duration2, Float);
                            out80 = __ctx.out;
                            if ((@:privateAccess out80.size) < (@:privateAccess out80.pos) + 4) {
                                (@:privateAccess out80.__expand(0));
                            }
                            if ((@:privateAccess out80.pos) & 3 == 0) {
                                (@:privateAccess out80.b).setF32((@:privateAccess out80.pos), v1Duration2);
                            } else {
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer13.setF32(0, v1Duration2);
                                ((@:privateAccess out80.b)).blit((@:privateAccess out80.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out80.pos += 4;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (v1.effectCD == null) {
                            out81 = __ctx.out;
                            if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                (@:privateAccess out81.__expand(0));
                            }
                            b59 = (@:privateAccess out81.b);
                            pos59 = (@:privateAccess out81.pos);
                            @:privateAccess out81.pos = pos59 + 1;
                            b59[pos59] = 0;
                        } else {
                            out82 = __ctx.out;
                            if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                                (@:privateAccess out82.__expand(0));
                            }
                            b60 = (@:privateAccess out82.b);
                            pos60 = (@:privateAccess out82.pos);
                            @:privateAccess out82.pos = pos60 + 1;
                            b60[pos60] = 1;
                            v1EffectCD = cast(v1.effectCD, Float);
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.size) < (@:privateAccess out83.pos) + 4) {
                                (@:privateAccess out83.__expand(0));
                            }
                            if ((@:privateAccess out83.pos) & 3 == 0) {
                                (@:privateAccess out83.b).setF32((@:privateAccess out83.pos), v1EffectCD);
                            } else {
                                bytesAlignBuffer14 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer14.setF32(0, v1EffectCD);
                                ((@:privateAccess out83.b)).blit((@:privateAccess out83.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out83.pos += 4;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (v1.frict == null) {
                            out84 = __ctx.out;
                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                (@:privateAccess out84.__expand(0));
                            }
                            b61 = (@:privateAccess out84.b);
                            pos61 = (@:privateAccess out84.pos);
                            @:privateAccess out84.pos = pos61 + 1;
                            b61[pos61] = 0;
                        } else {
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                (@:privateAccess out85.__expand(0));
                            }
                            b62 = (@:privateAccess out85.b);
                            pos62 = (@:privateAccess out85.pos);
                            @:privateAccess out85.pos = pos62 + 1;
                            b62[pos62] = 1;
                            v1Frict = cast(v1.frict, Float);
                            out86 = __ctx.out;
                            if ((@:privateAccess out86.size) < (@:privateAccess out86.pos) + 4) {
                                (@:privateAccess out86.__expand(0));
                            }
                            if ((@:privateAccess out86.pos) & 3 == 0) {
                                (@:privateAccess out86.b).setF32((@:privateAccess out86.pos), v1Frict);
                            } else {
                                bytesAlignBuffer15 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer15.setF32(0, v1Frict);
                                ((@:privateAccess out86.b)).blit((@:privateAccess out86.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out86.pos += 4;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (v1.height == null) {
                            out87 = __ctx.out;
                            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                (@:privateAccess out87.__expand(0));
                            }
                            b63 = (@:privateAccess out87.b);
                            pos63 = (@:privateAccess out87.pos);
                            @:privateAccess out87.pos = pos63 + 1;
                            b63[pos63] = 0;
                        } else {
                            out88 = __ctx.out;
                            if ((@:privateAccess out88.pos) == (@:privateAccess out88.size)) {
                                (@:privateAccess out88.__expand(0));
                            }
                            b64 = (@:privateAccess out88.b);
                            pos64 = (@:privateAccess out88.pos);
                            @:privateAccess out88.pos = pos64 + 1;
                            b64[pos64] = 1;
                            v1Height = cast(v1.height, Float);
                            out89 = __ctx.out;
                            if ((@:privateAccess out89.size) < (@:privateAccess out89.pos) + 4) {
                                (@:privateAccess out89.__expand(0));
                            }
                            if ((@:privateAccess out89.pos) & 3 == 0) {
                                (@:privateAccess out89.b).setF32((@:privateAccess out89.pos), v1Height);
                            } else {
                                bytesAlignBuffer16 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer16.setF32(0, v1Height);
                                ((@:privateAccess out89.b)).blit((@:privateAccess out89.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out89.pos += 4;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (v1.life == null) {
                            out90 = __ctx.out;
                            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                (@:privateAccess out90.__expand(0));
                            }
                            b65 = (@:privateAccess out90.b);
                            pos65 = (@:privateAccess out90.pos);
                            @:privateAccess out90.pos = pos65 + 1;
                            b65[pos65] = 0;
                        } else {
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                (@:privateAccess out91.__expand(0));
                            }
                            b66 = (@:privateAccess out91.b);
                            pos66 = (@:privateAccess out91.pos);
                            @:privateAccess out91.pos = pos66 + 1;
                            b66[pos66] = 1;
                            v1Life = cast(v1.life, Float);
                            out92 = __ctx.out;
                            if ((@:privateAccess out92.size) < (@:privateAccess out92.pos) + 4) {
                                (@:privateAccess out92.__expand(0));
                            }
                            if ((@:privateAccess out92.pos) & 3 == 0) {
                                (@:privateAccess out92.b).setF32((@:privateAccess out92.pos), v1Life);
                            } else {
                                bytesAlignBuffer17 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer17.setF32(0, v1Life);
                                ((@:privateAccess out92.b)).blit((@:privateAccess out92.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out92.pos += 4;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (v1.lock == null) {
                            out93 = __ctx.out;
                            if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                (@:privateAccess out93.__expand(0));
                            }
                            b67 = (@:privateAccess out93.b);
                            pos67 = (@:privateAccess out93.pos);
                            @:privateAccess out93.pos = pos67 + 1;
                            b67[pos67] = 0;
                        } else {
                            out94 = __ctx.out;
                            if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                                (@:privateAccess out94.__expand(0));
                            }
                            b68 = (@:privateAccess out94.b);
                            pos68 = (@:privateAccess out94.pos);
                            @:privateAccess out94.pos = pos68 + 1;
                            b68[pos68] = 1;
                            v1Lock = cast(v1.lock, Float);
                            out95 = __ctx.out;
                            if ((@:privateAccess out95.size) < (@:privateAccess out95.pos) + 4) {
                                (@:privateAccess out95.__expand(0));
                            }
                            if ((@:privateAccess out95.pos) & 3 == 0) {
                                (@:privateAccess out95.b).setF32((@:privateAccess out95.pos), v1Lock);
                            } else {
                                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer18.setF32(0, v1Lock);
                                ((@:privateAccess out95.b)).blit((@:privateAccess out95.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out95.pos += 4;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        if (v1.max == null) {
                            out96 = __ctx.out;
                            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                (@:privateAccess out96.__expand(0));
                            }
                            b69 = (@:privateAccess out96.b);
                            pos69 = (@:privateAccess out96.pos);
                            @:privateAccess out96.pos = pos69 + 1;
                            b69[pos69] = 0;
                        } else {
                            out97 = __ctx.out;
                            if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                                (@:privateAccess out97.__expand(0));
                            }
                            b70 = (@:privateAccess out97.b);
                            pos70 = (@:privateAccess out97.pos);
                            @:privateAccess out97.pos = pos70 + 1;
                            b70[pos70] = 1;
                            v1Max = cast(v1.max, Int);
                            if (v1Max >= 0 && v1Max < 128) {
                                out98 = __ctx.out;
                                if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                                    (@:privateAccess out98.__expand(0));
                                }
                                b71 = (@:privateAccess out98.b);
                                pos71 = (@:privateAccess out98.pos);
                                @:privateAccess out98.pos = pos71 + 1;
                                b71[pos71] = v1Max;
                            } else {
                                out99 = __ctx.out;
                                if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                    (@:privateAccess out99.__expand(0));
                                }
                                b72 = (@:privateAccess out99.b);
                                pos72 = (@:privateAccess out99.pos);
                                @:privateAccess out99.pos = pos72 + 1;
                                b72[pos72] = 128;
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
                        v1Mob = v1.mob;
                        if (v1Mob == null) {
                            out101 = __ctx.out;
                            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                (@:privateAccess out101.__expand(0));
                            }
                            b73 = (@:privateAccess out101.b);
                            pos73 = (@:privateAccess out101.pos);
                            @:privateAccess out101.pos = pos73 + 1;
                            b73[pos73] = 0;
                        } else {
                            ofString6 = haxe.io.Bytes.ofString(v1Mob, null);
                            var1563 = ofString6.length + 1;
                            if (var1563 >= 0 && var1563 < 128) {
                                out102 = __ctx.out;
                                if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                    (@:privateAccess out102.__expand(0));
                                }
                                b74 = (@:privateAccess out102.b);
                                pos74 = (@:privateAccess out102.pos);
                                @:privateAccess out102.pos = pos74 + 1;
                                b74[pos74] = var1563;
                            } else {
                                out103 = __ctx.out;
                                if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                                    (@:privateAccess out103.__expand(0));
                                }
                                b75 = (@:privateAccess out103.b);
                                pos75 = (@:privateAccess out103.pos);
                                @:privateAccess out103.pos = pos75 + 1;
                                b75[pos75] = 128;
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
                            out105 = __ctx.out;
                            if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                                (@:privateAccess out105.__expand(0));
                            }
                            b76 = (@:privateAccess out105.b);
                            pos76 = (@:privateAccess out105.pos);
                            @:privateAccess out105.pos = pos76 + 1;
                            b76[pos76] = 0;
                        } else {
                            out106 = __ctx.out;
                            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                                (@:privateAccess out106.__expand(0));
                            }
                            b77 = (@:privateAccess out106.b);
                            pos77 = (@:privateAccess out106.pos);
                            @:privateAccess out106.pos = pos77 + 1;
                            b77[pos77] = 1;
                            v1Move = cast(v1.move, Float);
                            out107 = __ctx.out;
                            if ((@:privateAccess out107.size) < (@:privateAccess out107.pos) + 4) {
                                (@:privateAccess out107.__expand(0));
                            }
                            if ((@:privateAccess out107.pos) & 3 == 0) {
                                (@:privateAccess out107.b).setF32((@:privateAccess out107.pos), v1Move);
                            } else {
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
                            out108 = __ctx.out;
                            if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                (@:privateAccess out108.__expand(0));
                            }
                            b78 = (@:privateAccess out108.b);
                            pos78 = (@:privateAccess out108.pos);
                            @:privateAccess out108.pos = pos78 + 1;
                            b78[pos78] = 0;
                        } else {
                            out109 = __ctx.out;
                            if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                (@:privateAccess out109.__expand(0));
                            }
                            b79 = (@:privateAccess out109.b);
                            pos79 = (@:privateAccess out109.pos);
                            @:privateAccess out109.pos = pos79 + 1;
                            b79[pos79] = 1;
                            v1Range = cast(v1.range, Int);
                            if (v1Range >= 0 && v1Range < 128) {
                                out110 = __ctx.out;
                                if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                    (@:privateAccess out110.__expand(0));
                                }
                                b80 = (@:privateAccess out110.b);
                                pos80 = (@:privateAccess out110.pos);
                                @:privateAccess out110.pos = pos80 + 1;
                                b80[pos80] = v1Range;
                            } else {
                                out111 = __ctx.out;
                                if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                                    (@:privateAccess out111.__expand(0));
                                }
                                b81 = (@:privateAccess out111.b);
                                pos81 = (@:privateAccess out111.pos);
                                @:privateAccess out111.pos = pos81 + 1;
                                b81[pos81] = 128;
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
                            out113 = __ctx.out;
                            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                (@:privateAccess out113.__expand(0));
                            }
                            b82 = (@:privateAccess out113.b);
                            pos82 = (@:privateAccess out113.pos);
                            @:privateAccess out113.pos = pos82 + 1;
                            b82[pos82] = 0;
                        } else {
                            out114 = __ctx.out;
                            if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                (@:privateAccess out114.__expand(0));
                            }
                            b83 = (@:privateAccess out114.b);
                            pos83 = (@:privateAccess out114.pos);
                            @:privateAccess out114.pos = pos83 + 1;
                            b83[pos83] = 1;
                            v1Speed = cast(v1.speed, Float);
                            out115 = __ctx.out;
                            if ((@:privateAccess out115.size) < (@:privateAccess out115.pos) + 4) {
                                (@:privateAccess out115.__expand(0));
                            }
                            if ((@:privateAccess out115.pos) & 3 == 0) {
                                (@:privateAccess out115.b).setF32((@:privateAccess out115.pos), v1Speed);
                            } else {
                                bytesAlignBuffer20 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer20.setF32(0, v1Speed);
                                ((@:privateAccess out115.b)).blit((@:privateAccess out115.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out115.pos += 4;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (v1.stayDuration == null) {
                            out116 = __ctx.out;
                            if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                (@:privateAccess out116.__expand(0));
                            }
                            b84 = (@:privateAccess out116.b);
                            pos84 = (@:privateAccess out116.pos);
                            @:privateAccess out116.pos = pos84 + 1;
                            b84[pos84] = 0;
                        } else {
                            out117 = __ctx.out;
                            if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                                (@:privateAccess out117.__expand(0));
                            }
                            b85 = (@:privateAccess out117.b);
                            pos85 = (@:privateAccess out117.pos);
                            @:privateAccess out117.pos = pos85 + 1;
                            b85[pos85] = 1;
                            v1StayDuration = cast(v1.stayDuration, Float);
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.size) < (@:privateAccess out118.pos) + 4) {
                                (@:privateAccess out118.__expand(0));
                            }
                            if ((@:privateAccess out118.pos) & 3 == 0) {
                                (@:privateAccess out118.b).setF32((@:privateAccess out118.pos), v1StayDuration);
                            } else {
                                bytesAlignBuffer21 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer21.setF32(0, v1StayDuration);
                                ((@:privateAccess out118.b)).blit((@:privateAccess out118.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out118.pos += 4;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (v1.stunTime == null) {
                            out119 = __ctx.out;
                            if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                (@:privateAccess out119.__expand(0));
                            }
                            b86 = (@:privateAccess out119.b);
                            pos86 = (@:privateAccess out119.pos);
                            @:privateAccess out119.pos = pos86 + 1;
                            b86[pos86] = 0;
                        } else {
                            out120 = __ctx.out;
                            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                                (@:privateAccess out120.__expand(0));
                            }
                            b87 = (@:privateAccess out120.b);
                            pos87 = (@:privateAccess out120.pos);
                            @:privateAccess out120.pos = pos87 + 1;
                            b87[pos87] = 1;
                            v1StunTime = cast(v1.stunTime, Float);
                            out121 = __ctx.out;
                            if ((@:privateAccess out121.size) < (@:privateAccess out121.pos) + 4) {
                                (@:privateAccess out121.__expand(0));
                            }
                            if ((@:privateAccess out121.pos) & 3 == 0) {
                                (@:privateAccess out121.b).setF32((@:privateAccess out121.pos), v1StunTime);
                            } else {
                                bytesAlignBuffer22 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer22.setF32(0, v1StunTime);
                                ((@:privateAccess out121.b)).blit((@:privateAccess out121.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out121.pos += 4;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (v1.tick == null) {
                            out122 = __ctx.out;
                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                (@:privateAccess out122.__expand(0));
                            }
                            b88 = (@:privateAccess out122.b);
                            pos88 = (@:privateAccess out122.pos);
                            @:privateAccess out122.pos = pos88 + 1;
                            b88[pos88] = 0;
                        } else {
                            out123 = __ctx.out;
                            if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                                (@:privateAccess out123.__expand(0));
                            }
                            b89 = (@:privateAccess out123.b);
                            pos89 = (@:privateAccess out123.pos);
                            @:privateAccess out123.pos = pos89 + 1;
                            b89[pos89] = 1;
                            v1Tick = cast(v1.tick, Float);
                            out124 = __ctx.out;
                            if ((@:privateAccess out124.size) < (@:privateAccess out124.pos) + 4) {
                                (@:privateAccess out124.__expand(0));
                            }
                            if ((@:privateAccess out124.pos) & 3 == 0) {
                                (@:privateAccess out124.b).setF32((@:privateAccess out124.pos), v1Tick);
                            } else {
                                bytesAlignBuffer23 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer23.setF32(0, v1Tick);
                                ((@:privateAccess out124.b)).blit((@:privateAccess out124.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out124.pos += 4;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (v1.triggerDelay == null) {
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            b90 = (@:privateAccess out125.b);
                            pos90 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos90 + 1;
                            b90[pos90] = 0;
                        } else {
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                (@:privateAccess out126.__expand(0));
                            }
                            b91 = (@:privateAccess out126.b);
                            pos91 = (@:privateAccess out126.pos);
                            @:privateAccess out126.pos = pos91 + 1;
                            b91[pos91] = 1;
                            v1TriggerDelay = cast(v1.triggerDelay, Float);
                            out127 = __ctx.out;
                            if ((@:privateAccess out127.size) < (@:privateAccess out127.pos) + 4) {
                                (@:privateAccess out127.__expand(0));
                            }
                            if ((@:privateAccess out127.pos) & 3 == 0) {
                                (@:privateAccess out127.b).setF32((@:privateAccess out127.pos), v1TriggerDelay);
                            } else {
                                bytesAlignBuffer24 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer24.setF32(0, v1TriggerDelay);
                                ((@:privateAccess out127.b)).blit((@:privateAccess out127.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out127.pos += 4;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (v1.triggerDelay2 == null) {
                            out128 = __ctx.out;
                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                (@:privateAccess out128.__expand(0));
                            }
                            b92 = (@:privateAccess out128.b);
                            pos92 = (@:privateAccess out128.pos);
                            @:privateAccess out128.pos = pos92 + 1;
                            b92[pos92] = 0;
                        } else {
                            out129 = __ctx.out;
                            if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                                (@:privateAccess out129.__expand(0));
                            }
                            b93 = (@:privateAccess out129.b);
                            pos93 = (@:privateAccess out129.pos);
                            @:privateAccess out129.pos = pos93 + 1;
                            b93[pos93] = 1;
                            v1TriggerDelay2 = cast(v1.triggerDelay2, Float);
                            out130 = __ctx.out;
                            if ((@:privateAccess out130.size) < (@:privateAccess out130.pos) + 4) {
                                (@:privateAccess out130.__expand(0));
                            }
                            if ((@:privateAccess out130.pos) & 3 == 0) {
                                (@:privateAccess out130.b).setF32((@:privateAccess out130.pos), v1TriggerDelay2);
                            } else {
                                bytesAlignBuffer25 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer25.setF32(0, v1TriggerDelay2);
                                ((@:privateAccess out130.b)).blit((@:privateAccess out130.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out130.pos += 4;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (v1.triggerDistance == null) {
                            out131 = __ctx.out;
                            if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                                (@:privateAccess out131.__expand(0));
                            }
                            b94 = (@:privateAccess out131.b);
                            pos94 = (@:privateAccess out131.pos);
                            @:privateAccess out131.pos = pos94 + 1;
                            b94[pos94] = 0;
                        } else {
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                (@:privateAccess out132.__expand(0));
                            }
                            b95 = (@:privateAccess out132.b);
                            pos95 = (@:privateAccess out132.pos);
                            @:privateAccess out132.pos = pos95 + 1;
                            b95[pos95] = 1;
                            v1TriggerDistance = cast(v1.triggerDistance, Float);
                            out133 = __ctx.out;
                            if ((@:privateAccess out133.size) < (@:privateAccess out133.pos) + 4) {
                                (@:privateAccess out133.__expand(0));
                            }
                            if ((@:privateAccess out133.pos) & 3 == 0) {
                                (@:privateAccess out133.b).setF32((@:privateAccess out133.pos), v1TriggerDistance);
                            } else {
                                bytesAlignBuffer26 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer26.setF32(0, v1TriggerDistance);
                                ((@:privateAccess out133.b)).blit((@:privateAccess out133.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out133.pos += 4;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (v1.width == null) {
                            out134 = __ctx.out;
                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                (@:privateAccess out134.__expand(0));
                            }
                            b96 = (@:privateAccess out134.b);
                            pos96 = (@:privateAccess out134.pos);
                            @:privateAccess out134.pos = pos96 + 1;
                            b96[pos96] = 0;
                        } else {
                            out135 = __ctx.out;
                            if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                                (@:privateAccess out135.__expand(0));
                            }
                            b97 = (@:privateAccess out135.b);
                            pos97 = (@:privateAccess out135.pos);
                            @:privateAccess out135.pos = pos97 + 1;
                            b97[pos97] = 1;
                            v1Width = cast(v1.width, Float);
                            out136 = __ctx.out;
                            if ((@:privateAccess out136.size) < (@:privateAccess out136.pos) + 4) {
                                (@:privateAccess out136.__expand(0));
                            }
                            if ((@:privateAccess out136.pos) & 3 == 0) {
                                (@:privateAccess out136.b).setF32((@:privateAccess out136.pos), v1Width);
                            } else {
                                bytesAlignBuffer27 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer27.setF32(0, v1Width);
                                ((@:privateAccess out136.b)).blit((@:privateAccess out136.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out136.pos += 4;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (v1.x == null) {
                            out137 = __ctx.out;
                            if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                (@:privateAccess out137.__expand(0));
                            }
                            b98 = (@:privateAccess out137.b);
                            pos98 = (@:privateAccess out137.pos);
                            @:privateAccess out137.pos = pos98 + 1;
                            b98[pos98] = 0;
                        } else {
                            out138 = __ctx.out;
                            if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                                (@:privateAccess out138.__expand(0));
                            }
                            b99 = (@:privateAccess out138.b);
                            pos99 = (@:privateAccess out138.pos);
                            @:privateAccess out138.pos = pos99 + 1;
                            b99[pos99] = 1;
                            v1X = cast(v1.x, Float);
                            out139 = __ctx.out;
                            if ((@:privateAccess out139.size) < (@:privateAccess out139.pos) + 4) {
                                (@:privateAccess out139.__expand(0));
                            }
                            if ((@:privateAccess out139.pos) & 3 == 0) {
                                (@:privateAccess out139.b).setF32((@:privateAccess out139.pos), v1X);
                            } else {
                                bytesAlignBuffer28 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer28.setF32(0, v1X);
                                ((@:privateAccess out139.b)).blit((@:privateAccess out139.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out139.pos += 4;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (v1.y == null) {
                            out140 = __ctx.out;
                            if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                (@:privateAccess out140.__expand(0));
                            }
                            b100 = (@:privateAccess out140.b);
                            pos100 = (@:privateAccess out140.pos);
                            @:privateAccess out140.pos = pos100 + 1;
                            b100[pos100] = 0;
                        } else {
                            out141 = __ctx.out;
                            if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                                (@:privateAccess out141.__expand(0));
                            }
                            b101 = (@:privateAccess out141.b);
                            pos101 = (@:privateAccess out141.pos);
                            @:privateAccess out141.pos = pos101 + 1;
                            b101[pos101] = 1;
                            v1Y = cast(v1.y, Float);
                            out142 = __ctx.out;
                            if ((@:privateAccess out142.size) < (@:privateAccess out142.pos) + 4) {
                                (@:privateAccess out142.__expand(0));
                            }
                            if ((@:privateAccess out142.pos) & 3 == 0) {
                                (@:privateAccess out142.b).setF32((@:privateAccess out142.pos), v1Y);
                            } else {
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
                bytesAlignBuffer30 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer30.setF32(0, vRadius);
                ((@:privateAccess out143.b)).blit((@:privateAccess out143.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out143.pos += 4;
            if (fbits & 256 != 0) {
                vSfxCharge = v.sfxCharge;
                if (vSfxCharge == null) {
                    out144 = __ctx.out;
                    if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                        (@:privateAccess out144.__expand(0));
                    }
                    b102 = (@:privateAccess out144.b);
                    pos102 = (@:privateAccess out144.pos);
                    @:privateAccess out144.pos = pos102 + 1;
                    b102[pos102] = 0;
                } else {
                    ofString7 = haxe.io.Bytes.ofString(vSfxCharge, null);
                    var2250 = ofString7.length + 1;
                    if (var2250 >= 0 && var2250 < 128) {
                        out145 = __ctx.out;
                        if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                            (@:privateAccess out145.__expand(0));
                        }
                        b103 = (@:privateAccess out145.b);
                        pos103 = (@:privateAccess out145.pos);
                        @:privateAccess out145.pos = pos103 + 1;
                        b103[pos103] = var2250;
                    } else {
                        out146 = __ctx.out;
                        if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                            (@:privateAccess out146.__expand(0));
                        }
                        b104 = (@:privateAccess out146.b);
                        pos104 = (@:privateAccess out146.pos);
                        @:privateAccess out146.pos = pos104 + 1;
                        b104[pos104] = 128;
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
                vSfxHit = v.sfxHit;
                if (vSfxHit == null) {
                    out148 = __ctx.out;
                    if ((@:privateAccess out148.pos) == (@:privateAccess out148.size)) {
                        (@:privateAccess out148.__expand(0));
                    }
                    b105 = (@:privateAccess out148.b);
                    pos105 = (@:privateAccess out148.pos);
                    @:privateAccess out148.pos = pos105 + 1;
                    b105[pos105] = 0;
                } else {
                    ofString8 = haxe.io.Bytes.ofString(vSfxHit, null);
                    var2302 = ofString8.length + 1;
                    if (var2302 >= 0 && var2302 < 128) {
                        out149 = __ctx.out;
                        if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                            (@:privateAccess out149.__expand(0));
                        }
                        b106 = (@:privateAccess out149.b);
                        pos106 = (@:privateAccess out149.pos);
                        @:privateAccess out149.pos = pos106 + 1;
                        b106[pos106] = var2302;
                    } else {
                        out150 = __ctx.out;
                        if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                            (@:privateAccess out150.__expand(0));
                        }
                        b107 = (@:privateAccess out150.b);
                        pos107 = (@:privateAccess out150.pos);
                        @:privateAccess out150.pos = pos107 + 1;
                        b107[pos107] = 128;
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
                vSfxRelease = v.sfxRelease;
                if (vSfxRelease == null) {
                    out152 = __ctx.out;
                    if ((@:privateAccess out152.pos) == (@:privateAccess out152.size)) {
                        (@:privateAccess out152.__expand(0));
                    }
                    b108 = (@:privateAccess out152.b);
                    pos108 = (@:privateAccess out152.pos);
                    @:privateAccess out152.pos = pos108 + 1;
                    b108[pos108] = 0;
                } else {
                    ofString9 = haxe.io.Bytes.ofString(vSfxRelease, null);
                    var2354 = ofString9.length + 1;
                    if (var2354 >= 0 && var2354 < 128) {
                        out153 = __ctx.out;
                        if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                            (@:privateAccess out153.__expand(0));
                        }
                        b109 = (@:privateAccess out153.b);
                        pos109 = (@:privateAccess out153.pos);
                        @:privateAccess out153.pos = pos109 + 1;
                        b109[pos109] = var2354;
                    } else {
                        out154 = __ctx.out;
                        if ((@:privateAccess out154.pos) == (@:privateAccess out154.size)) {
                            (@:privateAccess out154.__expand(0));
                        }
                        b110 = (@:privateAccess out154.b);
                        pos110 = (@:privateAccess out154.pos);
                        @:privateAccess out154.pos = pos110 + 1;
                        b110[pos110] = 128;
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
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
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
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("scr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Screamer"));
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.ScreamerSword.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var114: Int;
        var var116: Int;
        var var27: String;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var134: Int;
        var float: Float;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var160: Int;
        var var162: Int;
        var var172: String;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var184: Int;
        var float2: Float;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var200: Int;
        var var202: Int;
        var var212: String;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var235: Int;
        var var237: Int;
        var var245: String;
        var input15: haxe.io.Bytes;
        var inPos15: Int;
        var var277: Int;
        var var279: Int;
        var fbits1: Int;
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
        var mob: String;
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
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var293: Int;
        var float3: Float;
        var input17: haxe.io.Bytes;
        var inPos17: Int;
        var var308: Int;
        var float4: Float;
        var input18: haxe.io.Bytes;
        var inPos18: Int;
        var var325: Int;
        var get2: Int;
        var input19: haxe.io.Bytes;
        var inPos19: Int;
        var input20: haxe.io.Bytes;
        var inPos20: Int;
        var var341: Int;
        var get3: Int;
        var input21: haxe.io.Bytes;
        var inPos21: Int;
        var input22: haxe.io.Bytes;
        var inPos22: Int;
        var var359: Int;
        var float5: Float;
        var input23: haxe.io.Bytes;
        var inPos23: Int;
        var var376: Int;
        var get4: Int;
        var input24: haxe.io.Bytes;
        var inPos24: Int;
        var var382: Int;
        var var384: Int;
        var input25: haxe.io.Bytes;
        var inPos25: Int;
        var var397: Int;
        var float6: Float;
        var input26: haxe.io.Bytes;
        var inPos26: Int;
        var var414: Int;
        var float7: Float;
        var input27: haxe.io.Bytes;
        var inPos27: Int;
        var var431: Int;
        var get5: Int;
        var input28: haxe.io.Bytes;
        var inPos28: Int;
        var var438: Int;
        var var440: Int;
        var input29: haxe.io.Bytes;
        var inPos29: Int;
        var var454: Int;
        var float8: Float;
        var input30: haxe.io.Bytes;
        var inPos30: Int;
        var var471: Int;
        var float9: Float;
        var input31: haxe.io.Bytes;
        var inPos31: Int;
        var var488: Int;
        var float10: Float;
        var input32: haxe.io.Bytes;
        var inPos32: Int;
        var var505: Int;
        var float11: Float;
        var input33: haxe.io.Bytes;
        var inPos33: Int;
        var var522: Int;
        var float12: Float;
        var input34: haxe.io.Bytes;
        var inPos34: Int;
        var var539: Int;
        var float13: Float;
        var input35: haxe.io.Bytes;
        var inPos35: Int;
        var var556: Int;
        var float14: Float;
        var input36: haxe.io.Bytes;
        var inPos36: Int;
        var var573: Int;
        var get6: Int;
        var input37: haxe.io.Bytes;
        var inPos37: Int;
        var var580: Int;
        var var582: Int;
        var input38: haxe.io.Bytes;
        var inPos38: Int;
        var var596: Int;
        var var598: Int;
        var var29: String;
        var input39: haxe.io.Bytes;
        var inPos39: Int;
        var var618: Int;
        var float15: Float;
        var input40: haxe.io.Bytes;
        var inPos40: Int;
        var var638: Int;
        var get7: Int;
        var input41: haxe.io.Bytes;
        var inPos41: Int;
        var var645: Int;
        var var647: Int;
        var input42: haxe.io.Bytes;
        var inPos42: Int;
        var var661: Int;
        var float16: Float;
        var input43: haxe.io.Bytes;
        var inPos43: Int;
        var var678: Int;
        var float17: Float;
        var input44: haxe.io.Bytes;
        var inPos44: Int;
        var var695: Int;
        var float18: Float;
        var input45: haxe.io.Bytes;
        var inPos45: Int;
        var var712: Int;
        var float19: Float;
        var input46: haxe.io.Bytes;
        var inPos46: Int;
        var var729: Int;
        var float20: Float;
        var input47: haxe.io.Bytes;
        var inPos47: Int;
        var var746: Int;
        var float21: Float;
        var input48: haxe.io.Bytes;
        var inPos48: Int;
        var var763: Int;
        var float22: Float;
        var input49: haxe.io.Bytes;
        var inPos49: Int;
        var var780: Int;
        var float23: Float;
        var input50: haxe.io.Bytes;
        var inPos50: Int;
        var var797: Int;
        var float24: Float;
        var input51: haxe.io.Bytes;
        var inPos51: Int;
        var var814: Int;
        var float25: Float;
        var input52: haxe.io.Bytes;
        var inPos52: Int;
        var var837: Int;
        var var839: Int;
        var var849: String;
        var input53: haxe.io.Bytes;
        var inPos53: Int;
        var var861: Int;
        var var863: Int;
        var var873: String;
        var input54: haxe.io.Bytes;
        var inPos54: Int;
        var var885: Int;
        var var887: Int;
        var var897: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var80: Int = input2.get(inPos2);
        if (var80 == 128) {
            var80 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var80;
        if (var80 == 0) {
            v0 = null;
        } else {
            fbits--;
            var sfxRelease: String = null;
            var sfxHit: String = null;
            var sfxCharge: String = null;
            var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = null;
            var power: Dynamic = null;
            var id: String = null;
            var fxId: String = null;
            var execAnimSpd: Null<Float> = null;
            var execAnim: String = null;
            var chargeAnimSpd: Null<Float> = null;
            var chargeAnim: String = null;
            var input3: haxe.io.Bytes = __ctx.input;
            var inPos3: Int = __ctx.inPos;
            __ctx.inPos = inPos3 + 1;
            var allowInAir: Bool = input3.get(inPos3) != 0;
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            __ctx.inPos = inPos4 + 1;
            var allowSameSkillNearby: Bool = input4.get(inPos4) != 0;
            var breachResistance: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var charge: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                input5 = __ctx.input;
                inPos5 = __ctx.inPos;
                var114 = inPos5;
                __ctx.inPos = inPos5 + 1;
                var116 = input5.get(inPos5);
                if (var116 == 128) {
                    var116 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var116 == 0) {
                    var27 = null;
                } else {
                    var27 = __ctx.input.getString(__ctx.inPos, var116 - 1, null);
                    __ctx.inPos += var116 - 1;
                }
                chargeAnim = var27;
            }
            if (fbits & 2 != 0) {
                input6 = __ctx.input;
                inPos6 = __ctx.inPos;
                var134 = inPos6;
                __ctx.inPos = inPos6 + 1;
                if (input6.get(inPos6) == 0) {
                    chargeAnimSpd = null;
                } else {
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    chargeAnimSpd = float;
                }
            }
            var coolDown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input7: haxe.io.Bytes = __ctx.input;
            var inPos7: Int = __ctx.inPos;
            __ctx.inPos = inPos7 + 1;
            var disableAnnounceFx: Bool = input7.get(inPos7) != 0;
            if (fbits & 4 != 0) {
                input8 = __ctx.input;
                inPos8 = __ctx.inPos;
                var160 = inPos8;
                __ctx.inPos = inPos8 + 1;
                var162 = input8.get(inPos8);
                if (var162 == 128) {
                    var162 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var162 == 0) {
                    var172 = null;
                } else {
                    var172 = __ctx.input.getString(__ctx.inPos, var162 - 1, null);
                    __ctx.inPos += var162 - 1;
                }
                execAnim = var172;
            }
            if (fbits & 8 != 0) {
                input9 = __ctx.input;
                inPos9 = __ctx.inPos;
                var184 = inPos9;
                __ctx.inPos = inPos9 + 1;
                if (input9.get(inPos9) == 0) {
                    execAnimSpd = null;
                } else {
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    execAnimSpd = float2;
                }
            }
            if (fbits & 16 != 0) {
                input10 = __ctx.input;
                inPos10 = __ctx.inPos;
                var200 = inPos10;
                __ctx.inPos = inPos10 + 1;
                var202 = input10.get(inPos10);
                if (var202 == 128) {
                    var202 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var202 == 0) {
                    var212 = null;
                } else {
                    var212 = __ctx.input.getString(__ctx.inPos, var202 - 1, null);
                    __ctx.inPos += var202 - 1;
                }
                fxId = var212;
            }
            var input11: haxe.io.Bytes = __ctx.input;
            var inPos11: Int = __ctx.inPos;
            var var221: Int = inPos11;
            __ctx.inPos = inPos11 + 1;
            var hitFrame: Int = input11.get(inPos11);
            if (hitFrame == 128) {
                hitFrame = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 32 != 0) {
                input12 = __ctx.input;
                inPos12 = __ctx.inPos;
                var235 = inPos12;
                __ctx.inPos = inPos12 + 1;
                var237 = input12.get(inPos12);
                if (var237 == 128) {
                    var237 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var237 == 0) {
                    var245 = null;
                } else {
                    var245 = __ctx.input.getString(__ctx.inPos, var237 - 1, null);
                    __ctx.inPos += var237 - 1;
                }
                id = var245;
            }
            var input13: haxe.io.Bytes = __ctx.input;
            var inPos13: Int = __ctx.inPos;
            __ctx.inPos = inPos13 + 1;
            var ignoreGlobalCD: Bool = input13.get(inPos13) != 0;
            var lockAiAfter: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input14: haxe.io.Bytes = __ctx.input;
            var inPos14: Int = __ctx.inPos;
            __ctx.inPos = inPos14 + 1;
            var manual: Bool = input14.get(inPos14) != 0;
            if (fbits & 64 != 0) {
                power = __ctx.getDynamic();
            }
            if (fbits & 128 != 0) {
                input15 = __ctx.input;
                inPos15 = __ctx.inPos;
                var277 = inPos15;
                __ctx.inPos = inPos15 + 1;
                var279 = input15.get(inPos15);
                if (var279 == 128) {
                    var279 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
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
                        input16 = __ctx.input;
                        inPos16 = __ctx.inPos;
                        var293 = inPos16;
                        __ctx.inPos = inPos16 + 1;
                        if (input16.get(inPos16) == 0) {
                            ang = null;
                        } else {
                            float3 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            ang = float3;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        input17 = __ctx.input;
                        inPos17 = __ctx.inPos;
                        var308 = inPos17;
                        __ctx.inPos = inPos17 + 1;
                        if (input17.get(inPos17) == 0) {
                            bump = null;
                        } else {
                            float4 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            bump = float4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        input18 = __ctx.input;
                        inPos18 = __ctx.inPos;
                        var325 = inPos18;
                        __ctx.inPos = inPos18 + 1;
                        get2 = input18.get(inPos18);
                        if (get2 == 0) {
                            canCancelOtherSkills = null;
                        } else {
                            input19 = __ctx.input;
                            inPos19 = __ctx.inPos;
                            __ctx.inPos = inPos19 + 1;
                            canCancelOtherSkills = input19.get(inPos19) != 0;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        input20 = __ctx.input;
                        inPos20 = __ctx.inPos;
                        var341 = inPos20;
                        __ctx.inPos = inPos20 + 1;
                        get3 = input20.get(inPos20);
                        if (get3 == 0) {
                            canTriggerThroughWall = null;
                        } else {
                            input21 = __ctx.input;
                            inPos21 = __ctx.inPos;
                            __ctx.inPos = inPos21 + 1;
                            canTriggerThroughWall = input21.get(inPos21) != 0;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        input22 = __ctx.input;
                        inPos22 = __ctx.inPos;
                        var359 = inPos22;
                        __ctx.inPos = inPos22 + 1;
                        if (input22.get(inPos22) == 0) {
                            chance = null;
                        } else {
                            float5 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            chance = float5;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        input23 = __ctx.input;
                        inPos23 = __ctx.inPos;
                        var376 = inPos23;
                        __ctx.inPos = inPos23 + 1;
                        get4 = input23.get(inPos23);
                        if (get4 == 0) {
                            count = null;
                        } else {
                            input24 = __ctx.input;
                            inPos24 = __ctx.inPos;
                            var382 = inPos24;
                            __ctx.inPos = inPos24 + 1;
                            var384 = input24.get(inPos24);
                            if (var384 == 128) {
                                var384 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            count = var384;
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        input25 = __ctx.input;
                        inPos25 = __ctx.inPos;
                        var397 = inPos25;
                        __ctx.inPos = inPos25 + 1;
                        if (input25.get(inPos25) == 0) {
                            delay = null;
                        } else {
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            delay = float6;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        input26 = __ctx.input;
                        inPos26 = __ctx.inPos;
                        var414 = inPos26;
                        __ctx.inPos = inPos26 + 1;
                        if (input26.get(inPos26) == 0) {
                            distance = null;
                        } else {
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            distance = float7;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        input27 = __ctx.input;
                        inPos27 = __ctx.inPos;
                        var431 = inPos27;
                        __ctx.inPos = inPos27 + 1;
                        get5 = input27.get(inPos27);
                        if (get5 == 0) {
                            dps = null;
                        } else {
                            input28 = __ctx.input;
                            inPos28 = __ctx.inPos;
                            var438 = inPos28;
                            __ctx.inPos = inPos28 + 1;
                            var440 = input28.get(inPos28);
                            if (var440 == 128) {
                                var440 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            dps = var440;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        input29 = __ctx.input;
                        inPos29 = __ctx.inPos;
                        var454 = inPos29;
                        __ctx.inPos = inPos29 + 1;
                        if (input29.get(inPos29) == 0) {
                            duration = null;
                        } else {
                            float8 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration = float8;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        input30 = __ctx.input;
                        inPos30 = __ctx.inPos;
                        var471 = inPos30;
                        __ctx.inPos = inPos30 + 1;
                        if (input30.get(inPos30) == 0) {
                            duration2 = null;
                        } else {
                            float9 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration2 = float9;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        input31 = __ctx.input;
                        inPos31 = __ctx.inPos;
                        var488 = inPos31;
                        __ctx.inPos = inPos31 + 1;
                        if (input31.get(inPos31) == 0) {
                            effectCD = null;
                        } else {
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            effectCD = float10;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        input32 = __ctx.input;
                        inPos32 = __ctx.inPos;
                        var505 = inPos32;
                        __ctx.inPos = inPos32 + 1;
                        if (input32.get(inPos32) == 0) {
                            frict = null;
                        } else {
                            float11 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            frict = float11;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        input33 = __ctx.input;
                        inPos33 = __ctx.inPos;
                        var522 = inPos33;
                        __ctx.inPos = inPos33 + 1;
                        if (input33.get(inPos33) == 0) {
                            height = null;
                        } else {
                            float12 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            height = float12;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        input34 = __ctx.input;
                        inPos34 = __ctx.inPos;
                        var539 = inPos34;
                        __ctx.inPos = inPos34 + 1;
                        if (input34.get(inPos34) == 0) {
                            life = null;
                        } else {
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            life = float13;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        input35 = __ctx.input;
                        inPos35 = __ctx.inPos;
                        var556 = inPos35;
                        __ctx.inPos = inPos35 + 1;
                        if (input35.get(inPos35) == 0) {
                            lock = null;
                        } else {
                            float14 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            lock = float14;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        input36 = __ctx.input;
                        inPos36 = __ctx.inPos;
                        var573 = inPos36;
                        __ctx.inPos = inPos36 + 1;
                        get6 = input36.get(inPos36);
                        if (get6 == 0) {
                            max = null;
                        } else {
                            input37 = __ctx.input;
                            inPos37 = __ctx.inPos;
                            var580 = inPos37;
                            __ctx.inPos = inPos37 + 1;
                            var582 = input37.get(inPos37);
                            if (var582 == 128) {
                                var582 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            max = var582;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        input38 = __ctx.input;
                        inPos38 = __ctx.inPos;
                        var596 = inPos38;
                        __ctx.inPos = inPos38 + 1;
                        var598 = input38.get(inPos38);
                        if (var598 == 128) {
                            var598 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var598 == 0) {
                            var29 = null;
                        } else {
                            var29 = __ctx.input.getString(__ctx.inPos, var598 - 1, null);
                            __ctx.inPos += var598 - 1;
                        }
                        mob = var29;
                    }
                    if (fbits1 & 262144 != 0) {
                        input39 = __ctx.input;
                        inPos39 = __ctx.inPos;
                        var618 = inPos39;
                        __ctx.inPos = inPos39 + 1;
                        if (input39.get(inPos39) == 0) {
                            move = null;
                        } else {
                            float15 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            move = float15;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        power2 = __ctx.getDynamic();
                    }
                    if (fbits1 & 1048576 != 0) {
                        input40 = __ctx.input;
                        inPos40 = __ctx.inPos;
                        var638 = inPos40;
                        __ctx.inPos = inPos40 + 1;
                        get7 = input40.get(inPos40);
                        if (get7 == 0) {
                            range = null;
                        } else {
                            input41 = __ctx.input;
                            inPos41 = __ctx.inPos;
                            var645 = inPos41;
                            __ctx.inPos = inPos41 + 1;
                            var647 = input41.get(inPos41);
                            if (var647 == 128) {
                                var647 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            range = var647;
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        input42 = __ctx.input;
                        inPos42 = __ctx.inPos;
                        var661 = inPos42;
                        __ctx.inPos = inPos42 + 1;
                        if (input42.get(inPos42) == 0) {
                            speed = null;
                        } else {
                            float16 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            speed = float16;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        input43 = __ctx.input;
                        inPos43 = __ctx.inPos;
                        var678 = inPos43;
                        __ctx.inPos = inPos43 + 1;
                        if (input43.get(inPos43) == 0) {
                            stayDuration = null;
                        } else {
                            float17 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stayDuration = float17;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        input44 = __ctx.input;
                        inPos44 = __ctx.inPos;
                        var695 = inPos44;
                        __ctx.inPos = inPos44 + 1;
                        if (input44.get(inPos44) == 0) {
                            stunTime = null;
                        } else {
                            float18 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stunTime = float18;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        input45 = __ctx.input;
                        inPos45 = __ctx.inPos;
                        var712 = inPos45;
                        __ctx.inPos = inPos45 + 1;
                        if (input45.get(inPos45) == 0) {
                            tick = null;
                        } else {
                            float19 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            tick = float19;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        input46 = __ctx.input;
                        inPos46 = __ctx.inPos;
                        var729 = inPos46;
                        __ctx.inPos = inPos46 + 1;
                        if (input46.get(inPos46) == 0) {
                            triggerDelay = null;
                        } else {
                            float20 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay = float20;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        input47 = __ctx.input;
                        inPos47 = __ctx.inPos;
                        var746 = inPos47;
                        __ctx.inPos = inPos47 + 1;
                        if (input47.get(inPos47) == 0) {
                            triggerDelay2 = null;
                        } else {
                            float21 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay2 = float21;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        input48 = __ctx.input;
                        inPos48 = __ctx.inPos;
                        var763 = inPos48;
                        __ctx.inPos = inPos48 + 1;
                        if (input48.get(inPos48) == 0) {
                            triggerDistance = null;
                        } else {
                            float22 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDistance = float22;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        input49 = __ctx.input;
                        inPos49 = __ctx.inPos;
                        var780 = inPos49;
                        __ctx.inPos = inPos49 + 1;
                        if (input49.get(inPos49) == 0) {
                            width = null;
                        } else {
                            float23 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            width = float23;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        input50 = __ctx.input;
                        inPos50 = __ctx.inPos;
                        var797 = inPos50;
                        __ctx.inPos = inPos50 + 1;
                        if (input50.get(inPos50) == 0) {
                            x = null;
                        } else {
                            float24 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            x = float24;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        input51 = __ctx.input;
                        inPos51 = __ctx.inPos;
                        var814 = inPos51;
                        __ctx.inPos = inPos51 + 1;
                        if (input51.get(inPos51) == 0) {
                            y = null;
                        } else {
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
                input52 = __ctx.input;
                inPos52 = __ctx.inPos;
                var837 = inPos52;
                __ctx.inPos = inPos52 + 1;
                var839 = input52.get(inPos52);
                if (var839 == 128) {
                    var839 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var839 == 0) {
                    var849 = null;
                } else {
                    var849 = __ctx.input.getString(__ctx.inPos, var839 - 1, null);
                    __ctx.inPos += var839 - 1;
                }
                sfxCharge = var849;
            }
            if (fbits & 512 != 0) {
                input53 = __ctx.input;
                inPos53 = __ctx.inPos;
                var861 = inPos53;
                __ctx.inPos = inPos53 + 1;
                var863 = input53.get(inPos53);
                if (var863 == 128) {
                    var863 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var863 == 0) {
                    var873 = null;
                } else {
                    var873 = __ctx.input.getString(__ctx.inPos, var863 - 1, null);
                    __ctx.inPos += var863 - 1;
                }
                sfxHit = var873;
            }
            if (fbits & 1024 != 0) {
                input54 = __ctx.input;
                inPos54 = __ctx.inPos;
                var885 = inPos54;
                __ctx.inPos = inPos54 + 1;
                var887 = input54.get(inPos54);
                if (var887 == 128) {
                    var887 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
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
        var input55: haxe.io.Bytes = __ctx.input;
        var inPos55: Int = __ctx.inPos;
        __ctx.inPos = inPos55 + 1;
        this.isActivated = input55.get(inPos55) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ScreamerSword.__eclids;
    }
}
