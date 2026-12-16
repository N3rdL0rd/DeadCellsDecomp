// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class ShieldPylon extends en.Interactive {
    public static function countFor(e: Entity): Int {
        if (e.life <= 0 || e.destroyed) {
            return 0;
        }
        var n: Int = 0;
        var var9: Array<en.inter.ShieldPylon> = pr.Level.inlineL41(e._level.entitiesByClass, 55878);
        for (se in var9) {
            if (se.life > 0 && !se.destroyed && se.parent == e) {
                n++;
            }
        }
        return n;
    }
    public static var __eclids: Array<Int> = [55878, 47977, 38538];

    public var shieldTarget: Entity;
    public var color: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, t: Entity) {
        this.color = 2415519;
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
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.heroRespawnArrival((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
        this.colLayer = 1073741824;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ShieldPylon);

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        super.enableBar(this.color, false);
        this.colLayer = 1073741824;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onDamage(a);
        super.colorBlink(16777215, cast 1, 0.25);
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2055208960);
        if (get2 == null || !(var24 < get2.frames) || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2055208960, var24);
                    cd2.fastCheck.set(-2055208960, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onDie(): Void {
        super.onDie();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/glass_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.brokenGlass(super.get_headX(), super.get_headY());
        this.onPyloneDestroyed();
    }

    public override function postUpdate(): Void {
        var var14: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var126: Int;
        var var131: Float;
        var var139: Float;
        var var149: Int;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.75;
        var spr3: HSprite = this.spr;
        var var32: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.posChanged = true;
        spr3.x = var32;
        var spr4: HSprite = this.spr;
        var var44: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 4.0;
        spr4.posChanged = true;
        spr4.y = var44;
        if (this.cd.fastCheck.exists(-2055208960)) {
            var spr5: HSprite = this.spr;
            var var63: Float = tool.Cooldown.inlineL243(spr5.x, (2.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, -2055208960);
            spr5.posChanged = true;
            spr5.x = var63;
            var spr6: HSprite = this.spr;
            var var82: Float = tool.Cooldown.inlineL243(spr6.y, (2.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, -2055208960);
            spr6.posChanged = true;
            spr6.y = var82;
        }
        var cd2: tool.Cooldown = this.cd;
        var var87: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1176502272)) {
            var14 = true;
        } else {
            var var94: Float = Math.ffloor(var87 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1176502272);
            if (get2 == null || !(var94 < get2.frames) || !false) {
                if (var94 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var94;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1176502272, var94);
                        cd2.fastCheck.set(1176502272, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var14 = false;
        }
        if (!var14) {
            var fx2: Fx = this._level.fx;
            var var113: Float = this.cx + this.xr;
            var var119: Float = this.cy + this.yr;
            if (this.cd.fastCheck.exists(-2055208960)) {
                var126 = 16711680;
            } else {
                var126 = this.color;
            }
            fx2.groundLightBeam(var113 * 24.0, var119 * 24.0, var126);
            var fx3: Fx = this._level.fx;
            if (this.spr != null) {
                var131 = this.spr.x;
            } else {
                var131 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var139 = this.spr.y;
            } else {
                var139 = (this.cy + this.yr) * 24.0;
            }
            if (this.cd.fastCheck.exists(-2055208960)) {
                var149 = 16711680;
            } else {
                var149 = this.color;
            }
            fx3.subTeleporter(var131, var139, var149);
        }
    }

    public override function fixedUpdate(): Void {
        var var14: Bool;
        var var12: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var100: Bool;
        var var107: Int;
        var var118: Int;
        var var127: Int;
        var var138: Int;
        var var139: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var141: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var227: LevelMap;
        var var229: Int;
        var var232: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var237: Int;
        var var243: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var334: LevelMap;
        var var336: Int;
        var var339: Int;
        var var46: Bool;
        var var344: SpotFlags;
        var var348: Int;
        var var353: Bool;
        var var356: Int;
        var var357: Int;
        var var359: Int;
        var var361: Int;
        var var362: Bool;
        var var363: Int;
        var var364: Int;
        var var365: Int;
        var var366: Int;
        var var368: Int;
        var var372: Int;
        var var50: Int;
        var var51: Int;
        var var373: Bool;
        var var53: Int;
        var var376: LevelMap;
        var wid2: Int;
        var var395: Bool;
        var wid3: Int;
        var var409: LevelMap;
        var var59: Bool;
        var var463: LevelMap;
        var var465: Int;
        var wid4: Int;
        var var468: Int;
        var var61: Bool;
        var var473: SpotFlags;
        var var477: Int;
        var var483: Int;
        var var489: Int;
        var var492: LevelMap;
        var wid5: Int;
        var var514: Bool;
        var wid6: Int;
        var var528: LevelMap;
        var var583: Bool;
        var var585: LevelMap;
        var var587: Int;
        var wid7: Int;
        var var590: Int;
        var var593: Bool;
        var var596: SpotFlags;
        var var600: Int;
        var var606: Int;
        var var610: Int;
        var var611: Int;
        var var612: Int;
        var var613: Int;
        var var62: ((Int, Int) -> Bool);
        var var617: Int;
        var var618: Int;
        var var620: Int;
        var var622: Int;
        var var623: Bool;
        var var624: Int;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var631: Int;
        var var635: Int;
        var var636: Int;
        var var637: Int;
        var var638: Bool;
        var var641: Int;
        var var645: Int;
        var var651: Int;
        var var655: Int;
        var var660: Bool;
        var cd2: tool.Cooldown;
        var var676: Float;
        var var679: Bool;
        var var684: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var703: Bool;
        var var712: Float;
        var var720: Float;
        super.fixedUpdate();
        var shieldTarget2: Entity = this.shieldTarget;
        if (shieldTarget2.life > 0 && !shieldTarget2.destroyed) {
            var shieldTarget3: Entity = this.shieldTarget;
            if (!Std.is(shieldTarget3, en.inter.Door) && !Std.is(shieldTarget3, en.active.EtheralDoorSocle)) {
                var14 = false;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                cx2 = shieldTarget3.cx;
                cy2 = shieldTarget3.cy;
                var14 = cx2 < 0 || cx2 >= var12.wid || cy2 < 0 || cy2 >= var12.hei || var12.collisions[cx2 + cy2 * var12.wid] & 1 != 0;
            }
            if (var14) {
                var100 = super.sightCheckCase(shieldTarget3.cx - 1, shieldTarget3.cy, false, null) || super.sightCheckCase(shieldTarget3.cx + 1, shieldTarget3.cy, false, null);
            } else {
                var107 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var118 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var127 = Std.int((shieldTarget3.cx + shieldTarget3.xr) * 24.0 / 24.0);
                var138 = Std.int(((shieldTarget3.cy + shieldTarget3.yr) * 24.0 - shieldTarget3.hei * 0.5) / 24.0);
                if (null != null) {
                    var139 = var107;
                    var30 = var118;
                    var31 = var127;
                    var32 = var138;
                    if (this._level == null) {
                        var141 = null;
                    } else {
                        var141 = this._level.map;
                    }
                    if (var107 >= 0 && var107 < var141.wid && var118 >= 0 && var118 < var141.hei) {
                        if (var107 < 0 || var107 >= var141.wid || var118 < 0 || var118 >= var141.hei || var141.collisions[var107 + var118 * var141.wid] & 1 != 0 && var141.collisions[var107 + var118 * var141.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var17 = null;
                                } else {
                                    var17 = this._level.map;
                                }
                                if (var107 >= 0 && var107 < var17.wid && var118 >= 0 && var118 < var17.hei) {
                                    if (var17.collisions[var107 + var118 * var17.wid] & 8 != 0) {
                                        if (var107 < 0 || var107 >= var17.wid || var118 + 1 < 0 || var118 + 1 >= var17.hei || var17.collisions[var107 + (var118 + 1) * var17.wid] & 1 != 0) {
                                            var38 = var107 >= 0 && var107 < var17.wid && var118 - 1 >= 0 && var118 - 1 < var17.hei && var17.collisions[var107 + (var118 - 1) * var17.wid] & 512 != 0;
                                        } else {
                                            var38 = true;
                                        }
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var17 = null;
                            } else {
                                var17 = this._level.map;
                            }
                            if (var107 >= 0 && var107 < var17.wid && var118 >= 0 && var118 < var17.hei) {
                                if (var17.collisions[var107 + var118 * var17.wid] & 8 != 0) {
                                    if (var107 < 0 || var107 >= var17.wid || var118 + 1 < 0 || var118 + 1 >= var17.hei || var17.collisions[var107 + (var118 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var107 >= 0 && var107 < var17.wid && var118 - 1 >= 0 && var118 - 1 < var17.hei && var17.collisions[var107 + (var118 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    if (!var38) {
                        if (this._level == null) {
                            var227 = null;
                        } else {
                            var227 = this._level.map;
                        }
                        var229 = cast(null, Int);
                        var232 = var107 + var118 * var227.wid;
                        if (var232 >= var227.fastSpots.length) {
                            var41 = false;
                        } else {
                            var42 = var227.fastSpots[var232];
                            if (var42 != null) {
                                if (var229 > 31) {
                                    var237 = var42.high;
                                } else {
                                    var237 = var42.low;
                                }
                                var41 = var237 & 1 << var229 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    if (var41) {
                        if (this._level == null) {
                            var243 = null;
                        } else {
                            var243 = this._level.map;
                        }
                        if (var127 >= 0 && var127 < var243.wid && var138 >= 0 && var138 < var243.hei) {
                            if (var127 < 0 || var127 >= var243.wid || var138 < 0 || var138 >= var243.hei || var243.collisions[var127 + var138 * var243.wid] & 1 != 0 && var243.collisions[var127 + var138 * var243.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var36 = null;
                                    } else {
                                        var36 = this._level.map;
                                    }
                                    if (var127 >= 0 && var127 < var36.wid && var138 >= 0 && var138 < var36.hei) {
                                        if (var36.collisions[var127 + var138 * var36.wid] & 8 != 0) {
                                            if (var127 < 0 || var127 >= var36.wid || var138 + 1 < 0 || var138 + 1 >= var36.hei || var36.collisions[var127 + (var138 + 1) * var36.wid] & 1 != 0) {
                                                var45 = var127 >= 0 && var127 < var36.wid && var138 - 1 >= 0 && var138 - 1 < var36.hei && var36.collisions[var127 + (var138 - 1) * var36.wid] & 512 != 0;
                                            } else {
                                                var45 = true;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var127 >= 0 && var127 < var36.wid && var138 >= 0 && var138 < var36.hei) {
                                    if (var36.collisions[var127 + var138 * var36.wid] & 8 != 0) {
                                        if (var127 < 0 || var127 >= var36.wid || var138 + 1 < 0 || var138 + 1 >= var36.hei || var36.collisions[var127 + (var138 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var127 >= 0 && var127 < var36.wid && var138 - 1 >= 0 && var138 - 1 < var36.hei && var36.collisions[var127 + (var138 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        if (!var45) {
                            if (this._level == null) {
                                var334 = null;
                            } else {
                                var334 = this._level.map;
                            }
                            var336 = cast(null, Int);
                            var339 = var127 + var138 * var334.wid;
                            if (var339 >= var334.fastSpots.length) {
                                var46 = false;
                            } else {
                                var344 = var334.fastSpots[var339];
                                if (var344 != null) {
                                    if (var336 > 31) {
                                        var348 = var344.high;
                                    } else {
                                        var348 = var344.low;
                                    }
                                    var46 = var348 & 1 << var336 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var353 = !var46;
                    } else {
                        var353 = true;
                    }
                    if (var353) {
                        var100 = false;
                    } else {
                        var356 = var138 - var118;
                        var357 = var127 - var107;
                        var359 = (var356 < 0 ? -var356 : var356);
                        var361 = (var357 < 0 ? -var357 : var357);
                        var362 = var359 > var361;
                        if (var359 > var361) {
                            var139 = var118;
                            var30 = var107;
                            var31 = var138;
                            var32 = var127;
                        }
                        if (var31 < var139) {
                            var363 = var139;
                            var139 = var31;
                            var31 = var363;
                            var364 = var30;
                            var30 = var32;
                            var32 = var364;
                        }
                        var365 = var31 - var139;
                        var366 = var32 - var30;
                        var368 = Math.floor((var32 - var30 < 0 ? -var366 : var366));
                        var372 = Math.floor(var365 / 2.0);
                        var50 = var30;
                        var51 = (var30 < var32 ? 1 : -1);
                        var373 = true;
                        if (var362) {
                            var53 = var31 + 1;
                            for (var374 in var139...var53) {
                                if (this._level == null) {
                                    var376 = null;
                                } else {
                                    var376 = this._level.map;
                                }
                                if (var50 >= 0 && var50 < var376.wid && var374 >= 0 && var374 < var376.hei) {
                                    if (var50 >= 0 && var50 < var376.wid && var374 >= 0 && var374 < var376.hei) {
                                        wid2 = var376.wid;
                                        var395 = var376.collisions[var50 + var374 * var376.wid] & 1 != 0;
                                    } else {
                                        var395 = true;
                                    }
                                    if (var395) {
                                        wid3 = var376.wid;
                                        if (var376.collisions[var50 + var374 * var376.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var409 = null;
                                                } else {
                                                    var409 = this._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var409.wid && var374 >= 0 && var374 < var409.hei) {
                                                    if (var409.collisions[var50 + var374 * var409.wid] & 8 != 0) {
                                                        if (var50 < 0 || var50 >= var409.wid || var374 + 1 < 0 || var374 + 1 >= var409.hei || var409.collisions[var50 + (var374 + 1) * var409.wid] & 1 != 0) {
                                                            var59 = var50 >= 0 && var50 < var409.wid && var374 - 1 >= 0 && var374 - 1 < var409.hei && var409.collisions[var50 + (var374 - 1) * var409.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var409 = null;
                                        } else {
                                            var409 = this._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var409.wid && var374 >= 0 && var374 < var409.hei) {
                                            if (var409.collisions[var50 + var374 * var409.wid] & 8 != 0) {
                                                if (var50 < 0 || var50 >= var409.wid || var374 + 1 < 0 || var374 + 1 >= var409.hei || var409.collisions[var50 + (var374 + 1) * var409.wid] & 1 != 0) {
                                                    var59 = var50 >= 0 && var50 < var409.wid && var374 - 1 >= 0 && var374 - 1 < var409.hei && var409.collisions[var50 + (var374 - 1) * var409.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (this._level == null) {
                                        var463 = null;
                                    } else {
                                        var463 = this._level.map;
                                    }
                                    var465 = cast(null, Int);
                                    wid4 = var463.wid;
                                    var468 = var50 + var374 * var463.wid;
                                    if (var468 >= var463.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var473 = var463.fastSpots[var468];
                                        if (var473 != null) {
                                            if (var465 > 31) {
                                                var477 = var473.high;
                                            } else {
                                                var477 = var473.low;
                                            }
                                            var61 = var477 & 1 << var465 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var373 = false;
                                    break;
                                }
                                var483 = var372 - var368;
                                var372 = var483;
                                if (var483 < 0) {
                                    var50 += var51;
                                    var372 += var365;
                                }
                            }
                        } else {
                            var489 = var31 + 1;
                            for (var490 in var139...var489) {
                                if (this._level == null) {
                                    var492 = null;
                                } else {
                                    var492 = this._level.map;
                                }
                                if (var490 >= 0 && var490 < var492.wid && var50 >= 0 && var50 < var492.hei) {
                                    if (var490 >= 0 && var490 < var492.wid && var50 >= 0 && var50 < var492.hei) {
                                        wid5 = var492.wid;
                                        var514 = var492.collisions[var490 + var50 * var492.wid] & 1 != 0;
                                    } else {
                                        var514 = true;
                                    }
                                    if (var514) {
                                        wid6 = var492.wid;
                                        if (var492.collisions[var490 + var50 * var492.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var528 = null;
                                                } else {
                                                    var528 = this._level.map;
                                                }
                                                if (var490 >= 0 && var490 < var528.wid && var50 >= 0 && var50 < var528.hei) {
                                                    if (var528.collisions[var490 + var50 * var528.wid] & 8 != 0) {
                                                        if (var490 < 0 || var490 >= var528.wid || var50 + 1 < 0 || var50 + 1 >= var528.hei || var528.collisions[var490 + (var50 + 1) * var528.wid] & 1 != 0) {
                                                            var583 = var490 >= 0 && var490 < var528.wid && var50 - 1 >= 0 && var50 - 1 < var528.hei && var528.collisions[var490 + (var50 - 1) * var528.wid] & 512 != 0;
                                                        } else {
                                                            var583 = true;
                                                        }
                                                    } else {
                                                        var583 = false;
                                                    }
                                                } else {
                                                    var583 = false;
                                                }
                                            } else {
                                                var583 = false;
                                            }
                                        } else {
                                            var583 = true;
                                        }
                                    } else {
                                        var583 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var528 = null;
                                        } else {
                                            var528 = this._level.map;
                                        }
                                        if (var490 >= 0 && var490 < var528.wid && var50 >= 0 && var50 < var528.hei) {
                                            if (var528.collisions[var490 + var50 * var528.wid] & 8 != 0) {
                                                if (var490 < 0 || var490 >= var528.wid || var50 + 1 < 0 || var50 + 1 >= var528.hei || var528.collisions[var490 + (var50 + 1) * var528.wid] & 1 != 0) {
                                                    var583 = var490 >= 0 && var490 < var528.wid && var50 - 1 >= 0 && var50 - 1 < var528.hei && var528.collisions[var490 + (var50 - 1) * var528.wid] & 512 != 0;
                                                } else {
                                                    var583 = true;
                                                }
                                            } else {
                                                var583 = false;
                                            }
                                        } else {
                                            var583 = false;
                                        }
                                    } else {
                                        var583 = false;
                                    }
                                }
                                if (!var583) {
                                    if (this._level == null) {
                                        var585 = null;
                                    } else {
                                        var585 = this._level.map;
                                    }
                                    var587 = cast(null, Int);
                                    wid7 = var585.wid;
                                    var590 = var490 + var50 * var585.wid;
                                    if (var590 >= var585.fastSpots.length) {
                                        var593 = false;
                                    } else {
                                        var596 = var585.fastSpots[var590];
                                        if (var596 != null) {
                                            if (var587 > 31) {
                                                var600 = var596.high;
                                            } else {
                                                var600 = var596.low;
                                            }
                                            var593 = var600 & 1 << var587 != 0;
                                        } else {
                                            var593 = false;
                                        }
                                    }
                                } else {
                                    var593 = true;
                                }
                                if (!var593) {
                                    var373 = false;
                                    break;
                                }
                                var606 = var372 - var368;
                                var372 = var606;
                                if (var606 < 0) {
                                    var50 += var51;
                                    var372 += var365;
                                }
                            }
                        }
                        var100 = var373;
                    }
                } else {
                    var610 = var107;
                    var611 = var118;
                    var612 = var127;
                    var613 = var138;
                    if (false) {
                        var62 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var62 = this.isPositionEmpty;
                    }
                    if (var62(var107, var118) && var62(var127, var138)) {
                        var617 = var138 - var118;
                        var618 = var127 - var107;
                        var620 = (var617 < 0 ? -var617 : var617);
                        var622 = (var618 < 0 ? -var618 : var618);
                        var623 = var620 > var622;
                        if (var620 > var622) {
                            var610 = var118;
                            var611 = var107;
                            var612 = var138;
                            var613 = var127;
                        }
                        if (var612 < var610) {
                            var624 = var610;
                            var610 = var612;
                            var612 = var624;
                            var625 = var611;
                            var611 = var613;
                            var613 = var625;
                        }
                        var626 = var612 - var610;
                        var627 = var613 - var611;
                        var631 = Math.floor((var613 - var611 < 0 ? -var627 : var627));
                        var635 = Math.floor(var626 / 2.0);
                        var636 = var611;
                        var637 = (var611 < var613 ? 1 : -1);
                        var638 = true;
                        if (var623) {
                            var641 = var612 + 1;
                            for (var642 in var610...var641) {
                                if (!var62(var636, var642)) {
                                    var638 = false;
                                    break;
                                }
                                var645 = var635 - var631;
                                var635 = var645;
                                if (var645 < 0) {
                                    var636 += var637;
                                    var635 += var626;
                                }
                            }
                        } else {
                            var651 = var612 + 1;
                            for (var652 in var610...var651) {
                                if (!var62(var652, var636)) {
                                    var638 = false;
                                    break;
                                }
                                var655 = var635 - var631;
                                var635 = var655;
                                if (var655 < 0) {
                                    var636 += var637;
                                    var635 += var626;
                                }
                            }
                        }
                        var100 = var638;
                    } else {
                        var100 = false;
                    }
                }
            }
            var660 = !var100;
        } else {
            var660 = true;
        }
        if (var660) {
            super.kill();
        }
        if (this.life > 0 && !this.destroyed && !super.isUnconscious()) {
            if (this.affects[23].length <= 0) {
                cd2 = this.cd;
                var676 = 0.1 * this.cd.baseFps;
                if (cd2.fastCheck.exists(603979776)) {
                    var679 = true;
                } else {
                    var684 = Math.ffloor(var676 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(603979776);
                    if (get2 == null || !(var684 < get2.frames) || !false) {
                        if (var684 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var684;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(603979776, var684);
                                cd2.fastCheck.set(603979776, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var679 = false;
                }
                var703 = !var679;
            } else {
                var703 = false;
            }
        } else {
            var703 = false;
        }
        if (var703) {
            this.shieldTarget.setAffectS(28, 0.2);
            var shieldTarget4: Entity = this.shieldTarget;
            var shieldTarget5: Entity = this.shieldTarget;
            var fx2: Fx = this._level.fx;
            if (this.spr != null) {
                var712 = this.spr.x;
            } else {
                var712 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var720 = this.spr.y;
            } else {
                var720 = (this.cy + this.yr) * 24.0;
            }
            fx2.shielderLink(var712, var720, (shieldTarget4.cx + shieldTarget4.xr) * 24.0, (shieldTarget5.cy + shieldTarget5.yr) * 24.0 - shieldTarget5.hei * 0.5, Math.random() * 10.0 * (Std.random(2) * 2 - 1), this.color);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShieldPylon.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ShieldPylon.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.shieldTarget);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("shieldTarget");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ShieldPylon.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 2415519;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.shieldTarget = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var var13: Int = __ctx.input.get(__ctx.inPos++);
        if (var13 == 128) {
            var13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var13;
    }

    public dynamic function onPyloneDestroyed(): Void {
    }
}
