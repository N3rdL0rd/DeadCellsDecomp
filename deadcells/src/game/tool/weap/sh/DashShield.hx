// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
class DashShield extends tool.weap.BaseShield {
    public var dashingF: Float;
    public var frontArea: tool.Area;
    public var dashMul: Float;
    public var hasDashCharged: Bool;
    public var fxColor: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.fxColor = 5202096;
        this.hasDashCharged = false;
        this.dashMul = 1.0;
        super(o, i);
        this.holdAnimId = "blockDashShield";
        this.parryAnimId = "blockEndDashShield";
        this.dashingF = 0.0;
        this.frontArea = new tool.Area(26.400000000000002, null);
        this.frontArea.setRelativePos(this.owner, this.frontArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
    }

    public override function onShieldStartParry(): Void {
        super.onShieldStartParry();
        this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
        var owner2: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        owner2.bump(ownerDir * propsBump * this.dashMul, 0.0, null);
        this.owner.ignoreGround = null;
        this.owner.unlockControls();
        this.owner.lockControlsS(0.3);
        var var36: Float;
        if (this.owner.moveBlocked()) {
            var36 = 0.0;
        } else {
            var36 = 60.0 * cast(super.get_curSkillInf().props.duration, Float);
        }
        this.dashingF = var36;
        this.owner._level.fx.dash(this.owner, this.owner.dir, this.fxColor);
        this.dashMul = 1.0;
        this.hasDashCharged = false;
        this.fxColor = 5202096;
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry && sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            this.push(sourceAtk.source);
        }
    }

    public function push(e: Entity): Void {
        e.setAffectS(17, 3.0);
        e.cancelVelocities();
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump * 0.7, 0.0, null);
    }

    public function cancelDash(): Void {
        this.dashingF = 0.0;
        this.owner.removeAllAffects(96);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (pr.Game.ME != null && pr.Game.ME.hasCinematic()) {
            this.cancelDash();
        }
        if (this.owner.cd.fastCheck.exists(1373634560)) {
            this.cancelDash();
        }
        if (this.dashingF > 0.0) {
            if (!this.owner.isChargingSkill()) {
                this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
            }
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                if (!e.destroyed && e.parent != null && this.owner.isOpponent(e)) {
                    var frontArea2: tool.Area;
                    frontArea2 = this.frontArea;
                    var var130: Bool;
                    if (e.life > 0 && !e.destroyed) {
                        if (e.useRectHitbox) {
                            if (frontArea2.isCircle) {
                                var var134: Float;
                                if (frontArea2.relativeTo == null) {
                                    var134 = frontArea2.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = frontArea2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo4.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo4.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo4.xr;
                                    var var140: Float;
                                    var140 = (cx3 + relativeTo4.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = frontArea2.relativeTo;
                                    var134 = var140 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx: Int;
                                eCx = e.cx;
                                var eCx2: Float;
                                eCx2 = e.cx;
                                var eXr: Float;
                                eXr = e.xr;
                                var var149: Float;
                                var149 = (eCx2 + e.xr) * 24.0;
                                var eRadius: Float;
                                eRadius = e.radius;
                                var var151: Float;
                                var151 = var149 - e.radius;
                                var widPx2: Float;
                                widPx2 = frontArea2.widPx;
                                var var32: Bool;
                                if (var134 >= var151 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var162: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var162 = frontArea2.x;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = frontArea2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo5.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo5.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo5.xr;
                                        var var169: Float;
                                        var169 = (cx5 + relativeTo5.xr) * 24.0;
                                        var relativeTo6: Entity;
                                        relativeTo6 = frontArea2.relativeTo;
                                        var162 = var169 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx3: Int;
                                    eCx3 = e.cx;
                                    var eCx4: Float;
                                    eCx4 = e.cx;
                                    var eXr2: Float;
                                    eXr2 = e.xr;
                                    var var180: Float;
                                    var180 = (eCx4 + e.xr) * 24.0;
                                    var eRadius2: Float;
                                    eRadius2 = e.radius;
                                    var var182: Float;
                                    var182 = var180 + e.radius;
                                    var widPx3: Float;
                                    widPx3 = frontArea2.widPx;
                                    var32 = var162 < var182 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var32 = false;
                                }
                                var var34: Bool;
                                if (var32) {
                                    var var193: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var193 = frontArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo8: Entity;
                                            relativeTo8 = frontArea2.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo8.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo8.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo8.yr;
                                            var var208: Float;
                                            var208 = (cy3 + relativeTo8.yr) * 24.0;
                                            var relativeTo9: Entity;
                                            relativeTo9 = frontArea2.relativeTo;
                                            var193 = var208 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = frontArea2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo10.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo10.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo10.yr;
                                            var var221: Float;
                                            var221 = (cy5 + relativeTo10.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo10.hei;
                                            var193 = var221 - relativeTo10.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy: Int;
                                    eCy = e.cy;
                                    var eCy2: Float;
                                    eCy2 = e.cy;
                                    var eYr: Float;
                                    eYr = e.yr;
                                    var var232: Float;
                                    var232 = (eCy2 + e.yr) * 24.0;
                                    var eHei: Float;
                                    eHei = e.hei;
                                    var var236: Float;
                                    var236 = var232 - e.hei * 0.5;
                                    var eHei2: Float;
                                    eHei2 = e.hei;
                                    var var240: Float;
                                    var240 = var236 - e.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = frontArea2.widPx;
                                    var34 = var193 >= var240 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var34 = false;
                                }
                                if (var34) {
                                    var var252: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var252 = frontArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = frontArea2.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo12.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo12.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo12.yr;
                                            var var268: Float;
                                            var268 = (cy7 + relativeTo12.yr) * 24.0;
                                            var relativeTo13: Entity;
                                            relativeTo13 = frontArea2.relativeTo;
                                            var252 = var268 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo14: Entity;
                                            relativeTo14 = frontArea2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo14.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo14.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo14.yr;
                                            var var281: Float;
                                            var281 = (cy9 + relativeTo14.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo14.hei;
                                            var252 = var281 - relativeTo14.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy3: Int;
                                    eCy3 = e.cy;
                                    var eCy4: Float;
                                    eCy4 = e.cy;
                                    var eYr2: Float;
                                    eYr2 = e.yr;
                                    var var292: Float;
                                    var292 = (eCy4 + e.yr) * 24.0;
                                    var eHei3: Float;
                                    eHei3 = e.hei;
                                    var var296: Float;
                                    var296 = var292 - e.hei * 0.5;
                                    var eHei4: Float;
                                    eHei4 = e.hei;
                                    var var300: Float;
                                    var300 = var296 + e.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = frontArea2.widPx;
                                    var130 = var252 < var300 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var130 = false;
                                }
                            } else {
                                var var314: Float;
                                if (frontArea2.relativeTo == null) {
                                    var314 = frontArea2.x;
                                } else {
                                    var relativeTo15: Entity;
                                    relativeTo15 = frontArea2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo15.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo15.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo15.xr;
                                    var var321: Float;
                                    var321 = (cx7 + relativeTo15.xr) * 24.0;
                                    var relativeTo16: Entity;
                                    relativeTo16 = frontArea2.relativeTo;
                                    var314 = var321 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx5: Int;
                                eCx5 = e.cx;
                                var eCx6: Float;
                                eCx6 = e.cx;
                                var eXr3: Float;
                                eXr3 = e.xr;
                                var var332: Float;
                                var332 = (eCx6 + e.xr) * 24.0;
                                var eRadius3: Float;
                                eRadius3 = e.radius;
                                var var334: Float;
                                var334 = var332 - e.radius;
                                var widPx6: Float;
                                widPx6 = frontArea2.widPx;
                                var var365: Bool;
                                if (var314 >= var334 - frontArea2.widPx * 0.5) {
                                    var var340: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var340 = frontArea2.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = frontArea2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo17.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo17.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo17.xr;
                                        var var347: Float;
                                        var347 = (cx9 + relativeTo17.xr) * 24.0;
                                        var relativeTo18: Entity;
                                        relativeTo18 = frontArea2.relativeTo;
                                        var340 = var347 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx7: Int;
                                    eCx7 = e.cx;
                                    var eCx8: Float;
                                    eCx8 = e.cx;
                                    var eXr4: Float;
                                    eXr4 = e.xr;
                                    var var358: Float;
                                    var358 = (eCx8 + e.xr) * 24.0;
                                    var eRadius4: Float;
                                    eRadius4 = e.radius;
                                    var var360: Float;
                                    var360 = var358 + e.radius;
                                    var widPx7: Float;
                                    widPx7 = frontArea2.widPx;
                                    var365 = var340 < var360 + frontArea2.widPx * 0.5;
                                } else {
                                    var365 = false;
                                }
                                var var420: Bool;
                                if (var365) {
                                    var var367: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var367 = frontArea2.y;
                                    } else {
                                        var relativeTo19: Entity;
                                        relativeTo19 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo20: Entity;
                                            relativeTo20 = frontArea2.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo20.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo20.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo20.yr;
                                            var var383: Float;
                                            var383 = (cy11 + relativeTo20.yr) * 24.0;
                                            var relativeTo21: Entity;
                                            relativeTo21 = frontArea2.relativeTo;
                                            var367 = var383 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = frontArea2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo22.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo22.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo22.yr;
                                            var var396: Float;
                                            var396 = (cy13 + relativeTo22.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo22.hei;
                                            var367 = var396 - relativeTo22.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy5: Int;
                                    eCy5 = e.cy;
                                    var eCy6: Float;
                                    eCy6 = e.cy;
                                    var eYr3: Float;
                                    eYr3 = e.yr;
                                    var var407: Float;
                                    var407 = (eCy6 + e.yr) * 24.0;
                                    var eHei5: Float;
                                    eHei5 = e.hei;
                                    var var411: Float;
                                    var411 = var407 - e.hei * 0.5;
                                    var eHei6: Float;
                                    eHei6 = e.hei;
                                    var var415: Float;
                                    var415 = var411 - e.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = frontArea2.heiPx;
                                    var420 = var367 >= var415 - frontArea2.heiPx * 0.5;
                                } else {
                                    var420 = false;
                                }
                                if (var420) {
                                    var var422: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var422 = frontArea2.y;
                                    } else {
                                        var relativeTo23: Entity;
                                        relativeTo23 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo24: Entity;
                                            relativeTo24 = frontArea2.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo24.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo24.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo24.yr;
                                            var var438: Float;
                                            var438 = (cy15 + relativeTo24.yr) * 24.0;
                                            var relativeTo25: Entity;
                                            relativeTo25 = frontArea2.relativeTo;
                                            var422 = var438 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo26: Entity;
                                            relativeTo26 = frontArea2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo26.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo26.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo26.yr;
                                            var var451: Float;
                                            var451 = (cy17 + relativeTo26.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo26.hei;
                                            var422 = var451 - relativeTo26.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy7: Int;
                                    eCy7 = e.cy;
                                    var eCy8: Float;
                                    eCy8 = e.cy;
                                    var eYr4: Float;
                                    eYr4 = e.yr;
                                    var var462: Float;
                                    var462 = (eCy8 + e.yr) * 24.0;
                                    var eHei7: Float;
                                    eHei7 = e.hei;
                                    var var466: Float;
                                    var466 = var462 - e.hei * 0.5;
                                    var eHei8: Float;
                                    eHei8 = e.hei;
                                    var var470: Float;
                                    var470 = var466 + e.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = frontArea2.heiPx;
                                    var130 = var422 < var470 + frontArea2.heiPx * 0.5;
                                } else {
                                    var130 = false;
                                }
                            }
                        } else {
                            if (frontArea2.isCircle) {
                                var var480: Float;
                                if (frontArea2.relativeTo == null) {
                                    var480 = frontArea2.x;
                                } else {
                                    var relativeTo27: Entity;
                                    relativeTo27 = frontArea2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo27.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo27.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo27.xr;
                                    var var485: Float;
                                    var485 = cx11 + relativeTo27.xr;
                                    var relativeTo28: Entity;
                                    relativeTo28 = frontArea2.relativeTo;
                                    var480 = var485 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var496: Float;
                                if (frontArea2.relativeTo == null) {
                                    var496 = frontArea2.y;
                                } else {
                                    var relativeTo29: Entity;
                                    relativeTo29 = frontArea2.relativeTo;
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo30: Entity;
                                        relativeTo30 = frontArea2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo30.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo30.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo30.yr;
                                        var var510: Float;
                                        var510 = cy19 + relativeTo30.yr;
                                        var relativeTo31: Entity;
                                        relativeTo31 = frontArea2.relativeTo;
                                        var496 = var510 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = frontArea2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo32.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo32.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo32.yr;
                                        var var524: Float;
                                        var524 = cy21 + relativeTo32.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo32.hei;
                                        var496 = var524 * 24.0 - relativeTo32.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var eCx9: Int;
                                eCx9 = e.cx;
                                var eCx10: Float;
                                eCx10 = e.cx;
                                var eXr5: Float;
                                eXr5 = e.xr;
                                var var538: Float;
                                var538 = (eCx10 + e.xr) * 24.0;
                                var eCy9: Int;
                                eCy9 = e.cy;
                                var eCy10: Float;
                                eCy10 = e.cy;
                                var eYr5: Float;
                                eYr5 = e.yr;
                                var var544: Float;
                                var544 = (eCy10 + e.yr) * 24.0;
                                var eHei9: Float;
                                eHei9 = e.hei;
                                var var548: Float;
                                var548 = var544 - e.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = frontArea2.widPx;
                                var var561: Float;
                                var561 = frontArea2.widPx / 24.0 * 24.0 * 0.5;
                                var eRadius5: Float;
                                eRadius5 = e.radius;
                                var var563: Float;
                                var563 = var561 + e.radius;
                                var widPx9: Float;
                                widPx9 = frontArea2.widPx;
                                var var565: Float;
                                var565 = frontArea2.widPx / 24.0;
                                var eRadius6: Float;
                                eRadius6 = e.radius;
                                var130 = (var480 - var538) * (var480 - var538) + (var496 - var548) * (var496 - var548) <= var563 * (var565 * 24.0 * 0.5 + e.radius);
                            } else {
                                var var576: Float;
                                if (frontArea2.relativeTo == null) {
                                    var576 = frontArea2.x;
                                } else {
                                    var relativeTo33: Entity;
                                    relativeTo33 = frontArea2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo33.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo33.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo33.xr;
                                    var var581: Float;
                                    var581 = cx13 + relativeTo33.xr;
                                    var relativeTo34: Entity;
                                    relativeTo34 = frontArea2.relativeTo;
                                    var576 = var581 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var eCx11: Int;
                                eCx11 = e.cx;
                                var eCx12: Float;
                                eCx12 = e.cx;
                                var eXr6: Float;
                                eXr6 = e.xr;
                                var var595: Float;
                                var595 = (eCx12 + e.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = frontArea2.widPx;
                                var var599: Float;
                                var599 = var576 - frontArea2.widPx * 0.5;
                                var eRadius7: Float;
                                eRadius7 = e.radius;
                                var var634: Bool;
                                if (var595 >= var599 - e.radius * 0.75) {
                                    var var606: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var606 = frontArea2.x;
                                    } else {
                                        var relativeTo35: Entity;
                                        relativeTo35 = frontArea2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo35.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo35.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo35.xr;
                                        var var611: Float;
                                        var611 = cx15 + relativeTo35.xr;
                                        var relativeTo36: Entity;
                                        relativeTo36 = frontArea2.relativeTo;
                                        var606 = var611 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var eCx13: Int;
                                    eCx13 = e.cx;
                                    var eCx14: Float;
                                    eCx14 = e.cx;
                                    var eXr7: Float;
                                    eXr7 = e.xr;
                                    var var623: Float;
                                    var623 = eCx14 + e.xr;
                                    var widPx11: Float;
                                    widPx11 = frontArea2.widPx;
                                    var var629: Float;
                                    var629 = var606 + frontArea2.widPx * 0.5;
                                    var eRadius8: Float;
                                    eRadius8 = e.radius;
                                    var634 = var623 * 24.0 < var629 + e.radius * 0.75;
                                } else {
                                    var634 = false;
                                }
                                var var692: Bool;
                                if (var634) {
                                    var var637: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var637 = frontArea2.y;
                                    } else {
                                        var relativeTo37: Entity;
                                        relativeTo37 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo38: Entity;
                                            relativeTo38 = frontArea2.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo38.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo38.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo38.yr;
                                            var var651: Float;
                                            var651 = cy23 + relativeTo38.yr;
                                            var relativeTo39: Entity;
                                            relativeTo39 = frontArea2.relativeTo;
                                            var637 = var651 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = frontArea2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo40.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo40.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo40.yr;
                                            var var665: Float;
                                            var665 = cy25 + relativeTo40.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo40.hei;
                                            var637 = var665 * 24.0 - relativeTo40.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy11: Int;
                                    eCy11 = e.cy;
                                    var eCy12: Float;
                                    eCy12 = e.cy;
                                    var eYr6: Float;
                                    eYr6 = e.yr;
                                    var var679: Float;
                                    var679 = (eCy12 + e.yr) * 24.0;
                                    var eHei10: Float;
                                    eHei10 = e.hei;
                                    var var683: Float;
                                    var683 = var679 - e.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = frontArea2.heiPx;
                                    var var687: Float;
                                    var687 = var637 - frontArea2.heiPx * 0.5;
                                    var eRadius9: Float;
                                    eRadius9 = e.radius;
                                    var692 = var683 >= var687 - e.radius * 0.75;
                                } else {
                                    var692 = false;
                                }
                                if (var692) {
                                    var var695: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var695 = frontArea2.y;
                                    } else {
                                        var relativeTo41: Entity;
                                        relativeTo41 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity;
                                            relativeTo42 = frontArea2.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo42.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo42.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo42.yr;
                                            var var709: Float;
                                            var709 = cy27 + relativeTo42.yr;
                                            var relativeTo43: Entity;
                                            relativeTo43 = frontArea2.relativeTo;
                                            var695 = var709 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo44: Entity;
                                            relativeTo44 = frontArea2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo44.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo44.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo44.yr;
                                            var var723: Float;
                                            var723 = cy29 + relativeTo44.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo44.hei;
                                            var695 = var723 * 24.0 - relativeTo44.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var eCy13: Int;
                                    eCy13 = e.cy;
                                    var eCy14: Float;
                                    eCy14 = e.cy;
                                    var eYr7: Float;
                                    eYr7 = e.yr;
                                    var var737: Float;
                                    var737 = (eCy14 + e.yr) * 24.0;
                                    var eHei11: Float;
                                    eHei11 = e.hei;
                                    var var741: Float;
                                    var741 = var737 - e.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = frontArea2.heiPx;
                                    var var745: Float;
                                    var745 = var695 + frontArea2.heiPx * 0.5;
                                    var eRadius10: Float;
                                    eRadius10 = e.radius;
                                    var130 = var741 < var745 + e.radius * 0.75;
                                } else {
                                    var130 = false;
                                }
                            }
                        }
                    } else {
                        var130 = false;
                    }
                    if (var130) {
                        var item2: tool.InventItem;
                        item2 = this.item;
                        var item3: tool.InventItem;
                        item3 = this.item;
                        var relevantTierFor: Int;
                        relevantTierFor = this.owner.getRelevantTierFor(this.item);
                        e.counter(item2, relevantTierFor);
                    }
                }
            }
            var owner4: en.Hero = this.owner;
            var e1: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e1 = null;
            } else {
                var var757: tool.Team;
                var757 = owner4._team;
                e1 = var757.opponentsIterator.reset(var757);
            }
            var a: tool.atk.AttackData;
            while (e1.hasNext()) {
                var e2: Entity;
                e2 = e1.next();
                var e2CanBeHit: Bool;
                e2CanBeHit = e2.canBeHit();
                var var776: Bool;
                if (e2CanBeHit) {
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var var762: Int;
                    if (e2 == null) {
                        var762 = owner2.dir;
                    } else {
                        var cx16: Int;
                        cx16 = owner2.cx;
                        var cx17: Float;
                        cx17 = owner2.cx;
                        var xr9: Float;
                        xr9 = owner2.xr;
                        var var766: Float;
                        var766 = cx17 + owner2.xr;
                        var e2Cx: Int;
                        e2Cx = e2.cx;
                        var e2Cx2: Float;
                        e2Cx2 = e2.cx;
                        var e2Xr: Float;
                        e2Xr = e2.xr;
                        var762 = ((e2Cx2 + e2.xr) * 24.0 < var766 * 24.0 ? -1 : 1);
                    }
                    var776 = var762 == this.owner.dir;
                } else {
                    var776 = false;
                }
                var var778: Bool;
                if (var776) {
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    if (e2 == null) {
                        var778 = false;
                    } else {
                        var var780: Float;
                        if (e2 == null) {
                            var780 = 99999.0;
                        } else {
                            var cx18: Int;
                            cx18 = owner5.cx;
                            var cx19: Float;
                            cx19 = owner5.cx;
                            var xr10: Float;
                            xr10 = owner5.xr;
                            var var786: Float;
                            var786 = (cx19 + owner5.xr) * 24.0;
                            var cy30: Int;
                            cy30 = owner5.cy;
                            var cy31: Float;
                            cy31 = owner5.cy;
                            var yr16: Float;
                            yr16 = owner5.yr;
                            var var792: Float;
                            var792 = (cy31 + owner5.yr) * 24.0;
                            var hei9: Float;
                            hei9 = owner5.hei;
                            var var796: Float;
                            var796 = var792 - owner5.hei * 0.5;
                            var e2Cx3: Int;
                            e2Cx3 = e2.cx;
                            var e2Cx4: Float;
                            e2Cx4 = e2.cx;
                            var e2Xr2: Float;
                            e2Xr2 = e2.xr;
                            var var802: Float;
                            var802 = (e2Cx4 + e2.xr) * 24.0;
                            var e2Cy: Int;
                            e2Cy = e2.cy;
                            var e2Cy2: Float;
                            e2Cy2 = e2.cy;
                            var e2Yr: Float;
                            e2Yr = e2.yr;
                            var var808: Float;
                            var808 = (e2Cy2 + e2.yr) * 24.0;
                            var e2Hei: Float;
                            e2Hei = e2.hei;
                            var var811: Float;
                            var811 = e2.hei * 0.5;
                            var780 = (var786 - var802) * (var786 - var802) + (var796 - (var808 - var811)) * (var796 - (var808 - var811));
                        }
                        var e2Radius: Float;
                        e2Radius = e2.radius;
                        var var822: Float;
                        var822 = owner5.radius + e2.radius;
                        var e2Radius2: Float;
                        e2Radius2 = e2.radius;
                        var778 = var780 <= var822 * (owner5.radius + e2.radius);
                    }
                } else {
                    var778 = false;
                }
                var var850: Bool;
                if (var778) {
                    var e2Affects: Array<Dynamic>;
                    e2Affects = e2.affects;
                    if (e2.affects[96].length > 0) {
                        var owner6: en.Hero;
                        owner6 = this.owner;
                        var e2Dir: Int;
                        e2Dir = e2.dir;
                        var var837: Int;
                        if (owner6 == null) {
                            var837 = e2.dir;
                        } else {
                            var e2Cx5: Int;
                            e2Cx5 = e2.cx;
                            var e2Cx6: Float;
                            e2Cx6 = e2.cx;
                            var e2Xr3: Float;
                            e2Xr3 = e2.xr;
                            var var841: Float;
                            var841 = e2Cx6 + e2.xr;
                            var cx20: Int;
                            cx20 = owner6.cx;
                            var cx21: Float;
                            cx21 = owner6.cx;
                            var xr11: Float;
                            xr11 = owner6.xr;
                            var837 = ((cx21 + owner6.xr) * 24.0 < var841 * 24.0 ? -1 : 1);
                        }
                        var850 = e2Dir != var837;
                    } else {
                        var850 = true;
                    }
                } else {
                    var850 = false;
                }
                var var885: Bool;
                if (var850) {
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e2, en.inter.Door);
                    var var49: Bool;
                    if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        var49 = false;
                    } else {
                        var var48: LevelMap;
                        if (owner7._level == null) {
                            var48 = null;
                        } else {
                            var48 = owner7._level.map;
                        }
                        var e2Cx7: Int;
                        e2Cx7 = e2.cx;
                        var e2Cy3: Int;
                        e2Cy3 = e2.cy;
                        if (e2Cx7 >= 0 && e2Cx7 < var48.wid && e2Cy3 >= 0 && e2Cy3 < var48.hei) {
                            var wid2: Int;
                            wid2 = var48.wid;
                            var49 = var48.collisions[e2Cx7 + e2Cy3 * var48.wid] & 1 != 0;
                        } else {
                            var49 = true;
                        }
                    }
                    if (var49) {
                        var e2Cx8: Int;
                        e2Cx8 = e2.cx;
                        var var874: Int;
                        var874 = e2.cx - 1;
                        var e2Cy4: Int;
                        e2Cy4 = e2.cy;
                        var885 = owner7.sightCheckCase(var874, e2.cy, false, null) || owner7.sightCheckCase(e2.cx + 1, e2.cy, false, null);
                    } else {
                        var cx22: Int;
                        cx22 = owner7.cx;
                        var cx23: Float;
                        cx23 = owner7.cx;
                        var xr12: Float;
                        xr12 = owner7.xr;
                        var var894: Int;
                        var894 = Std.int((cx23 + owner7.xr) * 24.0 / 24.0);
                        var cy32: Int;
                        cy32 = owner7.cy;
                        var cy33: Float;
                        cy33 = owner7.cy;
                        var yr17: Float;
                        yr17 = owner7.yr;
                        var var900: Float;
                        var900 = (cy33 + owner7.yr) * 24.0;
                        var hei10: Float;
                        hei10 = owner7.hei;
                        var var907: Int;
                        var907 = Std.int((var900 - owner7.hei * 0.5) / 24.0);
                        var e2Cx9: Int;
                        e2Cx9 = e2.cx;
                        var e2Cx10: Float;
                        e2Cx10 = e2.cx;
                        var e2Xr4: Float;
                        e2Xr4 = e2.xr;
                        var var916: Int;
                        var916 = Std.int((e2Cx10 + e2.xr) * 24.0 / 24.0);
                        var e2Cy5: Int;
                        e2Cy5 = e2.cy;
                        var e2Cy6: Float;
                        e2Cy6 = e2.cy;
                        var e2Yr2: Float;
                        e2Yr2 = e2.yr;
                        var var922: Float;
                        var922 = (e2Cy6 + e2.yr) * 24.0;
                        var e2Hei2: Float;
                        e2Hei2 = e2.hei;
                        var var929: Int;
                        var929 = Std.int((var922 - e2.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var930: Int;
                            var930 = var894;
                            var var57: Int;
                            var57 = var907;
                            var var58: Int;
                            var58 = var916;
                            var var59: Int;
                            var59 = var929;
                            var var932: LevelMap;
                            if (owner7._level == null) {
                                var932 = null;
                            } else {
                                var932 = owner7._level.map;
                            }
                            var var51: LevelMap;
                            var var970: Array<Int>;
                            var var971: Int;
                            var var973: Int;
                            var var975: Int;
                            var var65: Bool;
                            if (var894 >= 0 && var894 < var932.wid && var907 >= 0 && var907 < var932.hei) {
                                var var951: Bool;
                                if (var894 >= 0 && var894 < var932.wid && var907 >= 0 && var907 < var932.hei) {
                                    var wid3: Int;
                                    wid3 = var932.wid;
                                    var951 = var932.collisions[var894 + var907 * var932.wid] & 1 != 0;
                                } else {
                                    var951 = true;
                                }
                                if (var951) {
                                    var wid5: Int;
                                    wid5 = var932.wid;
                                    if (var932.collisions[var894 + var907 * var932.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var51 = null;
                                            } else {
                                                var51 = owner7._level.map;
                                            }
                                            if (var894 >= 0 && var894 < var51.wid && var907 >= 0 && var907 < var51.hei) {
                                                var970 = var51.collisions;
                                                var971 = var51.wid;
                                                var973 = var894 + var907 * var971;
                                                var975 = var970[var973];
                                                if (var975 & 8 != 0) {
                                                    if (var894 < 0 || var894 >= var51.wid || var907 + 1 < 0 || var907 + 1 >= var51.hei || var51.collisions[var894 + (var907 + 1) * var51.wid] & 1 != 0) {
                                                        var65 = var894 >= 0 && var894 < var51.wid && var907 - 1 >= 0 && var907 - 1 < var51.hei && var51.collisions[var894 + (var907 - 1) * var51.wid] & 512 != 0;
                                                    } else {
                                                        var65 = true;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner7._level == null) {
                                        var51 = null;
                                    } else {
                                        var51 = owner7._level.map;
                                    }
                                    if (var894 >= 0 && var894 < var51.wid && var907 >= 0 && var907 < var51.hei) {
                                        var970 = var51.collisions;
                                        var971 = var51.wid;
                                        var973 = var894 + var907 * var971;
                                        var975 = var970[var973];
                                        if (var975 & 8 != 0) {
                                            if (var894 < 0 || var894 >= var51.wid || var907 + 1 < 0 || var907 + 1 >= var51.hei || var51.collisions[var894 + (var907 + 1) * var51.wid] & 1 != 0) {
                                                var65 = var894 >= 0 && var894 < var51.wid && var907 - 1 >= 0 && var907 - 1 < var51.hei && var51.collisions[var894 + (var907 - 1) * var51.wid] & 512 != 0;
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            }
                            var var67: Bool;
                            if (!var65) {
                                var var1018: LevelMap;
                                if (owner7._level == null) {
                                    var1018 = null;
                                } else {
                                    var1018 = owner7._level.map;
                                }
                                var var1020: Int;
                                var1020 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var1018.wid;
                                var var1023: Int;
                                var1023 = var894 + var907 * var1018.wid;
                                if (var1023 >= var1018.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var1018.fastSpots;
                                    var var68: SpotFlags;
                                    var68 = var1018.fastSpots[var1023];
                                    if (var68 != null) {
                                        var var1031: Int;
                                        if (var1020 > 31) {
                                            var1031 = var68.high;
                                        } else {
                                            var1031 = var68.low;
                                        }
                                        var67 = var1031 & 1 << var1020 != 0;
                                    } else {
                                        var67 = false;
                                    }
                                }
                            } else {
                                var67 = true;
                            }
                            var var1147: Bool;
                            if (var67) {
                                var var1037: LevelMap;
                                if (owner7._level == null) {
                                    var1037 = null;
                                } else {
                                    var1037 = owner7._level.map;
                                }
                                var var63: LevelMap;
                                var var1078: Array<Int>;
                                var var1079: Int;
                                var var1081: Int;
                                var var1083: Int;
                                var var69: Bool;
                                if (var916 >= 0 && var916 < var1037.wid && var929 >= 0 && var929 < var1037.hei) {
                                    var var1059: Bool;
                                    if (var916 >= 0 && var916 < var1037.wid && var929 >= 0 && var929 < var1037.hei) {
                                        var wid7: Int;
                                        wid7 = var1037.wid;
                                        var1059 = var1037.collisions[var916 + var929 * var1037.wid] & 1 != 0;
                                    } else {
                                        var1059 = true;
                                    }
                                    if (var1059) {
                                        var wid8: Int;
                                        wid8 = var1037.wid;
                                        if (var1037.collisions[var916 + var929 * var1037.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner7._level == null) {
                                                    var63 = null;
                                                } else {
                                                    var63 = owner7._level.map;
                                                }
                                                if (var916 >= 0 && var916 < var63.wid && var929 >= 0 && var929 < var63.hei) {
                                                    var1078 = var63.collisions;
                                                    var1079 = var63.wid;
                                                    var1081 = var916 + var929 * var1079;
                                                    var1083 = var1078[var1081];
                                                    if (var1083 & 8 != 0) {
                                                        if (var916 < 0 || var916 >= var63.wid || var929 + 1 < 0 || var929 + 1 >= var63.hei || var63.collisions[var916 + (var929 + 1) * var63.wid] & 1 != 0) {
                                                            var69 = var916 >= 0 && var916 < var63.wid && var929 - 1 >= 0 && var929 - 1 < var63.hei && var63.collisions[var916 + (var929 - 1) * var63.wid] & 512 != 0;
                                                        } else {
                                                            var69 = true;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner7._level == null) {
                                            var63 = null;
                                        } else {
                                            var63 = owner7._level.map;
                                        }
                                        if (var916 >= 0 && var916 < var63.wid && var929 >= 0 && var929 < var63.hei) {
                                            var1078 = var63.collisions;
                                            var1079 = var63.wid;
                                            var1081 = var916 + var929 * var1079;
                                            var1083 = var1078[var1081];
                                            if (var1083 & 8 != 0) {
                                                if (var916 < 0 || var916 >= var63.wid || var929 + 1 < 0 || var929 + 1 >= var63.hei || var63.collisions[var916 + (var929 + 1) * var63.wid] & 1 != 0) {
                                                    var69 = var916 >= 0 && var916 < var63.wid && var929 - 1 >= 0 && var929 - 1 < var63.hei && var63.collisions[var916 + (var929 - 1) * var63.wid] & 512 != 0;
                                                } else {
                                                    var69 = true;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                }
                                var var70: Bool;
                                if (!var69) {
                                    var var1128: LevelMap;
                                    if (owner7._level == null) {
                                        var1128 = null;
                                    } else {
                                        var1128 = owner7._level.map;
                                    }
                                    var var1130: Int;
                                    var1130 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var1128.wid;
                                    var var1133: Int;
                                    var1133 = var916 + var929 * var1128.wid;
                                    if (var1133 >= var1128.fastSpots.length) {
                                        var70 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1128.fastSpots;
                                        var var1138: SpotFlags;
                                        var1138 = var1128.fastSpots[var1133];
                                        if (var1138 != null) {
                                            var var1142: Int;
                                            if (var1130 > 31) {
                                                var1142 = var1138.high;
                                            } else {
                                                var1142 = var1138.low;
                                            }
                                            var70 = var1142 & 1 << var1130 != 0;
                                        } else {
                                            var70 = false;
                                        }
                                    }
                                } else {
                                    var70 = true;
                                }
                                var1147 = !var70;
                            } else {
                                var1147 = true;
                            }
                            if (var1147) {
                                var885 = false;
                            } else {
                                var var1150: Int;
                                var1150 = var929 - var907;
                                var var1151: Int;
                                var1151 = var916 - var894;
                                var var1153: Int;
                                var1153 = (var1150 < 0 ? -var1150 : var1150);
                                var var1155: Int;
                                var1155 = (var1151 < 0 ? -var1151 : var1151);
                                var var1156: Bool;
                                var1156 = var1153 > var1155;
                                if (var1153 > var1155) {
                                    var930 = var907;
                                    var57 = var894;
                                    var58 = var929;
                                    var59 = var916;
                                }
                                if (var58 < var930) {
                                    var var1157: Int;
                                    var1157 = var930;
                                    var930 = var58;
                                    var58 = var1157;
                                    var var1158: Int;
                                    var1158 = var57;
                                    var57 = var59;
                                    var59 = var1158;
                                }
                                var var1159: Int;
                                var1159 = var58 - var930;
                                var var1160: Int;
                                var1160 = var59 - var57;
                                var var1162: Int;
                                var1162 = Math.floor((var59 - var57 < 0 ? -var1160 : var1160));
                                var var1166: Int;
                                var1166 = Math.floor(var1159 / 2.0);
                                var var74: Int;
                                var74 = var57;
                                var var75: Int;
                                var75 = (var57 < var59 ? 1 : -1);
                                var var1167: Bool;
                                var1167 = true;
                                if (var1156) {
                                    var var77: Int;
                                    var77 = var58 + 1;
                                    for (var1168 in var930...var77) {
                                        var var1170: LevelMap;
                                        if (owner7._level == null) {
                                            var1170 = null;
                                        } else {
                                            var1170 = owner7._level.map;
                                        }
                                        var var1203: LevelMap;
                                        var var1209: Array<Int>;
                                        var var1210: Int;
                                        var var1212: Int;
                                        var var1214: Int;
                                        var var83: Bool;
                                        if (var74 >= 0 && var74 < var1170.wid && var1168 >= 0 && var1168 < var1170.hei) {
                                            var var1189: Bool;
                                            if (var74 >= 0 && var74 < var1170.wid && var1168 >= 0 && var1168 < var1170.hei) {
                                                var wid4: Int;
                                                wid4 = var1170.wid;
                                                var1189 = var1170.collisions[var74 + var1168 * var1170.wid] & 1 != 0;
                                            } else {
                                                var1189 = true;
                                            }
                                            if (var1189) {
                                                var wid10: Int;
                                                wid10 = var1170.wid;
                                                if (var1170.collisions[var74 + var1168 * var1170.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner7._level == null) {
                                                            var1203 = null;
                                                        } else {
                                                            var1203 = owner7._level.map;
                                                        }
                                                        if (var74 >= 0 && var74 < var1203.wid && var1168 >= 0 && var1168 < var1203.hei) {
                                                            var1209 = var1203.collisions;
                                                            var1210 = var1203.wid;
                                                            var1212 = var74 + var1168 * var1210;
                                                            var1214 = var1209[var1212];
                                                            if (var1214 & 8 != 0) {
                                                                if (var74 < 0 || var74 >= var1203.wid || var1168 + 1 < 0 || var1168 + 1 >= var1203.hei || var1203.collisions[var74 + (var1168 + 1) * var1203.wid] & 1 != 0) {
                                                                    var83 = var74 >= 0 && var74 < var1203.wid && var1168 - 1 >= 0 && var1168 - 1 < var1203.hei && var1203.collisions[var74 + (var1168 - 1) * var1203.wid] & 512 != 0;
                                                                } else {
                                                                    var83 = true;
                                                                }
                                                            } else {
                                                                var83 = false;
                                                            }
                                                        } else {
                                                            var83 = false;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = true;
                                                }
                                            } else {
                                                var83 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner7._level == null) {
                                                    var1203 = null;
                                                } else {
                                                    var1203 = owner7._level.map;
                                                }
                                                if (var74 >= 0 && var74 < var1203.wid && var1168 >= 0 && var1168 < var1203.hei) {
                                                    var1209 = var1203.collisions;
                                                    var1210 = var1203.wid;
                                                    var1212 = var74 + var1168 * var1210;
                                                    var1214 = var1209[var1212];
                                                    if (var1214 & 8 != 0) {
                                                        if (var74 < 0 || var74 >= var1203.wid || var1168 + 1 < 0 || var1168 + 1 >= var1203.hei || var1203.collisions[var74 + (var1168 + 1) * var1203.wid] & 1 != 0) {
                                                            var83 = var74 >= 0 && var74 < var1203.wid && var1168 - 1 >= 0 && var1168 - 1 < var1203.hei && var1203.collisions[var74 + (var1168 - 1) * var1203.wid] & 512 != 0;
                                                        } else {
                                                            var83 = true;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = false;
                                            }
                                        }
                                        var var85: Bool;
                                        if (!var83) {
                                            var var1257: LevelMap;
                                            if (owner7._level == null) {
                                                var1257 = null;
                                            } else {
                                                var1257 = owner7._level.map;
                                            }
                                            var var1259: Int;
                                            var1259 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var1257.wid;
                                            var var1262: Int;
                                            var1262 = var74 + var1168 * var1257.wid;
                                            if (var1262 >= var1257.fastSpots.length) {
                                                var85 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1257.fastSpots;
                                                var var1267: SpotFlags;
                                                var1267 = var1257.fastSpots[var1262];
                                                if (var1267 != null) {
                                                    var var1271: Int;
                                                    if (var1259 > 31) {
                                                        var1271 = var1267.high;
                                                    } else {
                                                        var1271 = var1267.low;
                                                    }
                                                    var85 = var1271 & 1 << var1259 != 0;
                                                } else {
                                                    var85 = false;
                                                }
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                        if (!var85) {
                                            var1167 = false;
                                            break;
                                        }
                                        var var1277: Int;
                                        var1277 = var1166 - var1162;
                                        var1166 = var1277;
                                        if (var1277 < 0) {
                                            var74 += var75;
                                            var1166 += var1159;
                                        }
                                    }
                                } else {
                                    var var1283: Int;
                                    var1283 = var58 + 1;
                                    for (var1284 in var930...var1283) {
                                        var var1286: LevelMap;
                                        if (owner7._level == null) {
                                            var1286 = null;
                                        } else {
                                            var1286 = owner7._level.map;
                                        }
                                        var var1322: LevelMap;
                                        var var1328: Array<Int>;
                                        var var1329: Int;
                                        var var1331: Int;
                                        var var1333: Int;
                                        var var1377: Bool;
                                        if (var1284 >= 0 && var1284 < var1286.wid && var74 >= 0 && var74 < var1286.hei) {
                                            var var1308: Bool;
                                            if (var1284 >= 0 && var1284 < var1286.wid && var74 >= 0 && var74 < var1286.hei) {
                                                var wid12: Int;
                                                wid12 = var1286.wid;
                                                var1308 = var1286.collisions[var1284 + var74 * var1286.wid] & 1 != 0;
                                            } else {
                                                var1308 = true;
                                            }
                                            if (var1308) {
                                                var wid13: Int;
                                                wid13 = var1286.wid;
                                                if (var1286.collisions[var1284 + var74 * var1286.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner7._level == null) {
                                                            var1322 = null;
                                                        } else {
                                                            var1322 = owner7._level.map;
                                                        }
                                                        if (var1284 >= 0 && var1284 < var1322.wid && var74 >= 0 && var74 < var1322.hei) {
                                                            var1328 = var1322.collisions;
                                                            var1329 = var1322.wid;
                                                            var1331 = var1284 + var74 * var1329;
                                                            var1333 = var1328[var1331];
                                                            if (var1333 & 8 != 0) {
                                                                if (var1284 < 0 || var1284 >= var1322.wid || var74 + 1 < 0 || var74 + 1 >= var1322.hei || var1322.collisions[var1284 + (var74 + 1) * var1322.wid] & 1 != 0) {
                                                                    var1377 = var1284 >= 0 && var1284 < var1322.wid && var74 - 1 >= 0 && var74 - 1 < var1322.hei && var1322.collisions[var1284 + (var74 - 1) * var1322.wid] & 512 != 0;
                                                                } else {
                                                                    var1377 = true;
                                                                }
                                                            } else {
                                                                var1377 = false;
                                                            }
                                                        } else {
                                                            var1377 = false;
                                                        }
                                                    } else {
                                                        var1377 = false;
                                                    }
                                                } else {
                                                    var1377 = true;
                                                }
                                            } else {
                                                var1377 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner7._level == null) {
                                                    var1322 = null;
                                                } else {
                                                    var1322 = owner7._level.map;
                                                }
                                                if (var1284 >= 0 && var1284 < var1322.wid && var74 >= 0 && var74 < var1322.hei) {
                                                    var1328 = var1322.collisions;
                                                    var1329 = var1322.wid;
                                                    var1331 = var1284 + var74 * var1329;
                                                    var1333 = var1328[var1331];
                                                    if (var1333 & 8 != 0) {
                                                        if (var1284 < 0 || var1284 >= var1322.wid || var74 + 1 < 0 || var74 + 1 >= var1322.hei || var1322.collisions[var1284 + (var74 + 1) * var1322.wid] & 1 != 0) {
                                                            var1377 = var1284 >= 0 && var1284 < var1322.wid && var74 - 1 >= 0 && var74 - 1 < var1322.hei && var1322.collisions[var1284 + (var74 - 1) * var1322.wid] & 512 != 0;
                                                        } else {
                                                            var1377 = true;
                                                        }
                                                    } else {
                                                        var1377 = false;
                                                    }
                                                } else {
                                                    var1377 = false;
                                                }
                                            } else {
                                                var1377 = false;
                                            }
                                        }
                                        var var1387: Bool;
                                        if (!var1377) {
                                            var var1379: LevelMap;
                                            if (owner7._level == null) {
                                                var1379 = null;
                                            } else {
                                                var1379 = owner7._level.map;
                                            }
                                            var var1381: Int;
                                            var1381 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var1379.wid;
                                            var var1384: Int;
                                            var1384 = var1284 + var74 * var1379.wid;
                                            if (var1384 >= var1379.fastSpots.length) {
                                                var1387 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1379.fastSpots;
                                                var var1390: SpotFlags;
                                                var1390 = var1379.fastSpots[var1384];
                                                if (var1390 != null) {
                                                    var var1394: Int;
                                                    if (var1381 > 31) {
                                                        var1394 = var1390.high;
                                                    } else {
                                                        var1394 = var1390.low;
                                                    }
                                                    var1387 = var1394 & 1 << var1381 != 0;
                                                } else {
                                                    var1387 = false;
                                                }
                                            }
                                        } else {
                                            var1387 = true;
                                        }
                                        if (!var1387) {
                                            var1167 = false;
                                            break;
                                        }
                                        var var1400: Int;
                                        var1400 = var1166 - var1162;
                                        var1166 = var1400;
                                        if (var1400 < 0) {
                                            var74 += var75;
                                            var1166 += var1159;
                                        }
                                    }
                                }
                                var885 = var1167;
                            }
                        } else {
                            var var1404: Int;
                            var1404 = var894;
                            var var1405: Int;
                            var1405 = var907;
                            var var1406: Int;
                            var1406 = var916;
                            var var1407: Int;
                            var1407 = var929;
                            var var86: ((Int, Int) -> Bool);
                            if (false) {
                                var86 = owner7.isPositionEmptyWithoutOneWay;
                            } else {
                                var86 = owner7.isPositionEmpty;
                            }
                            if (var86(var894, var907) && var86(var916, var929)) {
                                var var1411: Int;
                                var1411 = var929 - var907;
                                var var1412: Int;
                                var1412 = var916 - var894;
                                var var1414: Int;
                                var1414 = (var1411 < 0 ? -var1411 : var1411);
                                var var1416: Int;
                                var1416 = (var1412 < 0 ? -var1412 : var1412);
                                var var1417: Bool;
                                var1417 = var1414 > var1416;
                                if (var1414 > var1416) {
                                    var1404 = var907;
                                    var1405 = var894;
                                    var1406 = var929;
                                    var1407 = var916;
                                }
                                if (var1406 < var1404) {
                                    var var1418: Int;
                                    var1418 = var1404;
                                    var1404 = var1406;
                                    var1406 = var1418;
                                    var var1419: Int;
                                    var1419 = var1405;
                                    var1405 = var1407;
                                    var1407 = var1419;
                                }
                                var var1420: Int;
                                var1420 = var1406 - var1404;
                                var var1421: Int;
                                var1421 = var1407 - var1405;
                                var var1425: Int;
                                var1425 = Math.floor((var1407 - var1405 < 0 ? -var1421 : var1421));
                                var var1429: Int;
                                var1429 = Math.floor(var1420 / 2.0);
                                var var1430: Int;
                                var1430 = var1405;
                                var var1431: Int;
                                var1431 = (var1405 < var1407 ? 1 : -1);
                                var var1432: Bool;
                                var1432 = true;
                                if (var1417) {
                                    var var1435: Int;
                                    var1435 = var1406 + 1;
                                    for (var1436 in var1404...var1435) {
                                        var var1437: Bool;
                                        var1437 = var86(var1430, var1436);
                                        if (!var1437) {
                                            var1432 = false;
                                            break;
                                        }
                                        var var1439: Int;
                                        var1439 = var1429 - var1425;
                                        var1429 = var1439;
                                        if (var1439 < 0) {
                                            var1430 += var1431;
                                            var1429 += var1420;
                                        }
                                    }
                                } else {
                                    var var1445: Int;
                                    var1445 = var1406 + 1;
                                    for (var1446 in var1404...var1445) {
                                        var var1447: Bool;
                                        var1447 = var86(var1446, var1430);
                                        if (!var1447) {
                                            var1432 = false;
                                            break;
                                        }
                                        var var1449: Int;
                                        var1449 = var1429 - var1425;
                                        var1429 = var1449;
                                        if (var1449 < 0) {
                                            var1430 += var1431;
                                            var1429 += var1420;
                                        }
                                    }
                                }
                                var885 = var1432;
                            } else {
                                var885 = false;
                            }
                        }
                    }
                } else {
                    var885 = false;
                }
                if (var885) {
                    this.push(e2);
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var ownerCd2: tool.Cooldown;
                    ownerCd2 = this.owner.cd;
                    var var1457: Int;
                    var1457 = e2.__uid;
                    var var1460: Int;
                    var1460 = 1505755136 | (e2.__uid & 2097151);
                    var owner9: en.Hero;
                    owner9 = this.owner;
                    var ownerCd: tool.Cooldown;
                    ownerCd = this.owner.cd;
                    var baseFps2: Float;
                    baseFps2 = ownerCd.baseFps;
                    var var1464: Float;
                    var1464 = 0.6 * ownerCd.baseFps;
                    var fastCheck2: haxe.ds.IntMap<Dynamic>;
                    fastCheck2 = ownerCd2.fastCheck;
                    var exists2: Bool;
                    exists2 = ownerCd2.fastCheck.exists(var1460);
                    var var1467: Bool;
                    if (exists2) {
                        var1467 = true;
                    } else {
                        var var1470: Float;
                        var1470 = Math.ffloor(var1464 * 1000.0);
                        var var1472: Float;
                        var1472 = var1470 / 1000.0;
                        var fastCheck3: haxe.ds.IntMap<Dynamic>;
                        fastCheck3 = ownerCd2.fastCheck;
                        var get2: Dynamic;
                        get2 = ownerCd2.fastCheck.get(var1460);
                        var var88: tool.Cooldown.CdInst;
                        var88 = get2;
                        if (var88 == null || !(var1472 < var88.frames) || !false) {
                            if (var1472 <= 0.0 && var88 != null) {
                                if (var88 != null) {
                                    var cdList2: Array<tool.Cooldown.CdInst>;
                                    cdList2 = cast ownerCd2.cdList;
                                    ownerCd2.cdList.remove(var88);
                                    var88.frames = 0.0;
                                    ownerCd2.fastCheck.remove(var88.k);
                                }
                            } else {
                                if (var88 != null) {
                                    var88.frames = var1472;
                                } else {
                                    var cdInst: tool.Cooldown.CdInst;
                                    cdInst = new tool.Cooldown.CdInst(var1460, var1472);
                                    var fastCheck4: haxe.ds.IntMap<Dynamic>;
                                    fastCheck4 = ownerCd2.fastCheck;
                                    ownerCd2.fastCheck.set(var1460, cdInst);
                                    ownerCd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var1467 = false;
                    }
                    if (!var1467) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, e2);
                        if (!Std.is(e2, en.inter.BreakableProp)) {
                            var owner10: en.Hero;
                            owner10 = this.owner;
                            var lAudio2: LevelAudio;
                            lAudio2 = this.owner._level.lAudio;
                            var loader: hxd.res.Loader;
                            loader = hxd.Res.get_loader();
                            var loadCache2: hxd.res.Resource;
                            loadCache2 = loader.loadCache("sfx/weapon/weapon_shovel_hit.wav", hxd.res.Sound);
                            lAudio2.playEventOn((cast loadCache2 : hxd.res.Sound), this.owner, 0.4, null, null);
                            var owner11: en.Hero;
                            owner11 = this.owner;
                            var owner12: en.Hero;
                            owner12 = this.owner;
                            var owner3: en.Hero;
                            owner3 = this.owner;
                            var fx2: Fx;
                            fx2 = this.owner._level.fx;
                            var cx24: Int;
                            cx24 = owner11.cx;
                            var cx25: Float;
                            cx25 = owner11.cx;
                            var xr13: Float;
                            xr13 = owner11.xr;
                            var var1500: Float;
                            var1500 = cx25 + owner11.xr;
                            var cy34: Int;
                            cy34 = owner12.cy;
                            var cy35: Float;
                            cy35 = owner12.cy;
                            var yr18: Float;
                            yr18 = owner12.yr;
                            var var1506: Float;
                            var1506 = cy35 + owner12.yr;
                            var hei11: Float;
                            hei11 = owner12.hei;
                            var var1511: Float;
                            var1511 = owner12.hei * 0.5;
                            var owner13: en.Hero;
                            owner13 = this.owner;
                            fx2.hitLines(var1500 * 24.0, var1506 * 24.0 - var1511, this.owner.dir, 8283087, null);
                            var diminishingFactor: Float;
                            diminishingFactor = e2.getDiminishingFactor(45, 3, 10, null);
                            e2.setAffectS(8, 0.1 * diminishingFactor);
                            var dashingF2: Float;
                            dashingF2 = this.dashingF;
                            var var1528: Float;
                            var1528 = this.dashingF * 0.7;
                            this.dashingF = var1528;
                            var owner14: en.Hero;
                            owner14 = this.owner;
                            var bdx2: Float;
                            bdx2 = owner14.bdx;
                            owner14.bdx *= 0.7;
                        }
                    }
                }
            }
            var var1547: Bool;
            if (this.owner._level != null) {
                var var106: Null<Int>;
                var106 = 5;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                if (null != null) {
                    var1547 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var1547 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var106 != null) {
                            var1547 = infosFlagsProps.gameplayFlags & 1 << cast(var106, Int) != 0;
                        } else {
                            if (null != null) {
                                var1547 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var1547 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                var1547 = false;
            }
            if (var1547) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var frontArea3: tool.Area;
                    frontArea3 = this.frontArea;
                    var var1585: Bool;
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (frontArea3.isCircle) {
                                var var1589: Float;
                                if (frontArea3.relativeTo == null) {
                                    var1589 = frontArea3.x;
                                } else {
                                    var relativeTo45: Entity;
                                    relativeTo45 = frontArea3.relativeTo;
                                    var cx26: Int;
                                    cx26 = relativeTo45.cx;
                                    var cx27: Float;
                                    cx27 = relativeTo45.cx;
                                    var xr14: Float;
                                    xr14 = relativeTo45.xr;
                                    var var1596: Float;
                                    var1596 = (cx27 + relativeTo45.xr) * 24.0;
                                    var relativeTo3: Entity;
                                    relativeTo3 = frontArea3.relativeTo;
                                    var1589 = var1596 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx: Int;
                                entityCx = entity.cx;
                                var entityCx2: Float;
                                entityCx2 = entity.cx;
                                var entityXr: Float;
                                entityXr = entity.xr;
                                var var1606: Float;
                                var1606 = (entityCx2 + entity.xr) * 24.0;
                                var entityRadius: Float;
                                entityRadius = entity.radius;
                                var var1608: Float;
                                var1608 = var1606 - entity.radius;
                                var widPx12: Float;
                                widPx12 = frontArea3.widPx;
                                var var1651: Bool;
                                if (var1589 >= var1608 - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var1620: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var1620 = frontArea3.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = frontArea3.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo46.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo46.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo46.xr;
                                        var var1627: Float;
                                        var1627 = (cx29 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = frontArea3.relativeTo;
                                        var1620 = var1627 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx3: Int;
                                    entityCx3 = entity.cx;
                                    var entityCx4: Float;
                                    entityCx4 = entity.cx;
                                    var entityXr2: Float;
                                    entityXr2 = entity.xr;
                                    var var1638: Float;
                                    var1638 = (entityCx4 + entity.xr) * 24.0;
                                    var entityRadius2: Float;
                                    entityRadius2 = entity.radius;
                                    var var1640: Float;
                                    var1640 = var1638 + entity.radius;
                                    var widPx13: Float;
                                    widPx13 = frontArea3.widPx;
                                    var1651 = var1620 < var1640 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1651 = false;
                                }
                                var var1712: Bool;
                                if (var1651) {
                                    var var1653: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var1653 = frontArea3.y;
                                    } else {
                                        var relativeTo48: Entity;
                                        relativeTo48 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = frontArea3.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo49.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo49.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo49.yr;
                                            var var1669: Float;
                                            var1669 = (cy37 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = frontArea3.relativeTo;
                                            var1653 = var1669 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = frontArea3.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo51.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo51.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo51.yr;
                                            var var1682: Float;
                                            var1682 = (cy39 + relativeTo51.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo51.hei;
                                            var1653 = var1682 - relativeTo51.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy: Int;
                                    entityCy = entity.cy;
                                    var entityCy2: Float;
                                    entityCy2 = entity.cy;
                                    var entityYr: Float;
                                    entityYr = entity.yr;
                                    var var1693: Float;
                                    var1693 = (entityCy2 + entity.yr) * 24.0;
                                    var entityHei: Float;
                                    entityHei = entity.hei;
                                    var var1697: Float;
                                    var1697 = var1693 - entity.hei * 0.5;
                                    var entityHei2: Float;
                                    entityHei2 = entity.hei;
                                    var var1701: Float;
                                    var1701 = var1697 - entity.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = frontArea3.widPx;
                                    var1712 = var1653 >= var1701 - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1712 = false;
                                }
                                if (var1712) {
                                    var var1714: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var1714 = frontArea3.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = frontArea3.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo53.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo53.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo53.yr;
                                            var var1730: Float;
                                            var1730 = (cy41 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = frontArea3.relativeTo;
                                            var1714 = var1730 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = frontArea3.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo55.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo55.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo55.yr;
                                            var var1743: Float;
                                            var1743 = (cy43 + relativeTo55.yr) * 24.0;
                                            var hei13: Float;
                                            hei13 = relativeTo55.hei;
                                            var1714 = var1743 - relativeTo55.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy3: Int;
                                    entityCy3 = entity.cy;
                                    var entityCy4: Float;
                                    entityCy4 = entity.cy;
                                    var entityYr2: Float;
                                    entityYr2 = entity.yr;
                                    var var1754: Float;
                                    var1754 = (entityCy4 + entity.yr) * 24.0;
                                    var entityHei3: Float;
                                    entityHei3 = entity.hei;
                                    var var1758: Float;
                                    var1758 = var1754 - entity.hei * 0.5;
                                    var entityHei4: Float;
                                    entityHei4 = entity.hei;
                                    var var1762: Float;
                                    var1762 = var1758 + entity.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = frontArea3.widPx;
                                    var1585 = var1714 < var1762 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1585 = false;
                                }
                            } else {
                                var var1776: Float;
                                if (frontArea3.relativeTo == null) {
                                    var1776 = frontArea3.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = frontArea3.relativeTo;
                                    var cx30: Int;
                                    cx30 = relativeTo56.cx;
                                    var cx31: Float;
                                    cx31 = relativeTo56.cx;
                                    var xr16: Float;
                                    xr16 = relativeTo56.xr;
                                    var var1783: Float;
                                    var1783 = (cx31 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = frontArea3.relativeTo;
                                    var1776 = var1783 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx5: Int;
                                entityCx5 = entity.cx;
                                var entityCx6: Float;
                                entityCx6 = entity.cx;
                                var entityXr3: Float;
                                entityXr3 = entity.xr;
                                var var1794: Float;
                                var1794 = (entityCx6 + entity.xr) * 24.0;
                                var entityRadius3: Float;
                                entityRadius3 = entity.radius;
                                var var1796: Float;
                                var1796 = var1794 - entity.radius;
                                var widPx16: Float;
                                widPx16 = frontArea3.widPx;
                                var var1827: Bool;
                                if (var1776 >= var1796 - frontArea3.widPx * 0.5) {
                                    var var1802: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var1802 = frontArea3.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = frontArea3.relativeTo;
                                        var cx32: Int;
                                        cx32 = relativeTo58.cx;
                                        var cx33: Float;
                                        cx33 = relativeTo58.cx;
                                        var xr17: Float;
                                        xr17 = relativeTo58.xr;
                                        var var1809: Float;
                                        var1809 = (cx33 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = frontArea3.relativeTo;
                                        var1802 = var1809 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx7: Int;
                                    entityCx7 = entity.cx;
                                    var entityCx8: Float;
                                    entityCx8 = entity.cx;
                                    var entityXr4: Float;
                                    entityXr4 = entity.xr;
                                    var var1820: Float;
                                    var1820 = (entityCx8 + entity.xr) * 24.0;
                                    var entityRadius4: Float;
                                    entityRadius4 = entity.radius;
                                    var var1822: Float;
                                    var1822 = var1820 + entity.radius;
                                    var widPx17: Float;
                                    widPx17 = frontArea3.widPx;
                                    var1827 = var1802 < var1822 + frontArea3.widPx * 0.5;
                                } else {
                                    var1827 = false;
                                }
                                var var1882: Bool;
                                if (var1827) {
                                    var var1829: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var1829 = frontArea3.y;
                                    } else {
                                        var relativeTo60: Entity;
                                        relativeTo60 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = frontArea3.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo61.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo61.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo61.yr;
                                            var var1845: Float;
                                            var1845 = (cy45 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = frontArea3.relativeTo;
                                            var1829 = var1845 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = frontArea3.relativeTo;
                                            var cy46: Int;
                                            cy46 = relativeTo63.cy;
                                            var cy47: Float;
                                            cy47 = relativeTo63.cy;
                                            var yr24: Float;
                                            yr24 = relativeTo63.yr;
                                            var var1858: Float;
                                            var1858 = (cy47 + relativeTo63.yr) * 24.0;
                                            var hei14: Float;
                                            hei14 = relativeTo63.hei;
                                            var1829 = var1858 - relativeTo63.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy5: Int;
                                    entityCy5 = entity.cy;
                                    var entityCy6: Float;
                                    entityCy6 = entity.cy;
                                    var entityYr3: Float;
                                    entityYr3 = entity.yr;
                                    var var1869: Float;
                                    var1869 = (entityCy6 + entity.yr) * 24.0;
                                    var entityHei5: Float;
                                    entityHei5 = entity.hei;
                                    var var1873: Float;
                                    var1873 = var1869 - entity.hei * 0.5;
                                    var entityHei6: Float;
                                    entityHei6 = entity.hei;
                                    var var1877: Float;
                                    var1877 = var1873 - entity.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = frontArea3.heiPx;
                                    var1882 = var1829 >= var1877 - frontArea3.heiPx * 0.5;
                                } else {
                                    var1882 = false;
                                }
                                if (var1882) {
                                    var var1884: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var1884 = frontArea3.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = frontArea3.relativeTo;
                                            var cy48: Int;
                                            cy48 = relativeTo65.cy;
                                            var cy49: Float;
                                            cy49 = relativeTo65.cy;
                                            var yr25: Float;
                                            yr25 = relativeTo65.yr;
                                            var var1900: Float;
                                            var1900 = (cy49 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = frontArea3.relativeTo;
                                            var1884 = var1900 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = frontArea3.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo67.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo67.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo67.yr;
                                            var var1913: Float;
                                            var1913 = (cy51 + relativeTo67.yr) * 24.0;
                                            var hei15: Float;
                                            hei15 = relativeTo67.hei;
                                            var1884 = var1913 - relativeTo67.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy7: Int;
                                    entityCy7 = entity.cy;
                                    var entityCy8: Float;
                                    entityCy8 = entity.cy;
                                    var entityYr4: Float;
                                    entityYr4 = entity.yr;
                                    var var1924: Float;
                                    var1924 = (entityCy8 + entity.yr) * 24.0;
                                    var entityHei7: Float;
                                    entityHei7 = entity.hei;
                                    var var1928: Float;
                                    var1928 = var1924 - entity.hei * 0.5;
                                    var entityHei8: Float;
                                    entityHei8 = entity.hei;
                                    var var1932: Float;
                                    var1932 = var1928 + entity.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = frontArea3.heiPx;
                                    var1585 = var1884 < var1932 + frontArea3.heiPx * 0.5;
                                } else {
                                    var1585 = false;
                                }
                            }
                        } else {
                            if (frontArea3.isCircle) {
                                var var1942: Float;
                                if (frontArea3.relativeTo == null) {
                                    var1942 = frontArea3.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = frontArea3.relativeTo;
                                    var cx34: Int;
                                    cx34 = relativeTo68.cx;
                                    var cx35: Float;
                                    cx35 = relativeTo68.cx;
                                    var xr18: Float;
                                    xr18 = relativeTo68.xr;
                                    var var1947: Float;
                                    var1947 = cx35 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = frontArea3.relativeTo;
                                    var1942 = var1947 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var var1958: Float;
                                if (frontArea3.relativeTo == null) {
                                    var1958 = frontArea3.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = frontArea3.relativeTo;
                                    if (frontArea3.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = frontArea3.relativeTo;
                                        var cy52: Int;
                                        cy52 = relativeTo71.cy;
                                        var cy53: Float;
                                        cy53 = relativeTo71.cy;
                                        var yr27: Float;
                                        yr27 = relativeTo71.yr;
                                        var var1972: Float;
                                        var1972 = cy53 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = frontArea3.relativeTo;
                                        var1958 = var1972 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = frontArea3.relativeTo;
                                        var cy54: Int;
                                        cy54 = relativeTo73.cy;
                                        var cy55: Float;
                                        cy55 = relativeTo73.cy;
                                        var yr28: Float;
                                        yr28 = relativeTo73.yr;
                                        var var1986: Float;
                                        var1986 = cy55 + relativeTo73.yr;
                                        var hei16: Float;
                                        hei16 = relativeTo73.hei;
                                        var1958 = var1986 * 24.0 - relativeTo73.hei * 0.5 + frontArea3.y;
                                    }
                                }
                                var entityCx9: Int;
                                entityCx9 = entity.cx;
                                var entityCx10: Float;
                                entityCx10 = entity.cx;
                                var entityXr5: Float;
                                entityXr5 = entity.xr;
                                var var2000: Float;
                                var2000 = (entityCx10 + entity.xr) * 24.0;
                                var entityCy9: Int;
                                entityCy9 = entity.cy;
                                var entityCy10: Float;
                                entityCy10 = entity.cy;
                                var entityYr5: Float;
                                entityYr5 = entity.yr;
                                var var2006: Float;
                                var2006 = (entityCy10 + entity.yr) * 24.0;
                                var entityHei9: Float;
                                entityHei9 = entity.hei;
                                var var2010: Float;
                                var2010 = var2006 - entity.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = frontArea3.widPx;
                                var var2024: Float;
                                var2024 = frontArea3.widPx / 24.0 * 24.0 * 0.5;
                                var entityRadius5: Float;
                                entityRadius5 = entity.radius;
                                var var2026: Float;
                                var2026 = var2024 + entity.radius;
                                var widPx19: Float;
                                widPx19 = frontArea3.widPx;
                                var var2029: Float;
                                var2029 = frontArea3.widPx / 24.0;
                                var entityRadius6: Float;
                                entityRadius6 = entity.radius;
                                var1585 = (var1942 - var2000) * (var1942 - var2000) + (var1958 - var2010) * (var1958 - var2010) <= var2026 * (var2029 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var var2040: Float;
                                if (frontArea3.relativeTo == null) {
                                    var2040 = frontArea3.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = frontArea3.relativeTo;
                                    var cx36: Int;
                                    cx36 = relativeTo74.cx;
                                    var cx37: Float;
                                    cx37 = relativeTo74.cx;
                                    var xr19: Float;
                                    xr19 = relativeTo74.xr;
                                    var var2045: Float;
                                    var2045 = cx37 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = frontArea3.relativeTo;
                                    var2040 = var2045 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                var entityCx11: Int;
                                entityCx11 = entity.cx;
                                var entityCx12: Float;
                                entityCx12 = entity.cx;
                                var entityXr6: Float;
                                entityXr6 = entity.xr;
                                var var2059: Float;
                                var2059 = (entityCx12 + entity.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = frontArea3.widPx;
                                var var2063: Float;
                                var2063 = var2040 - frontArea3.widPx * 0.5;
                                var entityRadius7: Float;
                                entityRadius7 = entity.radius;
                                var var2098: Bool;
                                if (var2059 >= var2063 - entity.radius * 0.75) {
                                    var var2070: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var2070 = frontArea3.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = frontArea3.relativeTo;
                                        var cx38: Int;
                                        cx38 = relativeTo76.cx;
                                        var cx39: Float;
                                        cx39 = relativeTo76.cx;
                                        var xr20: Float;
                                        xr20 = relativeTo76.xr;
                                        var var2075: Float;
                                        var2075 = cx39 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = frontArea3.relativeTo;
                                        var2070 = var2075 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    var entityCx13: Int;
                                    entityCx13 = entity.cx;
                                    var entityCx14: Float;
                                    entityCx14 = entity.cx;
                                    var entityXr7: Float;
                                    entityXr7 = entity.xr;
                                    var var2087: Float;
                                    var2087 = entityCx14 + entity.xr;
                                    var widPx21: Float;
                                    widPx21 = frontArea3.widPx;
                                    var var2093: Float;
                                    var2093 = var2070 + frontArea3.widPx * 0.5;
                                    var entityRadius8: Float;
                                    entityRadius8 = entity.radius;
                                    var2098 = var2087 * 24.0 < var2093 + entity.radius * 0.75;
                                } else {
                                    var2098 = false;
                                }
                                var var2156: Bool;
                                if (var2098) {
                                    var var2101: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var2101 = frontArea3.y;
                                    } else {
                                        var relativeTo78: Entity;
                                        relativeTo78 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = frontArea3.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo79.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo79.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo79.yr;
                                            var var2115: Float;
                                            var2115 = cy57 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = frontArea3.relativeTo;
                                            var2101 = var2115 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = frontArea3.relativeTo;
                                            var cy58: Int;
                                            cy58 = relativeTo81.cy;
                                            var cy59: Float;
                                            cy59 = relativeTo81.cy;
                                            var yr30: Float;
                                            yr30 = relativeTo81.yr;
                                            var var2129: Float;
                                            var2129 = cy59 + relativeTo81.yr;
                                            var hei17: Float;
                                            hei17 = relativeTo81.hei;
                                            var2101 = var2129 * 24.0 - relativeTo81.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy11: Int;
                                    entityCy11 = entity.cy;
                                    var entityCy12: Float;
                                    entityCy12 = entity.cy;
                                    var entityYr6: Float;
                                    entityYr6 = entity.yr;
                                    var var2143: Float;
                                    var2143 = (entityCy12 + entity.yr) * 24.0;
                                    var entityHei10: Float;
                                    entityHei10 = entity.hei;
                                    var var2147: Float;
                                    var2147 = var2143 - entity.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = frontArea3.heiPx;
                                    var var2151: Float;
                                    var2151 = var2101 - frontArea3.heiPx * 0.5;
                                    var entityRadius9: Float;
                                    entityRadius9 = entity.radius;
                                    var2156 = var2147 >= var2151 - entity.radius * 0.75;
                                } else {
                                    var2156 = false;
                                }
                                if (var2156) {
                                    var var2159: Float;
                                    if (frontArea3.relativeTo == null) {
                                        var2159 = frontArea3.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = frontArea3.relativeTo;
                                            var cy60: Int;
                                            cy60 = relativeTo83.cy;
                                            var cy61: Float;
                                            cy61 = relativeTo83.cy;
                                            var yr31: Float;
                                            yr31 = relativeTo83.yr;
                                            var var2173: Float;
                                            var2173 = cy61 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = frontArea3.relativeTo;
                                            var2159 = var2173 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = frontArea3.relativeTo;
                                            var cy62: Int;
                                            cy62 = relativeTo85.cy;
                                            var cy63: Float;
                                            cy63 = relativeTo85.cy;
                                            var yr32: Float;
                                            yr32 = relativeTo85.yr;
                                            var var2187: Float;
                                            var2187 = cy63 + relativeTo85.yr;
                                            var hei18: Float;
                                            hei18 = relativeTo85.hei;
                                            var2159 = var2187 * 24.0 - relativeTo85.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    var entityCy13: Int;
                                    entityCy13 = entity.cy;
                                    var entityCy14: Float;
                                    entityCy14 = entity.cy;
                                    var entityYr7: Float;
                                    entityYr7 = entity.yr;
                                    var var2201: Float;
                                    var2201 = (entityCy14 + entity.yr) * 24.0;
                                    var entityHei11: Float;
                                    entityHei11 = entity.hei;
                                    var var2205: Float;
                                    var2205 = var2201 - entity.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = frontArea3.heiPx;
                                    var var2209: Float;
                                    var2209 = var2159 + frontArea3.heiPx * 0.5;
                                    var entityRadius10: Float;
                                    entityRadius10 = entity.radius;
                                    var1585 = var2205 < var2209 + entity.radius * 0.75;
                                } else {
                                    var1585 = false;
                                }
                            }
                        }
                    } else {
                        var1585 = false;
                    }
                    if (var1585) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
            this.dashingF -= 1.0;
            if (this.owner.moveBlocked()) {
                this.cancelDash();
            }
            if (this.dashingF <= 0.0) {
                this.cancelDash();
                if (!this.owner.isChargingSkill()) {
                    this.owner.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public override function onShieldHolding(ratio: Float): Void {
        if (this.item.hasAffix("ChargedDash") && !this.hasDashCharged) {
            this.owner._level.fx.chargeCaster(this.owner, ratio, 16411901);
            if (ratio >= 1.0) {
                this.hasDashCharged = true;
                this.dashMul = cast((cast Data.affix.byId.get("ChargedDash") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier, Float);
                this.fxColor = 16411901;
                var owner3: en.Hero;
                var owner3 = this.owner;
                var owner2: en.Hero;
                var owner2 = this.owner;
                this.owner._level.fx.radiusFlask((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 16411901);
            }
        }
    }

    public override function onShieldReleased(): Void {
        if (this.hasDashCharged) {
            super.startParry();
        }
    }
}
