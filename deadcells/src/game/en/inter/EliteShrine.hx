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
        var var15: LevelMap;
        var var42: Bool;
        super(lvl, x, y);
        if (m == null) {
        }
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        this.used = false;
        super.set_team(this._level.teamHero);
        this.lMob = m;
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.map;
        }
        var var18: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var15.infos.flagsProps;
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
        var cdInst: tool.Cooldown.CdInst;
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
        var var113: Float = Math.ffloor(1.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(874512384);
        if (get2 == null || !(var113 < get2.frames) || !false) {
            if (var113 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var113;
                } else {
                    cdInst = new tool.Cooldown.CdInst(874512384, var113);
                    cd2.fastCheck.set(874512384, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var var23: User;
        var canSpawnEvents2: Bool;
        var var49: User;
        var hasRevealedItem2: Bool;
        var var54: User;
        var hasBlueprint2: Bool;
        var var61: User;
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
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.game.user;
                }
                canSpawnEvents2 = var23.game.canSpawnEvents();
                if (canSpawnEvents2) {
                    if (this._level == null) {
                        var49 = null;
                    } else {
                        var49 = this._level.game.user;
                    }
                    hasRevealedItem2 = var49.itemMeta.hasRevealedItem("SlayTheSpire");
                    if (!hasRevealedItem2) {
                        if (this._level == null) {
                            var54 = null;
                        } else {
                            var54 = this._level.game.user;
                        }
                        hasBlueprint2 = var54.game.hero.hasBlueprint("SlayTheSpire");
                        if (!hasBlueprint2) {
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
        var var13: Float;
        var var68: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var70: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var74: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var78: Float;
        var hei2: Float;
        var var80: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var84: Float;
        var eHei: Float;
        var var87: Float;
        var var27: Bool;
        var var25: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var eCx4: Int;
        var var111: Int;
        var eCy4: Int;
        var var121: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var130: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var136: Float;
        var hei3: Float;
        var var143: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var152: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var158: Float;
        var eHei2: Float;
        var var165: Int;
        var var166: Int;
        var var37: Int;
        var var38: Int;
        var var39: Int;
        var var168: LevelMap;
        var wid3: Int;
        var var187: Bool;
        var wid5: Int;
        var var30: LevelMap;
        var var45: Bool;
        var var254: LevelMap;
        var var256: Int;
        var wid6: Int;
        var var259: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var266: Int;
        var var272: LevelMap;
        var wid7: Int;
        var var294: Bool;
        var wid8: Int;
        var var43: LevelMap;
        var var49: Bool;
        var var363: LevelMap;
        var var365: Int;
        var wid9: Int;
        var var368: Int;
        var var50: Bool;
        var var373: SpotFlags;
        var var377: Int;
        var var382: Bool;
        var var385: Int;
        var var386: Int;
        var var388: Int;
        var var390: Int;
        var var391: Bool;
        var var392: Int;
        var var393: Int;
        var var394: Int;
        var var395: Int;
        var var397: Int;
        var var401: Int;
        var var54: Int;
        var var55: Int;
        var var402: Bool;
        var var57: Int;
        var var405: LevelMap;
        var wid4: Int;
        var var424: Bool;
        var wid10: Int;
        var var438: LevelMap;
        var var63: Bool;
        var var492: LevelMap;
        var var494: Int;
        var wid11: Int;
        var var497: Int;
        var var65: Bool;
        var var502: SpotFlags;
        var var506: Int;
        var var512: Int;
        var var518: Int;
        var var521: LevelMap;
        var wid12: Int;
        var var543: Bool;
        var wid13: Int;
        var var557: LevelMap;
        var var612: Bool;
        var var614: LevelMap;
        var var616: Int;
        var wid14: Int;
        var var619: Int;
        var var622: Bool;
        var var625: SpotFlags;
        var var629: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var var66: ((Int, Int) -> Bool);
        var var646: Int;
        var var647: Int;
        var var649: Int;
        var var651: Int;
        var var652: Bool;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var660: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var667: Bool;
        var var670: Int;
        var var674: Int;
        var var680: Int;
        var var684: Int;
        super.fixedUpdate();
        if (!this.used) {
            for (e in this._team.members) {
                if (e == null) {
                    var13 = 99999.0;
                } else {
                    if (e == null) {
                        var68 = 99999.0;
                    } else {
                        cx2 = this.cx;
                        cx3 = this.cx;
                        xr2 = this.xr;
                        var70 = cx3 + this.xr;
                        eCx = e.cx;
                        eCx2 = e.cx;
                        eXr = e.xr;
                        var74 = var70 - (eCx2 + e.xr);
                        cy2 = this.cy;
                        cy3 = this.cy;
                        yr2 = this.yr;
                        var78 = cy3 + this.yr;
                        hei2 = this.hei;
                        var80 = var78 - 0.020833333333333332 * this.hei;
                        eCy = e.cy;
                        eCy2 = e.cy;
                        eYr = e.yr;
                        var84 = eCy2 + e.yr;
                        eHei = e.hei;
                        var87 = var80 - (var84 - 0.020833333333333332 * e.hei);
                        var68 = var74 * var74 + var87 * var87;
                    }
                    var13 = Math.sqrt(var68);
                }
                if (var13 <= 8.0) {
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var27 = false;
                    } else {
                        if (this._level == null) {
                            var25 = null;
                        } else {
                            var25 = this._level.map;
                        }
                        eCx3 = e.cx;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var25.wid && eCy3 >= 0 && eCy3 < var25.hei) {
                            wid2 = var25.wid;
                            var27 = var25.collisions[eCx3 + eCy3 * var25.wid] & 1 != 0;
                        } else {
                            var27 = true;
                        }
                    }
                    if (var27) {
                        eCx4 = e.cx;
                        var111 = (e.cx : Int) - 1;
                        eCy4 = e.cy;
                        var121 = super.sightCheckCase(var111, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx4 = this.cx;
                        cx5 = this.cx;
                        xr3 = this.xr;
                        var130 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr3 = this.yr;
                        var136 = (cy5 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var143 = Std.int((var136 - this.hei * 0.5) / 24.0);
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var152 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var158 = (eCy6 + e.yr) * 24.0;
                        eHei2 = e.hei;
                        var165 = Std.int((var158 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var166 = var130;
                            var37 = var143;
                            var38 = var152;
                            var39 = var165;
                            if (this._level == null) {
                                var168 = null;
                            } else {
                                var168 = this._level.map;
                            }
                            if (var130 >= 0 && var130 < var168.wid && var143 >= 0 && var143 < var168.hei) {
                                if (var130 >= 0 && var130 < var168.wid && var143 >= 0 && var143 < var168.hei) {
                                    wid3 = var168.wid;
                                    var187 = var168.collisions[var130 + var143 * var168.wid] & 1 != 0;
                                } else {
                                    var187 = true;
                                }
                                if (var187) {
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
                            if (!var45) {
                                if (this._level == null) {
                                    var254 = null;
                                } else {
                                    var254 = this._level.map;
                                }
                                var256 = cast(null, Int);
                                wid6 = var254.wid;
                                var259 = var130 + var143 * var254.wid;
                                if (var259 >= var254.fastSpots.length) {
                                    var47 = false;
                                } else {
                                    var48 = var254.fastSpots[var259];
                                    if (var48 != null) {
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
                            if (var47) {
                                if (this._level == null) {
                                    var272 = null;
                                } else {
                                    var272 = this._level.map;
                                }
                                if (var152 >= 0 && var152 < var272.wid && var165 >= 0 && var165 < var272.hei) {
                                    if (var152 >= 0 && var152 < var272.wid && var165 >= 0 && var165 < var272.hei) {
                                        wid7 = var272.wid;
                                        var294 = var272.collisions[var152 + var165 * var272.wid] & 1 != 0;
                                    } else {
                                        var294 = true;
                                    }
                                    if (var294) {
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
                                if (!var49) {
                                    if (this._level == null) {
                                        var363 = null;
                                    } else {
                                        var363 = this._level.map;
                                    }
                                    var365 = cast(null, Int);
                                    wid9 = var363.wid;
                                    var368 = var152 + var165 * var363.wid;
                                    if (var368 >= var363.fastSpots.length) {
                                        var50 = false;
                                    } else {
                                        var373 = var363.fastSpots[var368];
                                        if (var373 != null) {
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
                                var385 = var165 - var143;
                                var386 = var152 - var130;
                                var388 = (var385 < 0 ? -var385 : var385);
                                var390 = (var386 < 0 ? -var386 : var386);
                                var391 = var388 > var390;
                                if (var388 > var390) {
                                    var166 = var143;
                                    var37 = var130;
                                    var38 = var165;
                                    var39 = var152;
                                }
                                if (var38 < var166) {
                                    var392 = var166;
                                    var166 = var38;
                                    var38 = var392;
                                    var393 = var37;
                                    var37 = var39;
                                    var39 = var393;
                                }
                                var394 = var38 - var166;
                                var395 = var39 - var37;
                                var397 = Math.floor((var39 - var37 < 0 ? -var395 : var395));
                                var401 = Math.floor(var394 / 2.0);
                                var54 = var37;
                                var55 = (var37 < var39 ? 1 : -1);
                                var402 = true;
                                if (var391) {
                                    var57 = var38 + 1;
                                    for (var403 in var166...var57) {
                                        if (this._level == null) {
                                            var405 = null;
                                        } else {
                                            var405 = this._level.map;
                                        }
                                        if (var54 >= 0 && var54 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                            if (var54 >= 0 && var54 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                                wid4 = var405.wid;
                                                var424 = var405.collisions[var54 + var403 * var405.wid] & 1 != 0;
                                            } else {
                                                var424 = true;
                                            }
                                            if (var424) {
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
                                        if (!var63) {
                                            if (this._level == null) {
                                                var492 = null;
                                            } else {
                                                var492 = this._level.map;
                                            }
                                            var494 = cast(null, Int);
                                            wid11 = var492.wid;
                                            var497 = var54 + var403 * var492.wid;
                                            if (var497 >= var492.fastSpots.length) {
                                                var65 = false;
                                            } else {
                                                var502 = var492.fastSpots[var497];
                                                if (var502 != null) {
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
                                        var512 = var401 - var397;
                                        var401 = var512;
                                        if (var512 < 0) {
                                            var54 += var55;
                                            var401 += var394;
                                        }
                                    }
                                } else {
                                    var518 = var38 + 1;
                                    for (var519 in var166...var518) {
                                        if (this._level == null) {
                                            var521 = null;
                                        } else {
                                            var521 = this._level.map;
                                        }
                                        if (var519 >= 0 && var519 < var521.wid && var54 >= 0 && var54 < var521.hei) {
                                            if (var519 >= 0 && var519 < var521.wid && var54 >= 0 && var54 < var521.hei) {
                                                wid12 = var521.wid;
                                                var543 = var521.collisions[var519 + var54 * var521.wid] & 1 != 0;
                                            } else {
                                                var543 = true;
                                            }
                                            if (var543) {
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
                                        if (!var612) {
                                            if (this._level == null) {
                                                var614 = null;
                                            } else {
                                                var614 = this._level.map;
                                            }
                                            var616 = cast(null, Int);
                                            wid14 = var614.wid;
                                            var619 = var519 + var54 * var614.wid;
                                            if (var619 >= var614.fastSpots.length) {
                                                var622 = false;
                                            } else {
                                                var625 = var614.fastSpots[var619];
                                                if (var625 != null) {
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
                            var639 = var130;
                            var640 = var143;
                            var641 = var152;
                            var642 = var165;
                            if (false) {
                                var66 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var66 = this.isPositionEmpty;
                            }
                            if (var66(var130, var143) && var66(var152, var165)) {
                                var646 = var165 - var143;
                                var647 = var152 - var130;
                                var649 = (var646 < 0 ? -var646 : var646);
                                var651 = (var647 < 0 ? -var647 : var647);
                                var652 = var649 > var651;
                                if (var649 > var651) {
                                    var639 = var143;
                                    var640 = var130;
                                    var641 = var165;
                                    var642 = var152;
                                }
                                if (var641 < var639) {
                                    var653 = var639;
                                    var639 = var641;
                                    var641 = var653;
                                    var654 = var640;
                                    var640 = var642;
                                    var642 = var654;
                                }
                                var655 = var641 - var639;
                                var656 = var642 - var640;
                                var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
                                var664 = Math.floor(var655 / 2.0);
                                var665 = var640;
                                var666 = (var640 < var642 ? 1 : -1);
                                var667 = true;
                                if (var652) {
                                    var670 = var641 + 1;
                                    for (var671 in var639...var670) {
                                        if (!var66(var665, var671)) {
                                            var667 = false;
                                            break;
                                        }
                                        var674 = var664 - var660;
                                        var664 = var674;
                                        if (var674 < 0) {
                                            var665 += var666;
                                            var664 += var655;
                                        }
                                    }
                                } else {
                                    var680 = var641 + 1;
                                    for (var681 in var639...var680) {
                                        if (!var66(var681, var665)) {
                                            var667 = false;
                                            break;
                                        }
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
        var var21: Bool;
        var var19: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var wid2: Int;
        var eCx2: Int;
        var var89: Int;
        var eCy2: Int;
        var var99: Bool;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var106: Int;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var111: Float;
        var hei3: Float;
        var var117: Int;
        var eCx3: Int;
        var eCx4: Float;
        var eXr: Float;
        var var126: Int;
        var eCy3: Int;
        var eCy4: Float;
        var eYr: Float;
        var var131: Float;
        var eHei2: Float;
        var var137: Int;
        var var138: Int;
        var var37: Int;
        var var38: Int;
        var var39: Int;
        var var140: LevelMap;
        var wid3: Int;
        var var159: Bool;
        var wid5: Int;
        var var24: LevelMap;
        var var45: Bool;
        var var226: LevelMap;
        var var228: Int;
        var wid6: Int;
        var var231: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var238: Int;
        var var244: LevelMap;
        var wid7: Int;
        var var266: Bool;
        var wid8: Int;
        var var43: LevelMap;
        var var49: Bool;
        var var335: LevelMap;
        var var337: Int;
        var wid9: Int;
        var var340: Int;
        var var50: Bool;
        var var345: SpotFlags;
        var var349: Int;
        var var354: Bool;
        var var357: Int;
        var var358: Int;
        var var360: Int;
        var var362: Int;
        var var363: Bool;
        var var364: Int;
        var var365: Int;
        var var366: Int;
        var var367: Int;
        var var369: Int;
        var var373: Int;
        var var54: Int;
        var var55: Int;
        var var374: Bool;
        var var57: Int;
        var var377: LevelMap;
        var wid4: Int;
        var var396: Bool;
        var wid10: Int;
        var var410: LevelMap;
        var var63: Bool;
        var var464: LevelMap;
        var var466: Int;
        var wid11: Int;
        var var469: Int;
        var var65: Bool;
        var var474: SpotFlags;
        var var478: Int;
        var var484: Int;
        var var490: Int;
        var var493: LevelMap;
        var wid12: Int;
        var var515: Bool;
        var wid13: Int;
        var var529: LevelMap;
        var var584: Bool;
        var var586: LevelMap;
        var var588: Int;
        var wid14: Int;
        var var591: Int;
        var var594: Bool;
        var var597: SpotFlags;
        var var601: Int;
        var var607: Int;
        var var611: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var66: ((Int, Int) -> Bool);
        var var618: Int;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var624: Bool;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Int;
        var var632: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var639: Bool;
        var var642: Int;
        var var646: Int;
        var var652: Int;
        var var656: Int;
        var var661: Float;
        var var663: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var668: Float;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var673: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var677: Float;
        var hei2: Float;
        var var679: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var683: Float;
        var eHei: Float;
        var var686: Float;
        super.postUpdate();
        if (!this.used) {
            var minDist: Float = Math.POSITIVE_INFINITY;
            for (e in this._team.members) {
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var21 = false;
                } else {
                    if (this._level == null) {
                        var19 = null;
                    } else {
                        var19 = this._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var19.wid && eCy >= 0 && eCy < var19.hei) {
                        wid2 = var19.wid;
                        var21 = var19.collisions[eCx + eCy * var19.wid] & 1 != 0;
                    } else {
                        var21 = true;
                    }
                }
                if (var21) {
                    eCx2 = e.cx;
                    var89 = (e.cx : Int) - 1;
                    eCy2 = e.cy;
                    var99 = super.sightCheckCase(var89, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    cx3 = this.cx;
                    cx2 = this.cx;
                    xr2 = this.xr;
                    var106 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    cy2 = this.cy;
                    cy3 = this.cy;
                    yr2 = this.yr;
                    var111 = (cy3 + this.yr) * 24.0;
                    hei3 = this.hei;
                    var117 = Std.int((var111 - this.hei * 0.5) / 24.0);
                    eCx3 = e.cx;
                    eCx4 = e.cx;
                    eXr = e.xr;
                    var126 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                    eCy3 = e.cy;
                    eCy4 = e.cy;
                    eYr = e.yr;
                    var131 = (eCy4 + e.yr) * 24.0;
                    eHei2 = e.hei;
                    var137 = Std.int((var131 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var138 = var106;
                        var37 = var117;
                        var38 = var126;
                        var39 = var137;
                        if (this._level == null) {
                            var140 = null;
                        } else {
                            var140 = this._level.map;
                        }
                        if (var106 >= 0 && var106 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                            if (var106 >= 0 && var106 < var140.wid && var117 >= 0 && var117 < var140.hei) {
                                wid3 = var140.wid;
                                var159 = var140.collisions[var106 + var117 * var140.wid] & 1 != 0;
                            } else {
                                var159 = true;
                            }
                            if (var159) {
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
                        if (!var45) {
                            if (this._level == null) {
                                var226 = null;
                            } else {
                                var226 = this._level.map;
                            }
                            var228 = cast(null, Int);
                            wid6 = var226.wid;
                            var231 = var106 + var117 * var226.wid;
                            if (var231 >= var226.fastSpots.length) {
                                var47 = false;
                            } else {
                                var48 = var226.fastSpots[var231];
                                if (var48 != null) {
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
                        if (var47) {
                            if (this._level == null) {
                                var244 = null;
                            } else {
                                var244 = this._level.map;
                            }
                            if (var126 >= 0 && var126 < var244.wid && var137 >= 0 && var137 < var244.hei) {
                                if (var126 >= 0 && var126 < var244.wid && var137 >= 0 && var137 < var244.hei) {
                                    wid7 = var244.wid;
                                    var266 = var244.collisions[var126 + var137 * var244.wid] & 1 != 0;
                                } else {
                                    var266 = true;
                                }
                                if (var266) {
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
                            if (!var49) {
                                if (this._level == null) {
                                    var335 = null;
                                } else {
                                    var335 = this._level.map;
                                }
                                var337 = cast(null, Int);
                                wid9 = var335.wid;
                                var340 = var126 + var137 * var335.wid;
                                if (var340 >= var335.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var345 = var335.fastSpots[var340];
                                    if (var345 != null) {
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
                            var357 = var137 - var117;
                            var358 = var126 - var106;
                            var360 = (var357 < 0 ? -var357 : var357);
                            var362 = (var358 < 0 ? -var358 : var358);
                            var363 = var360 > var362;
                            if (var360 > var362) {
                                var138 = var117;
                                var37 = var106;
                                var38 = var137;
                                var39 = var126;
                            }
                            if (var38 < var138) {
                                var364 = var138;
                                var138 = var38;
                                var38 = var364;
                                var365 = var37;
                                var37 = var39;
                                var39 = var365;
                            }
                            var366 = var38 - var138;
                            var367 = var39 - var37;
                            var369 = Math.floor((var39 - var37 < 0 ? -var367 : var367));
                            var373 = Math.floor(var366 / 2.0);
                            var54 = var37;
                            var55 = (var37 < var39 ? 1 : -1);
                            var374 = true;
                            if (var363) {
                                var57 = var38 + 1;
                                for (var375 in var138...var57) {
                                    if (this._level == null) {
                                        var377 = null;
                                    } else {
                                        var377 = this._level.map;
                                    }
                                    if (var54 >= 0 && var54 < var377.wid && var375 >= 0 && var375 < var377.hei) {
                                        if (var54 >= 0 && var54 < var377.wid && var375 >= 0 && var375 < var377.hei) {
                                            wid4 = var377.wid;
                                            var396 = var377.collisions[var54 + var375 * var377.wid] & 1 != 0;
                                        } else {
                                            var396 = true;
                                        }
                                        if (var396) {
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
                                    if (!var63) {
                                        if (this._level == null) {
                                            var464 = null;
                                        } else {
                                            var464 = this._level.map;
                                        }
                                        var466 = cast(null, Int);
                                        wid11 = var464.wid;
                                        var469 = var54 + var375 * var464.wid;
                                        if (var469 >= var464.fastSpots.length) {
                                            var65 = false;
                                        } else {
                                            var474 = var464.fastSpots[var469];
                                            if (var474 != null) {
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
                                    var484 = var373 - var369;
                                    var373 = var484;
                                    if (var484 < 0) {
                                        var54 += var55;
                                        var373 += var366;
                                    }
                                }
                            } else {
                                var490 = var38 + 1;
                                for (var491 in var138...var490) {
                                    if (this._level == null) {
                                        var493 = null;
                                    } else {
                                        var493 = this._level.map;
                                    }
                                    if (var491 >= 0 && var491 < var493.wid && var54 >= 0 && var54 < var493.hei) {
                                        if (var491 >= 0 && var491 < var493.wid && var54 >= 0 && var54 < var493.hei) {
                                            wid12 = var493.wid;
                                            var515 = var493.collisions[var491 + var54 * var493.wid] & 1 != 0;
                                        } else {
                                            var515 = true;
                                        }
                                        if (var515) {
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
                                    if (!var584) {
                                        if (this._level == null) {
                                            var586 = null;
                                        } else {
                                            var586 = this._level.map;
                                        }
                                        var588 = cast(null, Int);
                                        wid14 = var586.wid;
                                        var591 = var491 + var54 * var586.wid;
                                        if (var591 >= var586.fastSpots.length) {
                                            var594 = false;
                                        } else {
                                            var597 = var586.fastSpots[var591];
                                            if (var597 != null) {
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
                        var611 = var106;
                        var612 = var117;
                        var613 = var126;
                        var614 = var137;
                        if (false) {
                            var66 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var66 = this.isPositionEmpty;
                        }
                        if (var66(var106, var117) && var66(var126, var137)) {
                            var618 = var137 - var117;
                            var619 = var126 - var106;
                            var621 = (var618 < 0 ? -var618 : var618);
                            var623 = (var619 < 0 ? -var619 : var619);
                            var624 = var621 > var623;
                            if (var621 > var623) {
                                var611 = var117;
                                var612 = var106;
                                var613 = var137;
                                var614 = var126;
                            }
                            if (var613 < var611) {
                                var625 = var611;
                                var611 = var613;
                                var613 = var625;
                                var626 = var612;
                                var612 = var614;
                                var614 = var626;
                            }
                            var627 = var613 - var611;
                            var628 = var614 - var612;
                            var632 = Math.floor((var614 - var612 < 0 ? -var628 : var628));
                            var636 = Math.floor(var627 / 2.0);
                            var637 = var612;
                            var638 = (var612 < var614 ? 1 : -1);
                            var639 = true;
                            if (var624) {
                                var642 = var613 + 1;
                                for (var643 in var611...var642) {
                                    if (!var66(var637, var643)) {
                                        var639 = false;
                                        break;
                                    }
                                    var646 = var636 - var632;
                                    var636 = var646;
                                    if (var646 < 0) {
                                        var637 += var638;
                                        var636 += var627;
                                    }
                                }
                            } else {
                                var652 = var613 + 1;
                                for (var653 in var611...var652) {
                                    if (!var66(var653, var637)) {
                                        var639 = false;
                                        break;
                                    }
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
                if (e == null) {
                    var661 = 99999.0;
                } else {
                    if (e == null) {
                        var663 = 99999.0;
                    } else {
                        cx4 = this.cx;
                        cx5 = this.cx;
                        xr3 = this.xr;
                        var668 = cx5 + this.xr;
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var673 = var668 - (eCx6 + e.xr);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr3 = this.yr;
                        var677 = cy5 + this.yr;
                        hei2 = this.hei;
                        var679 = var677 - 0.020833333333333332 * this.hei;
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var683 = eCy6 + e.yr;
                        eHei = e.hei;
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
