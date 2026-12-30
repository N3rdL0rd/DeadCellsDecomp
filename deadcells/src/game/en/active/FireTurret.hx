// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class FireTurret extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.FireTurret {
        var e: en.active.FireTurret = new en.active.FireTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    @:s public var rangeCase: Int;
    @:s public var leftMax: Int;
    @:s public var rightMax: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
    }

    @:generated public static var __eclids: Array<Int> = [64149, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretFlame", 0.5, 0.5, null, null, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int((cast 11) * 0.5);
        super.clearActiveCells();
        var var12: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var12) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var var8: tool.Team.TeamMobIterator;
        if (this._team == null) {
            var8 = null;
        } else {
            var var68: tool.Team = this._team;
            var8 = var68.opponentMobsIterator.reset(var68);
        }
        while (var8.team.opposingTeams != null && var8.teamIdx < var8.team.opposingTeams.length && var8.team.opposingTeams[var8.teamIdx] != null && var8.memberIdx < var8.team.opposingTeams[var8.teamIdx].asMobs.length) {
            var e: en.Mob;
            e = var8.next();
            var exists2: Bool;
            exists2 = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
            var var133: Bool;
            if (exists2 && e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                var var104:Bool = false;
                var var13:Null<Int> = null;
                var roundtripReceiver:Entity = this;
                var var20: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var var18: LevelMap = (this._level == null ? null : this._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var18.wid && eCy >= 0 && eCy < var18.hei) {
                        var20 = var18.collisions[eCx + eCy * var18.wid] & 1 != 0;
                    } else {
                        var20 = true;
                    }
                } else {
                    var20 = false;
                }
                if (var20) {
                    var var123: Int;
                    var123 = e.cx - 1;
                    var133 = super.sightCheckCase(var123, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx2: Float;
                    cx2 = this.cx;
                    var var140: Int;
                    var140 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    var cy4: Float;
                    cy4 = this.cy;
                    var var145: Float;
                    var145 = (cy4 + this.yr) * 24.0;
                    var var151: Int;
                    var151 = Std.int((var145 - this.hei * 0.5) / 24.0);
                    var eCx4: Float;
                    eCx4 = e.cx;
                    var var160: Int;
                    var160 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                    var eCy4: Float;
                    eCy4 = e.cy;
                    var var165: Float;
                    var165 = (eCy4 + e.yr) * 24.0;
                    var var171: Int;
                    var171 = Std.int((var165 - e.hei * 0.5) / 24.0);
                    if (var13 != null) {
                        var var172: Int;
                        var172 = var140;
                        var var35: Int;
                        var35 = var151;
                        var var36: Int;
                        var36 = var160;
                        var var37: Int;
                        var37 = var171;
                        var var174: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var22: LevelMap;
                        var var43: Bool;
                        if (!(var140 >= 0 && var140 < var174.wid && var151 >= 0 && var151 < var174.hei) || (var140 >= 0 && var140 < var174.wid && var151 >= 0 && var151 < var174.hei ? var174.collisions[var140 + var151 * var174.wid] & 1 != 0 : true) && var174.collisions[var140 + var151 * var174.wid] & 4 == 0) {
                            if (var104) {
                                if ((this : Entity)._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = (this : Entity)._level.map;
                                }
                                if (var140 >= 0 && var140 < var22.wid && var151 >= 0 && var151 < var22.hei) {
                                    if (var22.collisions[var140 + var151 * var22.wid] & 8 != 0) {
                                        if (var22.hasColl(var140, var151 + 1)) {
                                            var roundtripIndex = var151 - 1;
                                            var43 = var140 >= 0 && var140 < var22.wid && roundtripIndex >= 0 && roundtripIndex < var22.hei && var22.collisions[var140 + (roundtripIndex) * var22.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                        var var45: Bool;
                        if (!var43) {
                            var var260: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var262: Int;
                            var262 = cast(var13, Int);
                            var var265: Int;
                            var265 = var140 + var151 * var260.wid;
                            if (var265 >= var260.fastSpots.length) {
                                var45 = false;
                            } else {
                                var var46: SpotFlags;
                                var46 = var260.fastSpots[var265];
                                if (var46 != null && (var262 > 31 ? var46.high : var46.low) & 1 << var262 != 0) { var45 = true; } else { var45 = false; }
                            }
                        } else {
                            var45 = true;
                        }
                        var var389: Bool;
                        if (var45) {
                            var var279: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var41: LevelMap;
                            var var47: Bool;
                            if (!(var160 >= 0 && var160 < var279.wid && var171 >= 0 && var171 < var279.hei) || (var160 >= 0 && var160 < var279.wid && var171 >= 0 && var171 < var279.hei ? var279.collisions[var160 + var171 * var279.wid] & 1 != 0 : true) && var279.collisions[var160 + var171 * var279.wid] & 4 == 0) {
                                if (var104) {
                                    if ((this : Entity)._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = (this : Entity)._level.map;
                                    }
                                    if (var160 >= 0 && var160 < var41.wid && var171 >= 0 && var171 < var41.hei) {
                                        if (var41.collisions[var160 + var171 * var41.wid] & 8 != 0) {
                                            if (var41.hasColl(var160, var171 + 1)) {
                                                var roundtripIndex = var171 - 1;
                                                var47 = var160 >= 0 && var160 < var41.wid && roundtripIndex >= 0 && roundtripIndex < var41.hei && var41.collisions[var160 + (roundtripIndex) * var41.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = true;
                            }
                            var var48: Bool;
                            if (!var47) {
                                var var370: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var var372: Int;
                                var372 = cast(var13, Int);
                                var var375: Int;
                                var375 = var160 + var171 * var370.wid;
                                if (var375 >= var370.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    var var380: SpotFlags;
                                    var380 = var370.fastSpots[var375];
                                    if (var380 != null && (var372 > 31 ? var380.high : var380.low) & 1 << var372 != 0) { var48 = true; } else { var48 = false; }
                                }
                            } else {
                                var48 = true;
                            }
                            var389 = !var48;
                        } else {
                            var389 = true;
                        }
                        if (var389) {
                            var133 = false;
                        } else {
                            var var392: Int;
                            var392 = var171 - var151;
                            var var393: Int;
                            var393 = var160 - var140;
                            var var395: Int;
                            var395 = (var392 < 0 ? -var392 : var392);
                            var var397: Int;
                            var397 = (var393 < 0 ? -var393 : var393);
                            var var398: Bool;
                            var398 = var395 > var397;
                            if (var398) {
                                var172 = var151;
                                var35 = var140;
                                var36 = var171;
                                var37 = var160;
                            }
                            if (var36 < var172) {
                                var var399: Int;
                                var399 = var172;
                                var172 = var36;
                                var36 = var399;
                                var var400: Int;
                                var400 = var35;
                                var35 = var37;
                                var37 = var400;
                            }
                            var var401: Int;
                            var401 = var36 - var172;
                            var var402: Int;
                            var402 = var37 - var35;
                            var var404: Int;
                            var var404T: Int = (var402 < 0 ? -var402 : var402);
                            var404 = Math.floor(var404T);
                            var var408: Int;
                            var408 = Math.floor(var401 / 2.0);
                            var var52: Int;
                            var52 = var35;
                            var var53: Int;
                            var53 = (var35 < var37 ? 1 : -1);
                            var var409: Bool;
                            var409 = true;
                            if (var398) {
                                for (var410 in var172...(var36 + 1)) {
                                    var var412: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var445: LevelMap;
                                    var var61: Bool;
                                    if (!(var52 >= 0 && var52 < var412.wid && var410 >= 0 && var410 < var412.hei) || (var52 >= 0 && var52 < var412.wid && var410 >= 0 && var410 < var412.hei ? var412.collisions[var52 + var410 * var412.wid] & 1 != 0 : true) && var412.collisions[var52 + var410 * var412.wid] & 4 == 0) {
                                        if (var104) {
                                            if (roundtripReceiver._level == null) {
                                                var445 = null;
                                            } else {
                                                var445 = roundtripReceiver._level.map;
                                            }
                                            if (var52 >= 0 && var52 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                                if (var445.collisions[var52 + var410 * var445.wid] & 8 != 0) {
                                                    if (var445.hasColl(var52, var410 + 1)) {
                                                        var roundtripIndex = var410 - 1;
                                                        var61 = var52 >= 0 && var52 < var445.wid && roundtripIndex >= 0 && roundtripIndex < var445.hei && var445.collisions[var52 + (roundtripIndex) * var445.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                    var var63: Bool;
                                    if (!var61) {
                                        var var499: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                        var var501: Int;
                                        var501 = cast(var13, Int);
                                        var var504: Int;
                                        var504 = var52 + var410 * var499.wid;
                                        if (var504 >= var499.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            var var509: SpotFlags;
                                            var509 = var499.fastSpots[var504];
                                            if (var509 != null && (var501 > 31 ? var509.high : var509.low) & 1 << var501 != 0) { var63 = true; } else { var63 = false; }
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                    if (!var63) {
                                        var409 = false;
                                        break;
                                    }
                                    var var519: Int;
                                    var519 = var408 - var404;
                                    var408 = var519;
                                    if (var519 < 0) {
                                        var52 += var53;
                                        var408 += var401;
                                    }
                                }
                            } else {
                                for (var526 in var172...(var36 + 1)) {
                                    var var528: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var564: LevelMap;
                                    var var619: Bool;
                                    if (!(var526 >= 0 && var526 < var528.wid && var52 >= 0 && var52 < var528.hei) || (var526 >= 0 && var526 < var528.wid && var52 >= 0 && var52 < var528.hei ? var528.collisions[var526 + var52 * var528.wid] & 1 != 0 : true) && var528.collisions[var526 + var52 * var528.wid] & 4 == 0) {
                                        if (var104) {
                                            if (roundtripReceiver._level == null) {
                                                var564 = null;
                                            } else {
                                                var564 = roundtripReceiver._level.map;
                                            }
                                            if (var526 >= 0 && var526 < var564.wid && var52 >= 0 && var52 < var564.hei) {
                                                if (var564.collisions[var526 + var52 * var564.wid] & 8 != 0) {
                                                    if (var564.hasColl(var526, var52 + 1)) {
                                                        var roundtripIndex = var52 - 1;
                                                        var619 = var526 >= 0 && var526 < var564.wid && roundtripIndex >= 0 && roundtripIndex < var564.hei && var564.collisions[var526 + (roundtripIndex) * var564.wid] & 512 != 0;
                                                    } else {
                                                        var619 = true;
                                                    }
                                                } else {
                                                    var619 = false;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = false;
                                        }
                                    } else {
                                        var619 = true;
                                    }
                                    var var629: Bool;
                                    if (!var619) {
                                        var var621: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                        var var623: Int;
                                        var623 = cast(var13, Int);
                                        var var626: Int;
                                        var626 = var526 + var52 * var621.wid;
                                        if (var626 >= var621.fastSpots.length) {
                                            var629 = false;
                                        } else {
                                            var var632: SpotFlags;
                                            var632 = var621.fastSpots[var626];
                                            if (var632 != null && (var623 > 31 ? var632.high : var632.low) & 1 << var623 != 0) { var629 = true; } else { var629 = false; }
                                        }
                                    } else {
                                        var629 = true;
                                    }
                                    if (!var629) {
                                        var409 = false;
                                        break;
                                    }
                                    var var642: Int;
                                    var642 = var408 - var404;
                                    var408 = var642;
                                    if (var642 < 0) {
                                        var52 += var53;
                                        var408 += var401;
                                    }
                                }
                            }
                            var133 = var409;
                        }
                    } else {
                        var var646: Int;
                        var646 = var140;
                        var var647: Int;
                        var647 = var151;
                        var var648: Int;
                        var648 = var160;
                        var var649: Int;
                        var649 = var171;
                        var var64: ((Int, Int) -> Bool) = (var104 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(var64(var140, var151) && var64(var160, var171))) {
                            var133 = false;
                        } else {
                            var var653: Int;
                            var653 = var171 - var151;
                            var var654: Int;
                            var654 = var160 - var140;
                            var var656: Int;
                            var656 = (var653 < 0 ? -var653 : var653);
                            var var658: Int;
                            var658 = (var654 < 0 ? -var654 : var654);
                            var var659: Bool;
                            var659 = var656 > var658;
                            if (var659) {
                                var646 = var151;
                                var647 = var140;
                                var648 = var171;
                                var649 = var160;
                            }
                            if (var648 < var646) {
                                var var660: Int;
                                var660 = var646;
                                var646 = var648;
                                var648 = var660;
                                var var661: Int;
                                var661 = var647;
                                var647 = var649;
                                var649 = var661;
                            }
                            var var662: Int;
                            var662 = var648 - var646;
                            var var663: Int;
                            var663 = var649 - var647;
                            var var667: Int;
                            var var667T: Int = (var663 < 0 ? -var663 : var663);
                            var667 = Math.floor(var667T);
                            var var671: Int;
                            var671 = Math.floor(var662 / 2.0);
                            var var672: Int;
                            var672 = var647;
                            var var673: Int;
                            var673 = (var647 < var649 ? 1 : -1);
                            var var674: Bool;
                            var674 = true;
                            if (var659) {
                                for (var678 in var646...(var648 + 1)) {
                                    if (!var64(var672, var678)) {
                                        var674 = false;
                                        break;
                                    }
                                    var var681: Int;
                                    var681 = var671 - var667;
                                    var671 = var681;
                                    if (var681 < 0) {
                                        var672 += var673;
                                        var671 += var662;
                                    }
                                }
                            } else {
                                for (var688 in var646...(var648 + 1)) {
                                    if (!var64(var688, var672)) {
                                        var674 = false;
                                        break;
                                    }
                                    var var691: Int;
                                    var691 = var671 - var667;
                                    var671 = var691;
                                    if (var691 < 0) {
                                        var672 += var673;
                                        var671 += var662;
                                    }
                                }
                            }
                            var133 = var674;
                        }
                    }
                }
            } else {
                var133 = false;
            }
            if (var133) {
                return e;
            }
        }
        return null;
    }

    public function getVictims(): Array<Entity> {
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterUntargetables();
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, (null : Null<Int>));
        t.filterGlobalShieldeds();
        var var8: Array<Entity> = ([] : Array<Entity>);
        for (var15 in t.currents) {
            if (!var15.out) {
                var8.push(var15.e);
            }
        }
        return var8;
    }

    public function isFiring(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.fastCheck.exists(-1900019712);
        }
        return false;
    }

    public override function shoot(e: Entity): Void {
        super.shoot(e);
        if (!this.isFiring()) {
            var audioRecv1 = this._level.lAudio;
            var loader1: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv1.playEventAt((cast loader1.loadCache("sfx/active/active_turret_fire.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var e1: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/active/fire_spell2_loop.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
            e1.holdWhile(this.isFiring, true, 0.2, null);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1900019712, 0.6 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1900019712)) {
            if (this.spr.groupName == "turretFlame") {
                var spr2: HSprite;
                spr2 = this.spr;
                                spr2.set(null, "turretFlameOn");
            }
            var spr3: HSprite = this.spr;
            var var121: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.x = var121;
        } else {
            if (this.spr.groupName == "turretFlameOn") {
                var spr4: HSprite;
                spr4 = this.spr;
                                spr4.set(null, "turretFlame");
            }
        }
        if (this.cd.fastCheck.exists(-1900019712) && !this.cd._hasSetF(-1885339648, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY2: Float = this.get_shootY();
            var var249: Float = this.leftMax - this.cx;
            fx2.fireThrow(shootX, shootY2, -1, (var249 < 0.0 ? -var249 : var249) * 24.0, this);
            var fx3: Fx = this._level.fx;
            var shootX2: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var var258: Float = this.rightMax - this.cx;
            fx3.fireThrow(shootX2, shootY, 1, (var258 < 0.0 ? -var258 : var258) * 24.0, this);
        }
    }

    public function updateBounds(): Void {
        this.rightMax = this.cx;
        while (true) {
            var var5: Float = this.cx - this.rightMax;
            var var36: Bool;
            if ((var5 < 0.0 ? -var5 : var5) <= (this.rangeCase : Float)) {
                var var8: LevelMap;
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                var var23: Int = this.rightMax + 1;
                var cy2: Int = this.cy;
                var36 = !var8.hasColl(var23, cy2);
            } else {
                var36 = false;
            }
            if (!var36) {
                break;
            }
            this.rightMax++;
        }
        this.leftMax = this.cx;
        while (true) {
            var var44: Float = this.cx - this.leftMax;
            var var73: Bool;
            if ((var44 < 0.0 ? -var44 : var44) <= (this.rangeCase : Float)) {
                var var50: LevelMap;
                if (this._level == null) {
                    var50 = null;
                } else {
                    var50 = this._level.map;
                }
                var var54: Int = this.leftMax - 1;
                var cy3: Int = this.cy;
                var73 = !var50.hasColl(var54, cy3);
            } else {
                var73 = false;
            }
            if (!var73) {
                break;
            }
            this.leftMax--;
        }
    }

    public override function deploy(): Void {
        super.deploy();
        this.updateBounds();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1900019712) && !this.cd._hasSetF(1463812096, 0.3 * this.cd.baseFps, false)) {
            if (this.affects[37].length <= 0) {
                for (d in 2...Std.int(this.rangeCase + 1)) {
                    var var21: pr.Level = this._level;
                    var var84: Int = this.cx - d;
                    var cy2: Int = this.cy;
                    var var87: Float = 0.8 + Math.random() * 0.30000000000000004;
                    var var24: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        var24 = null;
                    } else {
                        var item3: tool.InventItem = this.item;
                        if (item3._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind2: tool.InventItemKind = item3.kind;
                            var var31: String;
                            switch (kind2) {
                                case Weapon(enumParam263):
                                    var31 = enumParam263;
                                case Active(enumParam264):
                                    var31 = enumParam264;
                                case Talisman(enumParam265):
                                    var31 = enumParam265;
                                case BagItem(enumParam266):
                                    var31 = enumParam266;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam267):
                                    var31 = enumParam267;
                                case PreciousLoot(enumParam268):
                                    var31 = enumParam268;
                                case Meta(enumParam269):
                                    var31 = enumParam269;
                                case Perk(enumParam270):
                                    var31 = enumParam270;
                                case Skin(enumParam271):
                                    var31 = enumParam271;
                                case Head(enumParam272):
                                    var31 = enumParam272;
                                case Aspect(enumParam273):
                                    var31 = enumParam273;
                                case BossRushStatueUnlock(enumParam274):
                                    var31 = enumParam274;
                            }
                            item3._itemData = dataItem.byId.get(var31);
                        }
                        var24 = (cast item3._itemData);
                    }
                    var var10: Float = var87 * cast(var24.props.aoeDuration, Float);
                    var var35: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        var35 = null;
                    } else {
                        var item4: tool.InventItem = this.item;
                        if (item4._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = item4.kind;
                            var var31: String;
                            switch (kind3) {
                                case Weapon(enumParam275):
                                    var31 = enumParam275;
                                case Active(enumParam276):
                                    var31 = enumParam276;
                                case Talisman(enumParam277):
                                    var31 = enumParam277;
                                case BagItem(enumParam278):
                                    var31 = enumParam278;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam279):
                                    var31 = enumParam279;
                                case PreciousLoot(enumParam280):
                                    var31 = enumParam280;
                                case Meta(enumParam281):
                                    var31 = enumParam281;
                                case Perk(enumParam282):
                                    var31 = enumParam282;
                                case Skin(enumParam283):
                                    var31 = enumParam283;
                                case Head(enumParam284):
                                    var31 = enumParam284;
                                case Aspect(enumParam285):
                                    var31 = enumParam285;
                                case BossRushStatueUnlock(enumParam286):
                                    var31 = enumParam286;
                            }
                            item4._itemData = dataItem2.byId.get(var31);
                        }
                        var35 = (cast item4._itemData);
                    }
                    var propsDuration: Null<Float> = var35.props.duration;
                    var var36: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        var36 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = item5.kind;
                            var var31: String;
                            switch (kind4) {
                                case Weapon(enumParam287):
                                    var31 = enumParam287;
                                case Active(enumParam288):
                                    var31 = enumParam288;
                                case Talisman(enumParam289):
                                    var31 = enumParam289;
                                case BagItem(enumParam290):
                                    var31 = enumParam290;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam291):
                                    var31 = enumParam291;
                                case PreciousLoot(enumParam292):
                                    var31 = enumParam292;
                                case Meta(enumParam293):
                                    var31 = enumParam293;
                                case Perk(enumParam294):
                                    var31 = enumParam294;
                                case Skin(enumParam295):
                                    var31 = enumParam295;
                                case Head(enumParam296):
                                    var31 = enumParam296;
                                case Aspect(enumParam297):
                                    var31 = enumParam297;
                                case BossRushStatueUnlock(enumParam298):
                                    var31 = enumParam298;
                            }
                            item5._itemData = dataItem3.byId.get(var31);
                        }
                        var36 = (cast item5._itemData);
                    }
                    var21.addAreaAffectS(var84, cy2, var10, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(var36.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), null);
                }
                for (e in this.getVictims()) {
                    e.addAllAffixesFrom(this.item);
                    var parent2: en.Hero = (cast this.parent : en.Hero);
                    var item6: tool.InventItem = this.item;
                    var var173: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        var173 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind5: tool.InventItemKind = item7.kind;
                            var var31: String;
                            switch (kind5) {
                                case Weapon(enumParam299):
                                    var31 = enumParam299;
                                case Active(enumParam300):
                                    var31 = enumParam300;
                                case Talisman(enumParam301):
                                    var31 = enumParam301;
                                case BagItem(enumParam302):
                                    var31 = enumParam302;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam303):
                                    var31 = enumParam303;
                                case PreciousLoot(enumParam304):
                                    var31 = enumParam304;
                                case Meta(enumParam305):
                                    var31 = enumParam305;
                                case Perk(enumParam306):
                                    var31 = enumParam306;
                                case Skin(enumParam307):
                                    var31 = enumParam307;
                                case Head(enumParam308):
                                    var31 = enumParam308;
                                case Aspect(enumParam309):
                                    var31 = enumParam309;
                                case BossRushStatueUnlock(enumParam310):
                                    var31 = enumParam310;
                            }
                            item7._itemData = dataItem4.byId.get(var31);
                        }
                        var173 = (cast item7._itemData);
                    }
                    var dotDmg: Float = parent2.getDoTValue(item6, var173.props.dps, e, null);
                    var var199: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        var199 = null;
                    } else {
                        var item8: tool.InventItem = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item8.kind;
                            var var31: String;
                            switch (kind6) {
                                case Weapon(enumParam311):
                                    var31 = enumParam311;
                                case Active(enumParam312):
                                    var31 = enumParam312;
                                case Talisman(enumParam313):
                                    var31 = enumParam313;
                                case BagItem(enumParam314):
                                    var31 = enumParam314;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam315):
                                    var31 = enumParam315;
                                case PreciousLoot(enumParam316):
                                    var31 = enumParam316;
                                case Meta(enumParam317):
                                    var31 = enumParam317;
                                case Perk(enumParam318):
                                    var31 = enumParam318;
                                case Skin(enumParam319):
                                    var31 = enumParam319;
                                case Head(enumParam320):
                                    var31 = enumParam320;
                                case Aspect(enumParam321):
                                    var31 = enumParam321;
                                case BossRushStatueUnlock(enumParam322):
                                    var31 = enumParam322;
                            }
                            item8._itemData = dataItem5.byId.get(var31);
                        }
                        var199 = (cast item8._itemData);
                    }
                    e.setAffectS(88, cast(var199.props.duration, Float), dotDmg, null);
                }
            }
        }
        if (!this.cd._hasSetS(-1883242496, 0.33, false)) {
            this.updateBounds();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.FireTurret.__eclids;
    }
}
