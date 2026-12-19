// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.Mob as Pkg_level_LevelTypes_Mob;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class EliteShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [53571, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.EliteShrine);

    public var used: Bool;
    public var lMob: Pkg_level_LevelTypes_Mob;
    public var sprAdd: HSprite;
    public var glowAdd: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, m: Pkg_level_LevelTypes_Mob) {
        super(lvl, x, y);
        if (m == null) {
        }
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        this.used = false;
        super.set_team(this._level.teamHero);
        this.lMob = m;
        var var15: LevelMap;
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.map;
        }
        var var18: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var15.infos.flagsProps;
        var var42: Bool;
        if (null != null) {
            var42 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var42 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var18 != null) {
                    var42 = infosFlagsProps.gameplayFlags & 1 << cast(var18, Int) != 0;
                } else {
                    if (null != null) {
                        var42 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var42 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var42 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var15.infos.group != 3 && var15.infos.group != 1) {
            var var27: Null<Bool> = true;
            if (var27 == null) {
                var27 = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx + 3, this.cy, cast 7, var27)).init();
        }
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "EliteTombstone", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var var34: Null<Int> = 0;
        var var36: Null<Float> = 0.5;
        var var38: Null<Float> = 1.0;
        var spr2: h2d.Object<Dynamic> = this.spr;
        if (var38 == null) {
            var38 = 0.0;
        }
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var34 == null) {
            var34 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "EliteTombstoneLight", var34, null);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var36, Float);
        pivot2.centerFactorY = cast(var38, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.sprAdd = hSprite;
        var var51: Null<Int> = 0;
        var var53: Null<Float> = 0.5;
        var var24: Null<Float> = 0.5;
        var spr3: h2d.Object<Dynamic> = this.spr;
        if (var24 == null) {
            var24 = 0.0;
        }
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var51 == null) {
            var51 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fxGlowRed", var51, null);
        if (spr3 != null) {
            spr3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var53, Float);
        pivot3.centerFactorY = cast(var24, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.glowAdd = hSprite2;
        var glowAdd2: HSprite = this.glowAdd;
        glowAdd2.posChanged = true;
        glowAdd2.scaleX = 2.0;
        var glowAdd3: HSprite = this.glowAdd;
        glowAdd3.posChanged = true;
        glowAdd3.scaleY = 2.0;
        this.glowAdd.blendMode = h2d.BlendMode.Add;
        var glowAdd4: HSprite = this.glowAdd;
        glowAdd4.posChanged = true;
        glowAdd4.y = -48.0;
        if (!this.used) {
            super.createConfLight("EliteShrine");
        } else {
            var sprAdd2: HSprite = this.sprAdd;
            if (sprAdd2 != null && sprAdd2.parent != null) {
                sprAdd2.parent.removeChild(sprAdd2);
            }
            this.sprAdd = null;
            var glowAdd5: HSprite = this.glowAdd;
            if (glowAdd5 != null && glowAdd5.parent != null) {
                glowAdd5.parent.removeChild(glowAdd5);
            }
            this.glowAdd = null;
        }
        Assets.getSprMob(this.lMob.kind);
        en.mob.EliteSideKick.preloadGfx();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glowAdd != null) {
            this.glowAdd.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.sprAdd != null) {
            this.sprAdd.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function trigger(by: Entity): Void {
        var var7: Room;
        var var8: LevelMap;
        var popJingle: hxd.snd.Channel;
        var r: Room;
        var var66: String;
        var overrideMusic: Bool;
        var var51: (Void -> Float);
        var var53: ((Float) -> Void);
        this.used = true;
        if (this._level.game.isScoring()) {
            if (this._level == null) {
                var7 = null;
            } else {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                var7 = var8.getRoomAt(this.cx, this.cy);
            }
            if (var7.rType != "Boss") {
                var audioRecv1 = Audio.ME;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                popJingle = audioRecv1.playJingle((cast loader1.loadCache("sfx/gpfeedback/jingle_elite_pop.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 0.25, 1.0);
                r = this._level.lDisp.lmap.getRoomAt(this.cx, this.cy);
                var66 = r.rType;
                overrideMusic = switch (var66) {
                    case "MetaBreakableGroundKey": true;
                    case "MetaLadderKey": true;
                    case "MetaTeleportKey": true;
                    case "MetaWallJumpKey": true;
                    default: false;
                }
                if (overrideMusic) {
                    Audio.ME.overrideMusic(tool.MusicManager.get("dc_eliteloops", null), null, popJingle.duration);
                }
            }
        } else {
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            popJingle = audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/jingle_elite_pop.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 0.25, 1.0);
            r = this._level.lDisp.lmap.getRoomAt(this.cx, this.cy);
            var66 = r.rType;
            overrideMusic = switch (var66) {
                case "MetaBreakableGroundKey": true;
                case "MetaLadderKey": true;
                case "MetaTeleportKey": true;
                case "MetaWallJumpKey": true;
                default: false;
            }
            if (overrideMusic) {
                Audio.ME.overrideMusic(tool.MusicManager.get("dc_eliteloops", null), null, popJingle.duration);
            }
        }
        this._level.fx.eliteShrineSpawn((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 13132599, 1.6);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(874512384, 1.6 * this.cd.baseFps, false);
        super.removeAllLights(false);
        this._level.viewport.shakeS(0.3, 0.3, 1.6);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16711680, 360.0, cast 4, cast 3, null);
        var tw2: Tweenie = this.tw;
        var var50: (Void -> Dynamic) = () -> this.sprAdd.alpha;
        if (var50 == null) {
            var51 = null;
        } else {
            var51 = () -> cast(var50(), Float);
        }
        var var52: ((Dynamic) -> Void) = (_setV) -> this.sprAdd.alpha = cast(_setV, Float);
        var53 = var52;
        var _tween: Tween = tw2.create_(var51, var53, null, 0.0, TType.TZigZag, 1600.0);
        var t: Tween = _tween;
        _tween.onEnd = function() {
        if (this.sprAdd != null) {
            var arg0SprAdd: HSprite = this.sprAdd;
            if (arg0SprAdd != null && arg0SprAdd.parent != null) {
                arg0SprAdd.parent.removeChild(arg0SprAdd);
            }
            this.sprAdd = null;
            var arg0GlowAdd: HSprite = this.glowAdd;
            if (arg0GlowAdd != null && arg0GlowAdd.parent != null) {
                arg0GlowAdd.parent.removeChild(arg0GlowAdd);
            }
            this.glowAdd = null;
        }
    };
        _tween.onUpdate = () -> this.glowAdd.alpha = this.sprAdd.alpha * 0.5;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "spawn") {
            this._level.viewport.shakeS(0.3, 0.7, 0.6);
            var var12: Null<Float> = 0.35;
            var var13: Null<Float> = 0.3;
            if (var13 == null) {
                var13 = 0.1;
            }
            if (var12 == null) {
                var12 = 0.35;
            }
            this._level.fx.customMask(5071283, cast(var12, Float), 0.04, cast(var13, Float), cast(var13, Float) * 1.5, null);
            var e: en.Mob = this._level.attachMob(this.lMob);
            if (e != null) {
                var var23: User;
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.game.user;
                }
                var canSpawnEvents2: Bool;
                canSpawnEvents2 = var23.game.canSpawnEvents();
                if (canSpawnEvents2) {
                    var var49: User;
                    if (this._level == null) {
                        var49 = null;
                    } else {
                        var49 = this._level.game.user;
                    }
                    var hasRevealedItem2: Bool;
                    hasRevealedItem2 = var49.itemMeta.hasRevealedItem("SlayTheSpire");
                    if (!hasRevealedItem2) {
                        var var54: User;
                        if (this._level == null) {
                            var54 = null;
                        } else {
                            var54 = this._level.game.user;
                        }
                        var hasBlueprint2: Bool;
                        hasBlueprint2 = var54.game.hero.hasBlueprint("SlayTheSpire");
                        if (!hasBlueprint2) {
                            var var61: User;
                            if (this._level == null) {
                                var61 = null;
                            } else {
                                var61 = this._level.game.user;
                            }
                            if (var61.game.hero.inventory.countItemKind("STSEliteKey") <= 0) {
                                e.addToLoot(LootType.InvItem(tool.InventItem.fromItem("STSEliteKey", null)));
                            }
                        }
                    }
                }
                e.removeAllAffects(33);
                e.lookAt(this._level.game.hero);
                e.spr.alpha = 0.0;
                e.setAffectS(5, 1.2);
                e.setAffectS(8, 1.6);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.used) {
            for (e in this._team.members) {
                var var13: Float;
                if (e == null) {
                    var13 = 99999.0;
                } else {
                    var var68: Float;
                    if (e == null) {
                        var68 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = this.cx;
                        var cx3: Float;
                        cx3 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var70: Float;
                        var70 = cx3 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var74: Float;
                        var74 = var70 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var78: Float;
                        var78 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var80: Float;
                        var80 = var78 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var84: Float;
                        var84 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var87: Float;
                        var87 = var80 - (var84 - 0.020833333333333332 * e.hei);
                        var68 = var74 * var74 + var87 * var87;
                    }
                    var13 = Math.sqrt(var68);
                }
                var var121: Bool;
                if (var13 <= 8.0) {
                    var var27: Bool;
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var27 = false;
                    } else {
                        var var25: LevelMap;
                        if (this._level == null) {
                            var25 = null;
                        } else {
                            var25 = this._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var25.wid && eCy3 >= 0 && eCy3 < var25.hei) {
                            var wid2: Int;
                            wid2 = var25.wid;
                            var27 = var25.collisions[eCx3 + eCy3 * var25.wid] & 1 != 0;
                        } else {
                            var27 = true;
                        }
                    }
                    if (var27) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var var111: Int;
                        var111 = (e.cx : Int) - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        var121 = super.sightCheckCase(var111, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var130: Int;
                        var130 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var136: Float;
                        var136 = (cy5 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var var143: Int;
                        var143 = Std.int((var136 - this.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var152: Int;
                        var152 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var158: Float;
                        var158 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var165: Int;
                        var165 = Std.int((var158 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var166: Int;
                            var166 = var130;
                            var var37: Int;
                            var37 = var143;
                            var var38: Int;
                            var38 = var152;
                            var var39: Int;
                            var39 = var165;
                            var var168: LevelMap;
                            if (this._level == null) {
                                var168 = null;
                            } else {
                                var168 = this._level.map;
                            }
                            var var30: LevelMap;
                            var var45: Bool;
                            if (var130 >= 0 && var130 < var168.wid && var143 >= 0 && var143 < var168.hei) {
                                var var187: Bool;
                                if (var130 >= 0 && var130 < var168.wid && var143 >= 0 && var143 < var168.hei) {
                                    var wid3: Int;
                                    wid3 = var168.wid;
                                    var187 = var168.collisions[var130 + var143 * var168.wid] & 1 != 0;
                                } else {
                                    var187 = true;
                                }
                                if (var187) {
                                    var wid5: Int;
                                    wid5 = var168.wid;
                                    if (var168.collisions[var130 + var143 * var168.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var30 = null;
                                            } else {
                                                var30 = this._level.map;
                                            }
                                            if (var130 >= 0 && var130 < var30.wid && var143 >= 0 && var143 < var30.hei) {
                                                if (var30.collisions[var130 + var143 * var30.wid] & 8 != 0) {
                                                    if (var130 < 0 || var130 >= var30.wid || var143 + 1 < 0 || var143 + 1 >= var30.hei || var30.collisions[var130 + (var143 + 1) * var30.wid] & 1 != 0) {
                                                        var45 = var130 >= 0 && var130 < var30.wid && var143 - 1 >= 0 && var143 - 1 < var30.hei && var30.collisions[var130 + (var143 - 1) * var30.wid] & 512 != 0;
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
                                    var45 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var30 = null;
                                    } else {
                                        var30 = this._level.map;
                                    }
                                    if (var130 >= 0 && var130 < var30.wid && var143 >= 0 && var143 < var30.hei) {
                                        if (var30.collisions[var130 + var143 * var30.wid] & 8 != 0) {
                                            if (var130 < 0 || var130 >= var30.wid || var143 + 1 < 0 || var143 + 1 >= var30.hei || var30.collisions[var130 + (var143 + 1) * var30.wid] & 1 != 0) {
                                                var45 = var130 >= 0 && var130 < var30.wid && var143 - 1 >= 0 && var143 - 1 < var30.hei && var30.collisions[var130 + (var143 - 1) * var30.wid] & 512 != 0;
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
                            var var47: Bool;
                            if (!var45) {
                                var var254: LevelMap;
                                if (this._level == null) {
                                    var254 = null;
                                } else {
                                    var254 = this._level.map;
                                }
                                var var256: Int;
                                var256 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var254.wid;
                                var var259: Int;
                                var259 = var130 + var143 * var254.wid;
                                if (var259 >= var254.fastSpots.length) {
                                    var47 = false;
                                } else {
                                    var var48: SpotFlags;
                                    var48 = var254.fastSpots[var259];
                                    if (var48 != null) {
                                        var var266: Int;
                                        if (var256 > 31) {
                                            var266 = var48.high;
                                        } else {
                                            var266 = var48.low;
                                        }
                                        var47 = var266 & 1 << var256 != 0;
                                    } else {
                                        var47 = false;
                                    }
                                }
                            } else {
                                var47 = true;
                            }
                            var var382: Bool;
                            if (var47) {
                                var var272: LevelMap;
                                if (this._level == null) {
                                    var272 = null;
                                } else {
                                    var272 = this._level.map;
                                }
                                var var43: LevelMap;
                                var var49: Bool;
                                if (var152 >= 0 && var152 < var272.wid && var165 >= 0 && var165 < var272.hei) {
                                    var var294: Bool;
                                    if (var152 >= 0 && var152 < var272.wid && var165 >= 0 && var165 < var272.hei) {
                                        var wid7: Int;
                                        wid7 = var272.wid;
                                        var294 = var272.collisions[var152 + var165 * var272.wid] & 1 != 0;
                                    } else {
                                        var294 = true;
                                    }
                                    if (var294) {
                                        var wid8: Int;
                                        wid8 = var272.wid;
                                        if (var272.collisions[var152 + var165 * var272.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var43 = null;
                                                } else {
                                                    var43 = this._level.map;
                                                }
                                                if (var152 >= 0 && var152 < var43.wid && var165 >= 0 && var165 < var43.hei) {
                                                    if (var43.collisions[var152 + var165 * var43.wid] & 8 != 0) {
                                                        if (var152 < 0 || var152 >= var43.wid || var165 + 1 < 0 || var165 + 1 >= var43.hei || var43.collisions[var152 + (var165 + 1) * var43.wid] & 1 != 0) {
                                                            var49 = var152 >= 0 && var152 < var43.wid && var165 - 1 >= 0 && var165 - 1 < var43.hei && var43.collisions[var152 + (var165 - 1) * var43.wid] & 512 != 0;
                                                        } else {
                                                            var49 = true;
                                                        }
                                                    } else {
                                                        var49 = false;
                                                    }
                                                } else {
                                                    var49 = false;
                                                }
                                            } else {
                                                var49 = false;
                                            }
                                        } else {
                                            var49 = true;
                                        }
                                    } else {
                                        var49 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var43 = null;
                                        } else {
                                            var43 = this._level.map;
                                        }
                                        if (var152 >= 0 && var152 < var43.wid && var165 >= 0 && var165 < var43.hei) {
                                            if (var43.collisions[var152 + var165 * var43.wid] & 8 != 0) {
                                                if (var152 < 0 || var152 >= var43.wid || var165 + 1 < 0 || var165 + 1 >= var43.hei || var43.collisions[var152 + (var165 + 1) * var43.wid] & 1 != 0) {
                                                    var49 = var152 >= 0 && var152 < var43.wid && var165 - 1 >= 0 && var165 - 1 < var43.hei && var43.collisions[var152 + (var165 - 1) * var43.wid] & 512 != 0;
                                                } else {
                                                    var49 = true;
                                                }
                                            } else {
                                                var49 = false;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                }
                                var var50: Bool;
                                if (!var49) {
                                    var var363: LevelMap;
                                    if (this._level == null) {
                                        var363 = null;
                                    } else {
                                        var363 = this._level.map;
                                    }
                                    var var365: Int;
                                    var365 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var363.wid;
                                    var var368: Int;
                                    var368 = var152 + var165 * var363.wid;
                                    if (var368 >= var363.fastSpots.length) {
                                        var50 = false;
                                    } else {
                                        var var373: SpotFlags;
                                        var373 = var363.fastSpots[var368];
                                        if (var373 != null) {
                                            var var377: Int;
                                            if (var365 > 31) {
                                                var377 = var373.high;
                                            } else {
                                                var377 = var373.low;
                                            }
                                            var50 = var377 & 1 << var365 != 0;
                                        } else {
                                            var50 = false;
                                        }
                                    }
                                } else {
                                    var50 = true;
                                }
                                var382 = !var50;
                            } else {
                                var382 = true;
                            }
                            if (var382) {
                                var121 = false;
                            } else {
                                var var385: Int;
                                var385 = var165 - var143;
                                var var386: Int;
                                var386 = var152 - var130;
                                var var388: Int;
                                var388 = (var385 < 0 ? -var385 : var385);
                                var var390: Int;
                                var390 = (var386 < 0 ? -var386 : var386);
                                var var391: Bool;
                                var391 = var388 > var390;
                                if (var388 > var390) {
                                    var166 = var143;
                                    var37 = var130;
                                    var38 = var165;
                                    var39 = var152;
                                }
                                if (var38 < var166) {
                                    var var392: Int;
                                    var392 = var166;
                                    var166 = var38;
                                    var38 = var392;
                                    var var393: Int;
                                    var393 = var37;
                                    var37 = var39;
                                    var39 = var393;
                                }
                                var var394: Int;
                                var394 = var38 - var166;
                                var var395: Int;
                                var395 = var39 - var37;
                                var var397: Int;
                                var397 = Math.floor((var39 - var37 < 0 ? -var395 : var395));
                                var var401: Int;
                                var401 = Math.floor(var394 / 2.0);
                                var var54: Int;
                                var54 = var37;
                                var var55: Int;
                                var55 = (var37 < var39 ? 1 : -1);
                                var var402: Bool;
                                var402 = true;
                                if (var391) {
                                    var var57: Int;
                                    var57 = var38 + 1;
                                    for (var403 in var166...var57) {
                                        var var405: LevelMap;
                                        if (this._level == null) {
                                            var405 = null;
                                        } else {
                                            var405 = this._level.map;
                                        }
                                        var var438: LevelMap;
                                        var var63: Bool;
                                        if (var54 >= 0 && var54 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                            var var424: Bool;
                                            if (var54 >= 0 && var54 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                                var wid4: Int;
                                                wid4 = var405.wid;
                                                var424 = var405.collisions[var54 + var403 * var405.wid] & 1 != 0;
                                            } else {
                                                var424 = true;
                                            }
                                            if (var424) {
                                                var wid10: Int;
                                                wid10 = var405.wid;
                                                if (var405.collisions[var54 + var403 * var405.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var438 = null;
                                                        } else {
                                                            var438 = this._level.map;
                                                        }
                                                        if (var54 >= 0 && var54 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                                            if (var438.collisions[var54 + var403 * var438.wid] & 8 != 0) {
                                                                if (var54 < 0 || var54 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var54 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                                    var63 = var54 >= 0 && var54 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var54 + (var403 - 1) * var438.wid] & 512 != 0;
                                                                } else {
                                                                    var63 = true;
                                                                }
                                                            } else {
                                                                var63 = false;
                                                            }
                                                        } else {
                                                            var63 = false;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = true;
                                                }
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var438 = null;
                                                } else {
                                                    var438 = this._level.map;
                                                }
                                                if (var54 >= 0 && var54 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                                    if (var438.collisions[var54 + var403 * var438.wid] & 8 != 0) {
                                                        if (var54 < 0 || var54 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var54 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                            var63 = var54 >= 0 && var54 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var54 + (var403 - 1) * var438.wid] & 512 != 0;
                                                        } else {
                                                            var63 = true;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        }
                                        var var65: Bool;
                                        if (!var63) {
                                            var var492: LevelMap;
                                            if (this._level == null) {
                                                var492 = null;
                                            } else {
                                                var492 = this._level.map;
                                            }
                                            var var494: Int;
                                            var494 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var492.wid;
                                            var var497: Int;
                                            var497 = var54 + var403 * var492.wid;
                                            if (var497 >= var492.fastSpots.length) {
                                                var65 = false;
                                            } else {
                                                var var502: SpotFlags;
                                                var502 = var492.fastSpots[var497];
                                                if (var502 != null) {
                                                    var var506: Int;
                                                    if (var494 > 31) {
                                                        var506 = var502.high;
                                                    } else {
                                                        var506 = var502.low;
                                                    }
                                                    var65 = var506 & 1 << var494 != 0;
                                                } else {
                                                    var65 = false;
                                                }
                                            }
                                        } else {
                                            var65 = true;
                                        }
                                        if (!var65) {
                                            var402 = false;
                                            break;
                                        }
                                        var var512: Int;
                                        var512 = var401 - var397;
                                        var401 = var512;
                                        if (var512 < 0) {
                                            var54 += var55;
                                            var401 += var394;
                                        }
                                    }
                                } else {
                                    var var518: Int;
                                    var518 = var38 + 1;
                                    for (var519 in var166...var518) {
                                        var var521: LevelMap;
                                        if (this._level == null) {
                                            var521 = null;
                                        } else {
                                            var521 = this._level.map;
                                        }
                                        var var557: LevelMap;
                                        var var612: Bool;
                                        if (var519 >= 0 && var519 < var521.wid && var54 >= 0 && var54 < var521.hei) {
                                            var var543: Bool;
                                            if (var519 >= 0 && var519 < var521.wid && var54 >= 0 && var54 < var521.hei) {
                                                var wid12: Int;
                                                wid12 = var521.wid;
                                                var543 = var521.collisions[var519 + var54 * var521.wid] & 1 != 0;
                                            } else {
                                                var543 = true;
                                            }
                                            if (var543) {
                                                var wid13: Int;
                                                wid13 = var521.wid;
                                                if (var521.collisions[var519 + var54 * var521.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var557 = null;
                                                        } else {
                                                            var557 = this._level.map;
                                                        }
                                                        if (var519 >= 0 && var519 < var557.wid && var54 >= 0 && var54 < var557.hei) {
                                                            if (var557.collisions[var519 + var54 * var557.wid] & 8 != 0) {
                                                                if (var519 < 0 || var519 >= var557.wid || var54 + 1 < 0 || var54 + 1 >= var557.hei || var557.collisions[var519 + (var54 + 1) * var557.wid] & 1 != 0) {
                                                                    var612 = var519 >= 0 && var519 < var557.wid && var54 - 1 >= 0 && var54 - 1 < var557.hei && var557.collisions[var519 + (var54 - 1) * var557.wid] & 512 != 0;
                                                                } else {
                                                                    var612 = true;
                                                                }
                                                            } else {
                                                                var612 = false;
                                                            }
                                                        } else {
                                                            var612 = false;
                                                        }
                                                    } else {
                                                        var612 = false;
                                                    }
                                                } else {
                                                    var612 = true;
                                                }
                                            } else {
                                                var612 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var557 = null;
                                                } else {
                                                    var557 = this._level.map;
                                                }
                                                if (var519 >= 0 && var519 < var557.wid && var54 >= 0 && var54 < var557.hei) {
                                                    if (var557.collisions[var519 + var54 * var557.wid] & 8 != 0) {
                                                        if (var519 < 0 || var519 >= var557.wid || var54 + 1 < 0 || var54 + 1 >= var557.hei || var557.collisions[var519 + (var54 + 1) * var557.wid] & 1 != 0) {
                                                            var612 = var519 >= 0 && var519 < var557.wid && var54 - 1 >= 0 && var54 - 1 < var557.hei && var557.collisions[var519 + (var54 - 1) * var557.wid] & 512 != 0;
                                                        } else {
                                                            var612 = true;
                                                        }
                                                    } else {
                                                        var612 = false;
                                                    }
                                                } else {
                                                    var612 = false;
                                                }
                                            } else {
                                                var612 = false;
                                            }
                                        }
                                        var var622: Bool;
                                        if (!var612) {
                                            var var614: LevelMap;
                                            if (this._level == null) {
                                                var614 = null;
                                            } else {
                                                var614 = this._level.map;
                                            }
                                            var var616: Int;
                                            var616 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var614.wid;
                                            var var619: Int;
                                            var619 = var519 + var54 * var614.wid;
                                            if (var619 >= var614.fastSpots.length) {
                                                var622 = false;
                                            } else {
                                                var var625: SpotFlags;
                                                var625 = var614.fastSpots[var619];
                                                if (var625 != null) {
                                                    var var629: Int;
                                                    if (var616 > 31) {
                                                        var629 = var625.high;
                                                    } else {
                                                        var629 = var625.low;
                                                    }
                                                    var622 = var629 & 1 << var616 != 0;
                                                } else {
                                                    var622 = false;
                                                }
                                            }
                                        } else {
                                            var622 = true;
                                        }
                                        if (!var622) {
                                            var402 = false;
                                            break;
                                        }
                                        var var635: Int;
                                        var635 = var401 - var397;
                                        var401 = var635;
                                        if (var635 < 0) {
                                            var54 += var55;
                                            var401 += var394;
                                        }
                                    }
                                }
                                var121 = var402;
                            }
                        } else {
                            var var639: Int;
                            var639 = var130;
                            var var640: Int;
                            var640 = var143;
                            var var641: Int;
                            var641 = var152;
                            var var642: Int;
                            var642 = var165;
                            var var66: ((Int, Int) -> Bool);
                            if (false) {
                                var66 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var66 = this.isPositionEmpty;
                            }
                            if (var66(var130, var143) && var66(var152, var165)) {
                                var var646: Int;
                                var646 = var165 - var143;
                                var var647: Int;
                                var647 = var152 - var130;
                                var var649: Int;
                                var649 = (var646 < 0 ? -var646 : var646);
                                var var651: Int;
                                var651 = (var647 < 0 ? -var647 : var647);
                                var var652: Bool;
                                var652 = var649 > var651;
                                if (var649 > var651) {
                                    var639 = var143;
                                    var640 = var130;
                                    var641 = var165;
                                    var642 = var152;
                                }
                                if (var641 < var639) {
                                    var var653: Int;
                                    var653 = var639;
                                    var639 = var641;
                                    var641 = var653;
                                    var var654: Int;
                                    var654 = var640;
                                    var640 = var642;
                                    var642 = var654;
                                }
                                var var655: Int;
                                var655 = var641 - var639;
                                var var656: Int;
                                var656 = var642 - var640;
                                var var660: Int;
                                var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
                                var var664: Int;
                                var664 = Math.floor(var655 / 2.0);
                                var var665: Int;
                                var665 = var640;
                                var var666: Int;
                                var666 = (var640 < var642 ? 1 : -1);
                                var var667: Bool;
                                var667 = true;
                                if (var652) {
                                    var var670: Int;
                                    var670 = var641 + 1;
                                    for (var671 in var639...var670) {
                                        if (!var66(var665, var671)) {
                                            var667 = false;
                                            break;
                                        }
                                        var var674: Int;
                                        var674 = var664 - var660;
                                        var664 = var674;
                                        if (var674 < 0) {
                                            var665 += var666;
                                            var664 += var655;
                                        }
                                    }
                                } else {
                                    var var680: Int;
                                    var680 = var641 + 1;
                                    for (var681 in var639...var680) {
                                        if (!var66(var681, var665)) {
                                            var667 = false;
                                            break;
                                        }
                                        var var684: Int;
                                        var684 = var664 - var660;
                                        var664 = var684;
                                        if (var684 < 0) {
                                            var665 += var666;
                                            var664 += var655;
                                        }
                                    }
                                }
                                var121 = var667;
                            } else {
                                var121 = false;
                            }
                        }
                    }
                } else {
                    var121 = false;
                }
                if (var121) {
                    this.trigger(e);
                    break;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.used) {
            var minDist: Float = Math.POSITIVE_INFINITY;
            for (e in this._team.members) {
                var var21: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var21 = false;
                } else {
                    var var19: LevelMap;
                    if (this._level == null) {
                        var19 = null;
                    } else {
                        var19 = this._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var19.wid && eCy >= 0 && eCy < var19.hei) {
                        var wid2: Int;
                        wid2 = var19.wid;
                        var21 = var19.collisions[eCx + eCy * var19.wid] & 1 != 0;
                    } else {
                        var21 = true;
                    }
                }
                var var99: Bool;
                if (var21) {
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var var89: Int;
                    var89 = (e.cx : Int) - 1;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    var99 = super.sightCheckCase(var89, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    var cx3: Int;
                    cx3 = this.cx;
                    var cx2: Float;
                    cx2 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var var106: Int;
                    var106 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = this.cy;
                    var cy3: Float;
                    cy3 = this.cy;
                    var yr2: Float;
                    yr2 = this.yr;
                    var var111: Float;
                    var111 = (cy3 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var var117: Int;
                    var117 = Std.int((var111 - this.hei * 0.5) / 24.0);
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCx4: Float;
                    eCx4 = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var var126: Int;
                    var126 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                    var eCy3: Int;
                    eCy3 = e.cy;
                    var eCy4: Float;
                    eCy4 = e.cy;
                    var eYr: Float;
                    eYr = e.yr;
                    var var131: Float;
                    var131 = (eCy4 + e.yr) * 24.0;
                    var eHei2: Float;
                    eHei2 = e.hei;
                    var var137: Int;
                    var137 = Std.int((var131 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var138: Int;
                        var138 = var106;
                        var var37: Int;
                        var37 = var117;
                        var var38: Int;
                        var38 = var126;
                        var var39: Int;
                        var39 = var137;
                        var var140: LevelMap;
                        if (this._level == null) {
                            var140 = null;
                        } else {
                            var140 = this._level.map;
                        }
                        var var24: LevelMap;
                        var var45: Bool;
                        if (var106 >= 0 && var106 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                            var var159: Bool;
                            if (var106 >= 0 && var106 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                                var wid3: Int;
                                wid3 = var140.wid;
                                var159 = var140.collisions[var106 + var117 * var140.wid] & 1 != 0;
                            } else {
                                var159 = true;
                            }
                            if (var159) {
                                var wid5: Int;
                                wid5 = var140.wid;
                                if (var140.collisions[var106 + var117 * var140.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var24 = null;
                                        } else {
                                            var24 = this._level.map;
                                        }
                                        if (var106 >= 0 && var106 < var24.wid && var117 >= 0 && var117 < var24.hei) {
                                            if (var24.collisions[var106 + var117 * var24.wid] & 8 != 0) {
                                                if (var106 < 0 || var106 >= var24.wid || var117 + 1 < 0 || var117 + 1 >= var24.hei || var24.collisions[var106 + (var117 + 1) * var24.wid] & 1 != 0) {
                                                    var45 = var106 >= 0 && var106 < var24.wid && var117 - 1 >= 0 && var117 - 1 < var24.hei && var24.collisions[var106 + (var117 - 1) * var24.wid] & 512 != 0;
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
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var24 = null;
                                } else {
                                    var24 = this._level.map;
                                }
                                if (var106 >= 0 && var106 < var24.wid && var117 >= 0 && var117 < var24.hei) {
                                    if (var24.collisions[var106 + var117 * var24.wid] & 8 != 0) {
                                        if (var106 < 0 || var106 >= var24.wid || var117 + 1 < 0 || var117 + 1 >= var24.hei || var24.collisions[var106 + (var117 + 1) * var24.wid] & 1 != 0) {
                                            var45 = var106 >= 0 && var106 < var24.wid && var117 - 1 >= 0 && var117 - 1 < var24.hei && var24.collisions[var106 + (var117 - 1) * var24.wid] & 512 != 0;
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
                        var var47: Bool;
                        if (!var45) {
                            var var226: LevelMap;
                            if (this._level == null) {
                                var226 = null;
                            } else {
                                var226 = this._level.map;
                            }
                            var var228: Int;
                            var228 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var226.wid;
                            var var231: Int;
                            var231 = var106 + var117 * var226.wid;
                            if (var231 >= var226.fastSpots.length) {
                                var47 = false;
                            } else {
                                var var48: SpotFlags;
                                var48 = var226.fastSpots[var231];
                                if (var48 != null) {
                                    var var238: Int;
                                    if (var228 > 31) {
                                        var238 = var48.high;
                                    } else {
                                        var238 = var48.low;
                                    }
                                    var47 = var238 & 1 << var228 != 0;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            var47 = true;
                        }
                        var var354: Bool;
                        if (var47) {
                            var var244: LevelMap;
                            if (this._level == null) {
                                var244 = null;
                            } else {
                                var244 = this._level.map;
                            }
                            var var43: LevelMap;
                            var var49: Bool;
                            if (var126 >= 0 && var126 < var244.wid && var137 >= 0 && var137 < var244.hei) {
                                var var266: Bool;
                                if (var126 >= 0 && var126 < var244.wid && var137 >= 0 && var137 < var244.hei) {
                                    var wid7: Int;
                                    wid7 = var244.wid;
                                    var266 = var244.collisions[var126 + var137 * var244.wid] & 1 != 0;
                                } else {
                                    var266 = true;
                                }
                                if (var266) {
                                    var wid8: Int;
                                    wid8 = var244.wid;
                                    if (var244.collisions[var126 + var137 * var244.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var43 = null;
                                            } else {
                                                var43 = this._level.map;
                                            }
                                            if (var126 >= 0 && var126 < var43.wid && var137 >= 0 && var137 < var43.hei) {
                                                if (var43.collisions[var126 + var137 * var43.wid] & 8 != 0) {
                                                    if (var126 < 0 || var126 >= var43.wid || var137 + 1 < 0 || var137 + 1 >= var43.hei || var43.collisions[var126 + (var137 + 1) * var43.wid] & 1 != 0) {
                                                        var49 = var126 >= 0 && var126 < var43.wid && var137 - 1 >= 0 && var137 - 1 < var43.hei && var43.collisions[var126 + (var137 - 1) * var43.wid] & 512 != 0;
                                                    } else {
                                                        var49 = true;
                                                    }
                                                } else {
                                                    var49 = false;
                                                }
                                            } else {
                                                var49 = false;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = true;
                                    }
                                } else {
                                    var49 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var43 = null;
                                    } else {
                                        var43 = this._level.map;
                                    }
                                    if (var126 >= 0 && var126 < var43.wid && var137 >= 0 && var137 < var43.hei) {
                                        if (var43.collisions[var126 + var137 * var43.wid] & 8 != 0) {
                                            if (var126 < 0 || var126 >= var43.wid || var137 + 1 < 0 || var137 + 1 >= var43.hei || var43.collisions[var126 + (var137 + 1) * var43.wid] & 1 != 0) {
                                                var49 = var126 >= 0 && var126 < var43.wid && var137 - 1 >= 0 && var137 - 1 < var43.hei && var43.collisions[var126 + (var137 - 1) * var43.wid] & 512 != 0;
                                            } else {
                                                var49 = true;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            }
                            var var50: Bool;
                            if (!var49) {
                                var var335: LevelMap;
                                if (this._level == null) {
                                    var335 = null;
                                } else {
                                    var335 = this._level.map;
                                }
                                var var337: Int;
                                var337 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var335.wid;
                                var var340: Int;
                                var340 = var126 + var137 * var335.wid;
                                if (var340 >= var335.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var var345: SpotFlags;
                                    var345 = var335.fastSpots[var340];
                                    if (var345 != null) {
                                        var var349: Int;
                                        if (var337 > 31) {
                                            var349 = var345.high;
                                        } else {
                                            var349 = var345.low;
                                        }
                                        var50 = var349 & 1 << var337 != 0;
                                    } else {
                                        var50 = false;
                                    }
                                }
                            } else {
                                var50 = true;
                            }
                            var354 = !var50;
                        } else {
                            var354 = true;
                        }
                        if (var354) {
                            var99 = false;
                        } else {
                            var var357: Int;
                            var357 = var137 - var117;
                            var var358: Int;
                            var358 = var126 - var106;
                            var var360: Int;
                            var360 = (var357 < 0 ? -var357 : var357);
                            var var362: Int;
                            var362 = (var358 < 0 ? -var358 : var358);
                            var var363: Bool;
                            var363 = var360 > var362;
                            if (var360 > var362) {
                                var138 = var117;
                                var37 = var106;
                                var38 = var137;
                                var39 = var126;
                            }
                            if (var38 < var138) {
                                var var364: Int;
                                var364 = var138;
                                var138 = var38;
                                var38 = var364;
                                var var365: Int;
                                var365 = var37;
                                var37 = var39;
                                var39 = var365;
                            }
                            var var366: Int;
                            var366 = var38 - var138;
                            var var367: Int;
                            var367 = var39 - var37;
                            var var369: Int;
                            var369 = Math.floor((var39 - var37 < 0 ? -var367 : var367));
                            var var373: Int;
                            var373 = Math.floor(var366 / 2.0);
                            var var54: Int;
                            var54 = var37;
                            var var55: Int;
                            var55 = (var37 < var39 ? 1 : -1);
                            var var374: Bool;
                            var374 = true;
                            if (var363) {
                                var var57: Int;
                                var57 = var38 + 1;
                                for (var375 in var138...var57) {
                                    var var377: LevelMap;
                                    if (this._level == null) {
                                        var377 = null;
                                    } else {
                                        var377 = this._level.map;
                                    }
                                    var var410: LevelMap;
                                    var var63: Bool;
                                    if (var54 >= 0 && var54 < var377.wid && var375 >= 0 && var375 < var377.hei) {
                                        var var396: Bool;
                                        if (var54 >= 0 && var54 < var377.wid && var375 >= 0 && var375 < var377.hei) {
                                            var wid4: Int;
                                            wid4 = var377.wid;
                                            var396 = var377.collisions[var54 + var375 * var377.wid] & 1 != 0;
                                        } else {
                                            var396 = true;
                                        }
                                        if (var396) {
                                            var wid10: Int;
                                            wid10 = var377.wid;
                                            if (var377.collisions[var54 + var375 * var377.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var410 = null;
                                                    } else {
                                                        var410 = this._level.map;
                                                    }
                                                    if (var54 >= 0 && var54 < var410.wid && var375 >= 0 && var375 < var410.hei) {
                                                        if (var410.collisions[var54 + var375 * var410.wid] & 8 != 0) {
                                                            if (var54 < 0 || var54 >= var410.wid || var375 + 1 < 0 || var375 + 1 >= var410.hei || var410.collisions[var54 + (var375 + 1) * var410.wid] & 1 != 0) {
                                                                var63 = var54 >= 0 && var54 < var410.wid && var375 - 1 >= 0 && var375 - 1 < var410.hei && var410.collisions[var54 + (var375 - 1) * var410.wid] & 512 != 0;
                                                            } else {
                                                                var63 = true;
                                                            }
                                                        } else {
                                                            var63 = false;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var410 = null;
                                            } else {
                                                var410 = this._level.map;
                                            }
                                            if (var54 >= 0 && var54 < var410.wid && var375 >= 0 && var375 < var410.hei) {
                                                if (var410.collisions[var54 + var375 * var410.wid] & 8 != 0) {
                                                    if (var54 < 0 || var54 >= var410.wid || var375 + 1 < 0 || var375 + 1 >= var410.hei || var410.collisions[var54 + (var375 + 1) * var410.wid] & 1 != 0) {
                                                        var63 = var54 >= 0 && var54 < var410.wid && var375 - 1 >= 0 && var375 - 1 < var410.hei && var410.collisions[var54 + (var375 - 1) * var410.wid] & 512 != 0;
                                                    } else {
                                                        var63 = true;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                    var var65: Bool;
                                    if (!var63) {
                                        var var464: LevelMap;
                                        if (this._level == null) {
                                            var464 = null;
                                        } else {
                                            var464 = this._level.map;
                                        }
                                        var var466: Int;
                                        var466 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var464.wid;
                                        var var469: Int;
                                        var469 = var54 + var375 * var464.wid;
                                        if (var469 >= var464.fastSpots.length) {
                                            var65 = false;
                                        } else {
                                            var var474: SpotFlags;
                                            var474 = var464.fastSpots[var469];
                                            if (var474 != null) {
                                                var var478: Int;
                                                if (var466 > 31) {
                                                    var478 = var474.high;
                                                } else {
                                                    var478 = var474.low;
                                                }
                                                var65 = var478 & 1 << var466 != 0;
                                            } else {
                                                var65 = false;
                                            }
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                    if (!var65) {
                                        var374 = false;
                                        break;
                                    }
                                    var var484: Int;
                                    var484 = var373 - var369;
                                    var373 = var484;
                                    if (var484 < 0) {
                                        var54 += var55;
                                        var373 += var366;
                                    }
                                }
                            } else {
                                var var490: Int;
                                var490 = var38 + 1;
                                for (var491 in var138...var490) {
                                    var var493: LevelMap;
                                    if (this._level == null) {
                                        var493 = null;
                                    } else {
                                        var493 = this._level.map;
                                    }
                                    var var529: LevelMap;
                                    var var584: Bool;
                                    if (var491 >= 0 && var491 < var493.wid && var54 >= 0 && var54 < var493.hei) {
                                        var var515: Bool;
                                        if (var491 >= 0 && var491 < var493.wid && var54 >= 0 && var54 < var493.hei) {
                                            var wid12: Int;
                                            wid12 = var493.wid;
                                            var515 = var493.collisions[var491 + var54 * var493.wid] & 1 != 0;
                                        } else {
                                            var515 = true;
                                        }
                                        if (var515) {
                                            var wid13: Int;
                                            wid13 = var493.wid;
                                            if (var493.collisions[var491 + var54 * var493.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var529 = null;
                                                    } else {
                                                        var529 = this._level.map;
                                                    }
                                                    if (var491 >= 0 && var491 < var529.wid && var54 >= 0 && var54 < var529.hei) {
                                                        if (var529.collisions[var491 + var54 * var529.wid] & 8 != 0) {
                                                            if (var491 < 0 || var491 >= var529.wid || var54 + 1 < 0 || var54 + 1 >= var529.hei || var529.collisions[var491 + (var54 + 1) * var529.wid] & 1 != 0) {
                                                                var584 = var491 >= 0 && var491 < var529.wid && var54 - 1 >= 0 && var54 - 1 < var529.hei && var529.collisions[var491 + (var54 - 1) * var529.wid] & 512 != 0;
                                                            } else {
                                                                var584 = true;
                                                            }
                                                        } else {
                                                            var584 = false;
                                                        }
                                                    } else {
                                                        var584 = false;
                                                    }
                                                } else {
                                                    var584 = false;
                                                }
                                            } else {
                                                var584 = true;
                                            }
                                        } else {
                                            var584 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var529 = null;
                                            } else {
                                                var529 = this._level.map;
                                            }
                                            if (var491 >= 0 && var491 < var529.wid && var54 >= 0 && var54 < var529.hei) {
                                                if (var529.collisions[var491 + var54 * var529.wid] & 8 != 0) {
                                                    if (var491 < 0 || var491 >= var529.wid || var54 + 1 < 0 || var54 + 1 >= var529.hei || var529.collisions[var491 + (var54 + 1) * var529.wid] & 1 != 0) {
                                                        var584 = var491 >= 0 && var491 < var529.wid && var54 - 1 >= 0 && var54 - 1 < var529.hei && var529.collisions[var491 + (var54 - 1) * var529.wid] & 512 != 0;
                                                    } else {
                                                        var584 = true;
                                                    }
                                                } else {
                                                    var584 = false;
                                                }
                                            } else {
                                                var584 = false;
                                            }
                                        } else {
                                            var584 = false;
                                        }
                                    }
                                    var var594: Bool;
                                    if (!var584) {
                                        var var586: LevelMap;
                                        if (this._level == null) {
                                            var586 = null;
                                        } else {
                                            var586 = this._level.map;
                                        }
                                        var var588: Int;
                                        var588 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var586.wid;
                                        var var591: Int;
                                        var591 = var491 + var54 * var586.wid;
                                        if (var591 >= var586.fastSpots.length) {
                                            var594 = false;
                                        } else {
                                            var var597: SpotFlags;
                                            var597 = var586.fastSpots[var591];
                                            if (var597 != null) {
                                                var var601: Int;
                                                if (var588 > 31) {
                                                    var601 = var597.high;
                                                } else {
                                                    var601 = var597.low;
                                                }
                                                var594 = var601 & 1 << var588 != 0;
                                            } else {
                                                var594 = false;
                                            }
                                        }
                                    } else {
                                        var594 = true;
                                    }
                                    if (!var594) {
                                        var374 = false;
                                        break;
                                    }
                                    var var607: Int;
                                    var607 = var373 - var369;
                                    var373 = var607;
                                    if (var607 < 0) {
                                        var54 += var55;
                                        var373 += var366;
                                    }
                                }
                            }
                            var99 = var374;
                        }
                    } else {
                        var var611: Int;
                        var611 = var106;
                        var var612: Int;
                        var612 = var117;
                        var var613: Int;
                        var613 = var126;
                        var var614: Int;
                        var614 = var137;
                        var var66: ((Int, Int) -> Bool);
                        if (false) {
                            var66 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var66 = this.isPositionEmpty;
                        }
                        if (var66(var106, var117) && var66(var126, var137)) {
                            var var618: Int;
                            var618 = var137 - var117;
                            var var619: Int;
                            var619 = var126 - var106;
                            var var621: Int;
                            var621 = (var618 < 0 ? -var618 : var618);
                            var var623: Int;
                            var623 = (var619 < 0 ? -var619 : var619);
                            var var624: Bool;
                            var624 = var621 > var623;
                            if (var621 > var623) {
                                var611 = var117;
                                var612 = var106;
                                var613 = var137;
                                var614 = var126;
                            }
                            if (var613 < var611) {
                                var var625: Int;
                                var625 = var611;
                                var611 = var613;
                                var613 = var625;
                                var var626: Int;
                                var626 = var612;
                                var612 = var614;
                                var614 = var626;
                            }
                            var var627: Int;
                            var627 = var613 - var611;
                            var var628: Int;
                            var628 = var614 - var612;
                            var var632: Int;
                            var632 = Math.floor((var614 - var612 < 0 ? -var628 : var628));
                            var var636: Int;
                            var636 = Math.floor(var627 / 2.0);
                            var var637: Int;
                            var637 = var612;
                            var var638: Int;
                            var638 = (var612 < var614 ? 1 : -1);
                            var var639: Bool;
                            var639 = true;
                            if (var624) {
                                var var642: Int;
                                var642 = var613 + 1;
                                for (var643 in var611...var642) {
                                    if (!var66(var637, var643)) {
                                        var639 = false;
                                        break;
                                    }
                                    var var646: Int;
                                    var646 = var636 - var632;
                                    var636 = var646;
                                    if (var646 < 0) {
                                        var637 += var638;
                                        var636 += var627;
                                    }
                                }
                            } else {
                                var var652: Int;
                                var652 = var613 + 1;
                                for (var653 in var611...var652) {
                                    if (!var66(var653, var637)) {
                                        var639 = false;
                                        break;
                                    }
                                    var var656: Int;
                                    var656 = var636 - var632;
                                    var636 = var656;
                                    if (var656 < 0) {
                                        var637 += var638;
                                        var636 += var627;
                                    }
                                }
                            }
                            var99 = var639;
                        } else {
                            var99 = false;
                        }
                    }
                }
                if (!var99) {
                    continue;
                }
                var var661: Float;
                if (e == null) {
                    var661 = 99999.0;
                } else {
                    var var663: Float;
                    if (e == null) {
                        var663 = 99999.0;
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var668: Float;
                        var668 = cx5 + this.xr;
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var673: Float;
                        var673 = var668 - (eCx6 + e.xr);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var677: Float;
                        var677 = cy5 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var679: Float;
                        var679 = var677 - 0.020833333333333332 * this.hei;
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var683: Float;
                        var683 = eCy6 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var686: Float;
                        var686 = var679 - (var683 - 0.020833333333333332 * e.hei);
                        var663 = var673 * var673 + var686 * var686;
                    }
                    var661 = Math.sqrt(var663);
                }
                minDist = var661 - 4.0;
            }
            if (minDist > 10.0) {
                minDist = 10.0;
            }
            if (minDist < 0.0) {
                minDist = 0.0;
            }
            this.sprAdd.alpha = 1.0 - minDist / 10.0;
            this.glowAdd.alpha = this.sprAdd.alpha * 0.5;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.EliteShrine.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.EliteShrine.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.used ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.lMob);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("used");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lMob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Mob"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.EliteShrine.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.used = __ctx.input.get(__ctx.inPos++) != 0;
        this.lMob = (cast __ctx.getRef(Pkg_level_LevelTypes_Mob, Pkg_level_LevelTypes_Mob.__clid) : Pkg_level_LevelTypes_Mob);
    }
}
