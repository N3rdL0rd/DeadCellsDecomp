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
        var var15: LevelMap = (this._level == null ? null : this._level.map);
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
        var __dcNs: Null<Bool> = null;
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
        var hSprite: HSprite = new HSprite(Assets.common, "EliteTombstoneLight", var34);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var36, Float);
        pivot2.centerFactorY = cast(var38, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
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
        var hSprite2: HSprite = new HSprite(Assets.fx, "fxGlowRed", var51);
        if (spr3 != null) {
            spr3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var53, Float);
        pivot3.centerFactorY = cast(var24, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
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
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprAdd.alpha; }, function(_setV: Dynamic): Void { this.sprAdd.alpha = cast(_setV, Float); }, null, 0.0, TType.TZigZag, 1600.0);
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
                var var23: User = (this._level == null ? null : this._level.game.user);
                var canSpawnEvents2: Bool;
                canSpawnEvents2 = var23.game.canSpawnEvents();
                if (canSpawnEvents2) {
                    var var49: User = (this._level == null ? null : this._level.game.user);
                    var hasRevealedItem2: Bool;
                    hasRevealedItem2 = var49.itemMeta.hasRevealedItem("SlayTheSpire");
                    if (!hasRevealedItem2) {
                        var var54: User = (this._level == null ? null : this._level.game.user);
                        var hasBlueprint2: Bool;
                        hasBlueprint2 = var54.game.hero.hasBlueprint("SlayTheSpire");
                        if (!hasBlueprint2) {
                            var var61: User = (this._level == null ? null : this._level.game.user);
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
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        var121 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                var121 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                var121 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                var121 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                var121 = tr0Var662;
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
                var var99: Bool;
                var ray0Var165: LevelMap;
                var ray0Var27: LevelMap;
                var ray0Var251: LevelMap;
                var ray0Var267: LevelMap;
                var ray0Var40: LevelMap;
                var ray0Var358: LevelMap;
                var ray0Var390: Int;
                var ray0Var651: Int;
                var ray0RtFlag0:Bool = false;
                var ray0RtLimit0:Null<Int> = null;
                var ray0RtOwner0:Entity = this;
                var ray0Var24: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var ray0Var22: LevelMap = (this._level == null ? null : this._level.map);
                    var ray0HCx: Int = e.cx;
                    var ray0HCy: Int = e.cy;
                    ray0Var24 = ray0Var22.hasColl(ray0HCx, ray0HCy);
                } else {
                    ray0Var24 = false;
                }
                if (ray0Var24) {
                    var99 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var ray0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var ray0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var ray0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var ray0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (ray0RtLimit0 != null) {
                        var ray0Var163: Int = ray0Var132;
                        var ray0Var34: Int = ray0Var140;
                        var ray0Var35: Int = ray0Var149;
                        var ray0Var36: Int = ray0Var162;
                        if ((this : Entity)._level == null) {
                            ray0Var165 = null;
                        } else {
                            ray0Var165 = (this : Entity)._level.map;
                        }
                        var ray0Var42: Bool;
                        if (!(ray0Var132 >= 0 && ray0Var132 < ray0Var165.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var165.hei) || ray0Var165.hasColl(ray0Var132, ray0Var140) && ray0Var165.collisions[ray0Var132 + ray0Var140 * ray0Var165.wid] & 4 == 0) {
                            if (ray0RtFlag0) {
                                if ((this : Entity)._level == null) {
                                    ray0Var27 = null;
                                } else {
                                    ray0Var27 = (this : Entity)._level.map;
                                }
                                if (ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var27.hei) {
                                    if (ray0Var27.collisions[ray0Var132 + ray0Var140 * ray0Var27.wid] & 8 != 0) {
                                        if (ray0Var27.hasColl(ray0Var132, ray0Var140 + 1)) {
                                            var ray0RtIndex = ray0Var140 - 1;
                                            ray0Var42 = ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var27.hei && ray0Var27.collisions[ray0Var132 + (ray0RtIndex) * ray0Var27.wid] & 512 != 0;
                                        } else {
                                            ray0Var42 = true;
                                        }
                                    } else {
                                        ray0Var42 = false;
                                    }
                                } else {
                                    ray0Var42 = false;
                                }
                            } else {
                                ray0Var42 = false;
                            }
                        } else {
                            ray0Var42 = true;
                        }
                        var ray0Var45: Bool;
                        if (!ray0Var42) {
                            if ((this : Entity)._level == null) {
                                ray0Var251 = null;
                            } else {
                                ray0Var251 = (this : Entity)._level.map;
                            }
                            var ray0Var253: Int = cast(ray0RtLimit0, Int);
                            var ray0Var256: Int = ray0Var132 + ray0Var140 * ray0Var251.wid;
                            if (ray0Var256 >= ray0Var251.fastSpots.length) {
                                ray0Var45 = false;
                            } else {
                                var ray0Var46: SpotFlags = ray0Var251.fastSpots[ray0Var256];
                                if (ray0Var46 != null && (ray0Var253 > 31 ? ray0Var46.high : ray0Var46.low) & 1 << ray0Var253 != 0) { ray0Var45 = true; } else { ray0Var45 = false; }
                            }
                        } else {
                            ray0Var45 = true;
                        }
                        var ray0Var377: Bool;
                        if (ray0Var45) {
                            if ((this : Entity)._level == null) {
                                ray0Var267 = null;
                            } else {
                                ray0Var267 = (this : Entity)._level.map;
                            }
                            var ray0Var49: Bool;
                            if (!(ray0Var149 >= 0 && ray0Var149 < ray0Var267.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var267.hei) || ray0Var267.hasColl(ray0Var149, ray0Var162) && ray0Var267.collisions[ray0Var149 + ray0Var162 * ray0Var267.wid] & 4 == 0) {
                                if (ray0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        ray0Var40 = null;
                                    } else {
                                        ray0Var40 = (this : Entity)._level.map;
                                    }
                                    if (ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var40.hei) {
                                        if (ray0Var40.collisions[ray0Var149 + ray0Var162 * ray0Var40.wid] & 8 != 0) {
                                            if (ray0Var40.hasColl(ray0Var149, ray0Var162 + 1)) {
                                                var ray0RtIndex = ray0Var162 - 1;
                                                ray0Var49 = ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var40.hei && ray0Var40.collisions[ray0Var149 + (ray0RtIndex) * ray0Var40.wid] & 512 != 0;
                                            } else {
                                                ray0Var49 = true;
                                            }
                                        } else {
                                            ray0Var49 = false;
                                        }
                                    } else {
                                        ray0Var49 = false;
                                    }
                                } else {
                                    ray0Var49 = false;
                                }
                            } else {
                                ray0Var49 = true;
                            }
                            var ray0Var50: Bool;
                            if (!ray0Var49) {
                                if ((this : Entity)._level == null) {
                                    ray0Var358 = null;
                                } else {
                                    ray0Var358 = (this : Entity)._level.map;
                                }
                                var ray0Var360: Int = cast(ray0RtLimit0, Int);
                                var ray0Var363: Int = ray0Var149 + ray0Var162 * ray0Var358.wid;
                                if (ray0Var363 >= ray0Var358.fastSpots.length) {
                                    ray0Var50 = false;
                                } else {
                                    var ray0Var368: SpotFlags = ray0Var358.fastSpots[ray0Var363];
                                    if (ray0Var368 != null && (ray0Var360 > 31 ? ray0Var368.high : ray0Var368.low) & 1 << ray0Var360 != 0) { ray0Var50 = true; } else { ray0Var50 = false; }
                                }
                            } else {
                                ray0Var50 = true;
                            }
                            ray0Var377 = !ray0Var50;
                        } else {
                            ray0Var377 = true;
                        }
                        if (ray0Var377) {
                            var99 = false;
                        } else {
                            var ray0Var380: Int = ray0Var162 - ray0Var140;
                            var ray0Var381: Int = ray0Var149 - ray0Var132;
                            var ray0Var383: Int = (ray0Var380 < 0 ? -ray0Var380 : ray0Var380);
                            var ray0Var385: Int = (ray0Var381 < 0 ? -ray0Var381 : ray0Var381);
                            var ray0Var386: Bool = ray0Var383 > ray0Var385;
                            if (ray0Var386) {
                                ray0Var163 = ray0Var140;
                                ray0Var34 = ray0Var132;
                                ray0Var35 = ray0Var162;
                                ray0Var36 = ray0Var149;
                            }
                            if (ray0Var35 < ray0Var163) {
                                var ray0Var387: Int = ray0Var163;
                                ray0Var163 = ray0Var35;
                                ray0Var35 = ray0Var387;
                                var ray0Var388: Int = ray0Var34;
                                ray0Var34 = ray0Var36;
                                ray0Var36 = ray0Var388;
                            }
                            var ray0Var389: Int = ray0Var35 - ray0Var163;
                            var ray0Var390: Int = ray0Var36 - ray0Var34;
                            var ray0Var392T: Int = (ray0Var390 < 0 ? -ray0Var390 : ray0Var390);
                            var ray0Var392: Int = Math.floor(ray0Var392T);
                            var ray0Var396: Int = Math.floor(ray0Var389 / 2.0);
                            var ray0Var54: Int = ray0Var34;
                            var ray0Var55: Int = (ray0Var34 < ray0Var36 ? 1 : -1);
                            var ray0Var397: Bool = true;
                            if (ray0Var386) {
                                for (ray0Var398 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var400: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var63: Bool;
                                    if (!(ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei) || (ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei ? ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 1 != 0 : true) && ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var433: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var433.hei) {
                                                if (ray0Var433.collisions[ray0Var54 + ray0Var398 * ray0Var433.wid] & 8 != 0) {
                                                    if (ray0Var433.hasColl(ray0Var54, ray0Var398 + 1)) {
                                                        var ray0RtIndex = ray0Var398 - 1;
                                                        ray0Var63 = ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var433.hei && ray0Var433.collisions[ray0Var54 + (ray0RtIndex) * ray0Var433.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var63 = true;
                                                    }
                                                } else {
                                                    ray0Var63 = false;
                                                }
                                            } else {
                                                ray0Var63 = false;
                                            }
                                        } else {
                                            ray0Var63 = false;
                                        }
                                    } else {
                                        ray0Var63 = true;
                                    }
                                    var ray0Var65: Bool;
                                    if (!ray0Var63) {
                                        var ray0Var487: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var489: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var492: Int = ray0Var54 + ray0Var398 * ray0Var487.wid;
                                        if (ray0Var492 >= ray0Var487.fastSpots.length) {
                                            ray0Var65 = false;
                                        } else {
                                            var ray0Var497: SpotFlags = ray0Var487.fastSpots[ray0Var492];
                                            if (ray0Var497 != null && (ray0Var489 > 31 ? ray0Var497.high : ray0Var497.low) & 1 << ray0Var489 != 0) { ray0Var65 = true; } else { ray0Var65 = false; }
                                        }
                                    } else {
                                        ray0Var65 = true;
                                    }
                                    if (!ray0Var65) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            } else {
                                for (ray0Var514 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var516: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var607: Bool;
                                    if (!(ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei) || (ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei ? ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 1 != 0 : true) && ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var552: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var552.hei) {
                                                if (ray0Var552.collisions[ray0Var514 + ray0Var54 * ray0Var552.wid] & 8 != 0) {
                                                    if (ray0Var552.hasColl(ray0Var514, ray0Var54 + 1)) {
                                                        var ray0RtIndex = ray0Var54 - 1;
                                                        ray0Var607 = ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var552.hei && ray0Var552.collisions[ray0Var514 + (ray0RtIndex) * ray0Var552.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var607 = true;
                                                    }
                                                } else {
                                                    ray0Var607 = false;
                                                }
                                            } else {
                                                ray0Var607 = false;
                                            }
                                        } else {
                                            ray0Var607 = false;
                                        }
                                    } else {
                                        ray0Var607 = true;
                                    }
                                    var ray0Var617: Bool;
                                    if (!ray0Var607) {
                                        var ray0Var609: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var611: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var614: Int = ray0Var514 + ray0Var54 * ray0Var609.wid;
                                        if (ray0Var614 >= ray0Var609.fastSpots.length) {
                                            ray0Var617 = false;
                                        } else {
                                            var ray0Var620: SpotFlags = ray0Var609.fastSpots[ray0Var614];
                                            if (ray0Var620 != null && (ray0Var611 > 31 ? ray0Var620.high : ray0Var620.low) & 1 << ray0Var611 != 0) { ray0Var617 = true; } else { ray0Var617 = false; }
                                        }
                                    } else {
                                        ray0Var617 = true;
                                    }
                                    if (!ray0Var617) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            }
                            var99 = ray0Var397;
                        }
                    } else {
                        var ray0Var634: Int = ray0Var132;
                        var ray0Var635: Int = ray0Var140;
                        var ray0Var636: Int = ray0Var149;
                        var ray0Var637: Int = ray0Var162;
                        var ray0Var66: ((Int, Int) -> Bool) = (ray0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(ray0Var66(ray0Var132, ray0Var140) && ray0Var66(ray0Var149, ray0Var162))) {
                            var99 = false;
                        } else {
                            var ray0Var641: Int = ray0Var162 - ray0Var140;
                            var ray0Var642: Int = ray0Var149 - ray0Var132;
                            var ray0Var644: Int = (ray0Var641 < 0 ? -ray0Var641 : ray0Var641);
                            var ray0Var646: Int = (ray0Var642 < 0 ? -ray0Var642 : ray0Var642);
                            var ray0Var647: Bool = ray0Var644 > ray0Var646;
                            if (ray0Var647) {
                                ray0Var634 = ray0Var140;
                                ray0Var635 = ray0Var132;
                                ray0Var636 = ray0Var162;
                                ray0Var637 = ray0Var149;
                            }
                            if (ray0Var636 < ray0Var634) {
                                var ray0Var648: Int = ray0Var634;
                                ray0Var634 = ray0Var636;
                                ray0Var636 = ray0Var648;
                                var ray0Var649: Int = ray0Var635;
                                ray0Var635 = ray0Var637;
                                ray0Var637 = ray0Var649;
                            }
                            var ray0Var650: Int = ray0Var636 - ray0Var634;
                            var ray0Var651: Int = ray0Var637 - ray0Var635;
                            var ray0Var655T: Int = (ray0Var651 < 0 ? -ray0Var651 : ray0Var651);
                            var ray0Var655: Int = Math.floor(ray0Var655T);
                            var ray0Var659: Int = Math.floor(ray0Var650 / 2.0);
                            var ray0Var660: Int = ray0Var635;
                            var ray0Var661: Int = (ray0Var635 < ray0Var637 ? 1 : -1);
                            var ray0Var662: Bool = true;
                            if (ray0Var647) {
                                for (ray0Var666 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var660, ray0Var666)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            } else {
                                for (ray0Var676 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var676, ray0Var660)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            }
                            var99 = ray0Var662;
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
