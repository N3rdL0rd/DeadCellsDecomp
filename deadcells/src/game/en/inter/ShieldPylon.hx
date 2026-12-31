// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class ShieldPylon extends en.Interactive {
    public static function countFor(e: Entity): Int {
        if (e.life <= 0 || e.destroyed) {
            return 0;
        }
        var n: Int = 0;
        var shieldPylons: Array<en.inter.ShieldPylon> = cast e._level.entitiesByClass.get(55878);
        for (se in shieldPylons) {
            if (se.life > 0 && !se.destroyed && se.parent == e) {
                n++;
            }
        }
        return n;
    }

    public static var __eclids: Array<Int> = [55878, 47977, 38538];

    @:s public var shieldTarget: Entity;
    @:s public var color: Int = 2415519;

    public function new(lvl: pr.Level, x: Int, y: Int, t: Entity) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = 12.0;
        super.initLife(100.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.onScreenPadding = 200;
        this.bumpResistance = 1.0;
        super.disableAllPhysics(true);
        this.parent = t;
        this.shieldTarget = t;
        var la: level.LevelAudio = this._level.lAudio;
        la.playEventAt(hxd.Res.sfx.inter.crystal_trap_open, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.heroRespawnArrival((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
        this.colLayer = 1073741824;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        super.enableBar(this.color, false);
        this.colLayer = 1073741824;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16777215, cast 1, 0.25);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("recentPylonHit", 0.1 * this.cd.baseFps, false);
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.glass_break, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.brokenGlass(super.get_headX(), super.get_headY());
        this.onPyloneDestroyed();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.75;
        var spr2: HSprite = this.spr;
        var x1: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr2.x = x1;
        var spr3: HSprite = this.spr;
        var y1: Float = spr3.y + Math.sin(pr.Game.ME.ftime * 0.041) * 4.0;
        spr3.y = y1;
        if (this.cd.has("recentPylonHit")) {
            var spr4: HSprite = this.spr;
            var x2: Float = spr4.x + (2.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd._getRatio(this.cd.key("recentPylonHit"));
            spr4.x = x2;
            var spr5: HSprite = this.spr;
            var y2: Float = spr5.y + (2.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd._getRatio(this.cd.key("recentPylonHit"));
            spr5.y = y2;
        }
        if (!this.cd.hasSetS("shieldFx", 0.03, false)) {
            this._level.fx.groundLightBeam((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, (this.cd.has("recentPylonHit") ? 16711680 : this.color));
            this._level.fx.subTeleporter((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), (this.cd.has("recentPylonHit") ? 16711680 : this.color));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var shieldTarget2: Entity = this.shieldTarget;
        var flag: Bool;
        if (shieldTarget2.life > 0 && !shieldTarget2.destroyed) {
            var shieldTarget3: Entity = this.shieldTarget;
            var flag2:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(shieldTarget3, en.inter.Door) || Std.is(shieldTarget3, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = shieldTarget3.cx;
                var cy2: Int;
                cy2 = shieldTarget3.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            var flag3: Bool;
            if (hasColl) {
                flag3 = super.sightCheckCase(shieldTarget3.cx - 1, shieldTarget3.cy, (null : Null<Int>)) || super.sightCheckCase(shieldTarget3.cx + 1, shieldTarget3.cy, (null : Null<Int>));
            } else {
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var shieldTargetCx: Int;
                shieldTargetCx = Std.int((shieldTarget3.cx + shieldTarget3.xr) * 24.0 / 24.0);
                var shieldTargetCenterCy: Int;
                shieldTargetCenterCy = Std.int(((shieldTarget3.cy + shieldTarget3.yr) * 24.0 - shieldTarget3.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = cx;
                    var n7: Int;
                    n7 = centerCy;
                    var n8: Int;
                    n8 = shieldTargetCx;
                    var n9: Int;
                    n9 = shieldTargetCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (flag2) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var roundtripIndex = centerCy - 1;
                                        flag4 = cx >= 0 && cx < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[cx + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if (!(shieldTargetCx >= 0 && shieldTargetCx < levelMap5.wid && shieldTargetCenterCy >= 0 && shieldTargetCenterCy < levelMap5.hei) || levelMap5.hasColl(shieldTargetCx, shieldTargetCenterCy) && levelMap5.collisions[shieldTargetCx + shieldTargetCenterCy * levelMap5.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (shieldTargetCx >= 0 && shieldTargetCx < levelMap6.wid && shieldTargetCenterCy >= 0 && shieldTargetCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[shieldTargetCx + shieldTargetCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(shieldTargetCx, shieldTargetCenterCy + 1)) {
                                            var roundtripIndex = shieldTargetCenterCy - 1;
                                            flag7 = shieldTargetCx >= 0 && shieldTargetCx < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[shieldTargetCx + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = shieldTargetCx + shieldTargetCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var diff: Int;
                        diff = shieldTargetCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = shieldTargetCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool;
                        flag9 = absDiff > absDiff2;
                        if (flag9) {
                            n6 = centerCy;
                            n7 = cx;
                            n8 = shieldTargetCenterCy;
                            n9 = shieldTargetCx;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var diff3: Int;
                        diff3 = n8 - n6;
                        var diff4: Int;
                        diff4 = n9 - n7;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n24: Int;
                        n24 = Math.floor(diff3 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag11 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = n25 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = i2 + n25 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n33: Int;
                    n33 = cx;
                    var n34: Int;
                    n34 = centerCy;
                    var n35: Int;
                    n35 = shieldTargetCx;
                    var n36: Int;
                    n36 = shieldTargetCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(shieldTargetCx, shieldTargetCenterCy))) {
                        flag3 = false;
                    } else {
                        var diff: Int;
                        diff = shieldTargetCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = shieldTargetCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool;
                        flag15 = absDiff > absDiff2;
                        if (flag15) {
                            n33 = centerCy;
                            n34 = cx;
                            n35 = shieldTargetCenterCy;
                            n36 = shieldTargetCx;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var diff3: Int;
                        diff3 = n35 - n33;
                        var diff4: Int;
                        diff4 = n36 - n34;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n47: Int;
                        n47 = Math.floor(diff3 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        }
                        flag3 = flag16;
                    }
                }
            }
            flag = !flag3;
        } else {
            flag = true;
        }
        if (flag) {
            super.kill();
        }
        var flag17: Bool;
        if (this.life > 0 && !this.destroyed && !super.isUnconscious() && this.affects[23].length <= 0) {
            var cd2: tool.Cooldown;
            cd2 = this.cd;
            var frames: Float;
            frames = 0.1 * this.cd.baseFps;
            var flag18: Bool;
            if (cd2.has("shieldTick")) {
                flag18 = true;
            } else {
                cd2.setF("shieldTick", frames, false);
                flag18 = false;
            }
            flag17 = !flag18;
        } else {
            flag17 = false;
        }
        if (flag17) {
            this.shieldTarget.setAffectS(28, 0.2);
            var shieldTarget4: Entity = this.shieldTarget;
            var shieldTarget5: Entity = this.shieldTarget;
            this._level.fx.shielderLink((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), (shieldTarget4.cx + shieldTarget4.xr) * 24.0, (shieldTarget5.cy + shieldTarget5.yr) * 24.0 - shieldTarget5.hei * 0.5, Math.random() * 10.0 * (Std.random(2) * 2 - 1), this.color);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShieldPylon.__eclids;
    }

    public dynamic function onPyloneDestroyed(): Void {
    }
}
