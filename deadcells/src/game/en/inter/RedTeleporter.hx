// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import shader.GlowKey;
import ui.hud.MiniMap;
class RedTeleporter extends en.Interactive {
    public static var __eclids: Array<Int> = [23651, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.RedTeleporter);

    public var hasBeenUsed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 72.0;
        this.hasBeenUsed = false;
    }

    public override function initGfx(): Void {
        var var35: LevelMap;
        var var43: Bool;
        var var49: Room;
        var var42: LevelMap;
        var var122: Room;
        var var124: LevelMap;
        var var131: Room;
        var var133: LevelMap;
        var var139: pr.Level;
        var var140: Int;
        var var141: Float;
        var var144: Float;
        var var145: Platform;
        var var153: Float;
        var var157: Float;
        var var165: Float;
        var var169: Null<Bool>;
        super.initGfx();
        super.initSprite(Assets.gameElements, "redTeleporter", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, Assets.gameElements.getNormalMapFromGroup("redTeleporter"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        super.setAffectS(31, 99999.0, 0.0, null);
        var var23: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var23[0] = cast { inner: 16771142, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var23);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
        var l: tool.EntityLight = super.createConfLight("RedTeleporter");
        l.offY = -5.0;
        if (this._level == null) {
            var35 = null;
        } else {
            var35 = this._level.map;
        }
        var var37: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var35.infos.flagsProps;
        if (null != null) {
            var43 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var43 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var37 != null) {
                    var43 = infosFlagsProps.gameplayFlags & 1 << cast(var37, Int) != 0;
                } else {
                    if (null != null) {
                        var43 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var43 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var43 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var35.infos.group != 3 && var35.infos.group != 1) {
            if (this._level == null) {
                var49 = null;
            } else {
                if (this._level == null) {
                    var42 = null;
                } else {
                    var42 = this._level.map;
                }
                var49 = var42.getRoomAt(this.cx, this.cy);
            }
            if (var49 != null) {
                if (this._level == null) {
                    var122 = null;
                } else {
                    if (this._level == null) {
                        var124 = null;
                    } else {
                        var124 = this._level.map;
                    }
                    var122 = var124.getRoomAt(this.cx, this.cy);
                }
                if (var122.rType != "TeleportGate") {
                    if (this._level == null) {
                        var131 = null;
                    } else {
                        if (this._level == null) {
                            var133 = null;
                        } else {
                            var133 = this._level.map;
                        }
                        var131 = var133.getRoomAt(this.cx, this.cy);
                    }
                    if (var131.rType == "Corridor") {
                        var139 = this._level;
                        var140 = this.cx;
                        if (super.get_pf() == null) {
                            var141 = 0.0;
                        } else {
                            var144 = this.cx + this.xr;
                            var145 = super.get_pf();
                            var153 = var144 - (var145.left + var145.wid - 1 + 1);
                            var141 = (var153 < 0.0 ? -var153 : var153);
                        }
                        if (super.get_pf() == null) {
                            var157 = 0.0;
                        } else {
                            var165 = this.cx + this.xr - super.get_pf().left;
                            var157 = (var165 < 0.0 ? -var165 : var165);
                        }
                        var169 = true;
                        if (var169 == null) {
                            var169 = false;
                        }
                        (new en.inter.DarknessRemover(var139, var140 + 2 * (var157 < var141 ? 1 : -1), this.cy, cast 3, var169)).init();
                    }
                } else {
                    var139 = this._level;
                    var140 = this.cx;
                    if (super.get_pf() == null) {
                        var141 = 0.0;
                    } else {
                        var144 = this.cx + this.xr;
                        var145 = super.get_pf();
                        var153 = var144 - (var145.left + var145.wid - 1 + 1);
                        var141 = (var153 < 0.0 ? -var153 : var153);
                    }
                    if (super.get_pf() == null) {
                        var157 = 0.0;
                    } else {
                        var165 = this.cx + this.xr - super.get_pf().left;
                        var157 = (var165 < 0.0 ? -var165 : var165);
                    }
                    var169 = true;
                    if (var169 == null) {
                        var169 = false;
                    }
                    (new en.inter.DarknessRemover(var139, var140 + 2 * (var157 < var141 ? 1 : -1), this.cy, cast 3, var169)).init();
                }
            }
        }
    }

    public override function minimapTracking(): Void {
        var var3: LevelMap;
        var var9: User;
        var var21: Room;
        var var40: LevelMap;
        var var47: Room;
        var var49: LevelMap;
        var var55: Int;
        var var57: Room;
        var var59: LevelMap;
        var cPoint: tool.CPoint;
        var minimap2: MiniMap;
        var cy2: Int;
        super.minimapTracking();
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var hasMarker2: Bool = var3.hasMarker("NoMinimap", this.cx, this.cy);
        if (!hasMarker2) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.game.user;
            }
            if (var9.itemMeta.hasPermanentItem("TeleportKey")) {
                HUD.ME.minimap.track(this, 15540223, "minimapRune", null, null, null, null, null);
            }
            if (this.hasBeenUsed) {
                if (this._level == null) {
                    var21 = null;
                } else {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    var21 = var40.getRoomAt(this.cx, this.cy);
                }
                for (m in var21.getMarkersOfType("RedTeleporter")) {
                    if (this._level == null) {
                        var47 = null;
                    } else {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var47 = var49.getRoomAt(this.cx, this.cy);
                    }
                    var55 = var47.x + m.cx;
                    if (this._level == null) {
                        var57 = null;
                    } else {
                        if (this._level == null) {
                            var59 = null;
                        } else {
                            var59 = this._level.map;
                        }
                        var57 = var59.getRoomAt(this.cx, this.cy);
                    }
                    cPoint = new tool.CPoint(var55, var57.y + m.cy);
                    if (cPoint != null && cPoint.cx == this.cx && cPoint.cy == this.cy) {
                        continue;
                    }
                    this.hasBeenUsed = true;
                    minimap2 = HUD.ME.minimap;
                    cy2 = cPoint.cy;
                    minimap2.linkBetween(this.cx, this.cy, cPoint.cx, cPoint.cy);
                    break;
                }
            }
        }
    }

    public override function onFocus(): Void {
        var e: LightTip;
        super.onFocus();
        if (!this._level.game.hero.inventory.hasItem("TeleportKey")) {
            e = super.createLightTip(null);
            e.setDelayS(1.0);
            e.addActivate(GetText.inlineL113(Lang.t, "Frotter", null), null, 16767232);
        } else {
            e = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var60: Bool;
        var var3: Null<Int>;
        var var4: Entity;
        var var12: Bool;
        var var8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var127: LevelMap;
        var var15: LevelMap;
        var var36: Bool;
        var var213: LevelMap;
        var var215: Int;
        var var218: Int;
        var var39: Bool;
        var var40: SpotFlags;
        var var223: Int;
        var var229: LevelMap;
        var var34: LevelMap;
        var var42: Bool;
        var var320: LevelMap;
        var var322: Int;
        var var325: Int;
        var var43: Bool;
        var var330: SpotFlags;
        var var334: Int;
        var var339: Bool;
        var var349: Int;
        var var350: Int;
        var var50: Int;
        var var362: LevelMap;
        var wid2: Int;
        var var381: Bool;
        var wid3: Int;
        var var395: LevelMap;
        var var56: Bool;
        var var449: LevelMap;
        var var451: Int;
        var wid4: Int;
        var var454: Int;
        var var58: Bool;
        var var459: SpotFlags;
        var var463: Int;
        var var469: Int;
        var var475: Int;
        var var478: LevelMap;
        var wid5: Int;
        var var500: Bool;
        var wid6: Int;
        var var514: LevelMap;
        var var569: Bool;
        var var571: LevelMap;
        var var573: Int;
        var wid7: Int;
        var var576: Int;
        var var579: Bool;
        var var582: SpotFlags;
        var var586: Int;
        var var592: Int;
        var var59: ((Int, Int) -> Bool);
        var var604: Int;
        var var606: Int;
        var var631: Int;
        var var641: Int;
        if (super.canBeActivated(by)) {
            var60 = false;
            var3 = null;
            var4 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var12 = false;
            } else {
                if (by._level == null) {
                    var8 = null;
                } else {
                    var8 = by._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var12 = cx2 < 0 || cx2 >= var8.wid || cy2 < 0 || cy2 >= var8.hei || var8.collisions[cx2 + cy2 * var8.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var12) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        var var93: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var104: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var113: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var124: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var3 != null) {
            var var125: Int = var93;
            var var28: Int = var104;
            var var29: Int = var113;
            var var30: Int = var124;
            if (by._level == null) {
                var127 = null;
            } else {
                var127 = by._level.map;
            }
            if (var93 >= 0 && var93 < var127.wid && var104 >= 0 && var104 < var127.hei) {
                if (var93 < 0 || var93 >= var127.wid || var104 < 0 || var104 >= var127.hei || var127.collisions[var93 + var104 * var127.wid] & 1 != 0 && var127.collisions[var93 + var104 * var127.wid] & 4 == 0) {
                    if (var60) {
                        if (by._level == null) {
                            var15 = null;
                        } else {
                            var15 = by._level.map;
                        }
                        if (var93 >= 0 && var93 < var15.wid && var104 >= 0 && var104 < var15.hei) {
                            if (var15.collisions[var93 + var104 * var15.wid] & 8 != 0) {
                                if (var93 < 0 || var93 >= var15.wid || var104 + 1 < 0 || var104 + 1 >= var15.hei || var15.collisions[var93 + (var104 + 1) * var15.wid] & 1 != 0) {
                                    var36 = var93 >= 0 && var93 < var15.wid && var104 - 1 >= 0 && var104 - 1 < var15.hei && var15.collisions[var93 + (var104 - 1) * var15.wid] & 512 != 0;
                                } else {
                                    var36 = true;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = false;
                    }
                } else {
                    var36 = true;
                }
            } else {
                if (var60) {
                    if (by._level == null) {
                        var15 = null;
                    } else {
                        var15 = by._level.map;
                    }
                    if (var93 >= 0 && var93 < var15.wid && var104 >= 0 && var104 < var15.hei) {
                        if (var15.collisions[var93 + var104 * var15.wid] & 8 != 0) {
                            if (var93 < 0 || var93 >= var15.wid || var104 + 1 < 0 || var104 + 1 >= var15.hei || var15.collisions[var93 + (var104 + 1) * var15.wid] & 1 != 0) {
                                var36 = var93 >= 0 && var93 < var15.wid && var104 - 1 >= 0 && var104 - 1 < var15.hei && var15.collisions[var93 + (var104 - 1) * var15.wid] & 512 != 0;
                            } else {
                                var36 = true;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = false;
                    }
                } else {
                    var36 = false;
                }
            }
            if (!var36) {
                if (by._level == null) {
                    var213 = null;
                } else {
                    var213 = by._level.map;
                }
                var215 = cast(var3, Int);
                var218 = var93 + var104 * var213.wid;
                if (var218 >= var213.fastSpots.length) {
                    var39 = false;
                } else {
                    var40 = var213.fastSpots[var218];
                    if (var40 != null) {
                        if (var215 > 31) {
                            var223 = var40.high;
                        } else {
                            var223 = var40.low;
                        }
                        var39 = var223 & 1 << var215 != 0;
                    } else {
                        var39 = false;
                    }
                }
            } else {
                var39 = true;
            }
            if (var39) {
                if (by._level == null) {
                    var229 = null;
                } else {
                    var229 = by._level.map;
                }
                if (var113 >= 0 && var113 < var229.wid && var124 >= 0 && var124 < var229.hei) {
                    if (var113 < 0 || var113 >= var229.wid || var124 < 0 || var124 >= var229.hei || var229.collisions[var113 + var124 * var229.wid] & 1 != 0 && var229.collisions[var113 + var124 * var229.wid] & 4 == 0) {
                        if (var60) {
                            if (by._level == null) {
                                var34 = null;
                            } else {
                                var34 = by._level.map;
                            }
                            if (var113 >= 0 && var113 < var34.wid && var124 >= 0 && var124 < var34.hei) {
                                if (var34.collisions[var113 + var124 * var34.wid] & 8 != 0) {
                                    if (var113 < 0 || var113 >= var34.wid || var124 + 1 < 0 || var124 + 1 >= var34.hei || var34.collisions[var113 + (var124 + 1) * var34.wid] & 1 != 0) {
                                        var42 = var113 >= 0 && var113 < var34.wid && var124 - 1 >= 0 && var124 - 1 < var34.hei && var34.collisions[var113 + (var124 - 1) * var34.wid] & 512 != 0;
                                    } else {
                                        var42 = true;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    } else {
                        var42 = true;
                    }
                } else {
                    if (var60) {
                        if (by._level == null) {
                            var34 = null;
                        } else {
                            var34 = by._level.map;
                        }
                        if (var113 >= 0 && var113 < var34.wid && var124 >= 0 && var124 < var34.hei) {
                            if (var34.collisions[var113 + var124 * var34.wid] & 8 != 0) {
                                if (var113 < 0 || var113 >= var34.wid || var124 + 1 < 0 || var124 + 1 >= var34.hei || var34.collisions[var113 + (var124 + 1) * var34.wid] & 1 != 0) {
                                    var42 = var113 >= 0 && var113 < var34.wid && var124 - 1 >= 0 && var124 - 1 < var34.hei && var34.collisions[var113 + (var124 - 1) * var34.wid] & 512 != 0;
                                } else {
                                    var42 = true;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    } else {
                        var42 = false;
                    }
                }
                if (!var42) {
                    if (by._level == null) {
                        var320 = null;
                    } else {
                        var320 = by._level.map;
                    }
                    var322 = cast(var3, Int);
                    var325 = var113 + var124 * var320.wid;
                    if (var325 >= var320.fastSpots.length) {
                        var43 = false;
                    } else {
                        var330 = var320.fastSpots[var325];
                        if (var330 != null) {
                            if (var322 > 31) {
                                var334 = var330.high;
                            } else {
                                var334 = var330.low;
                            }
                            var43 = var334 & 1 << var322 != 0;
                        } else {
                            var43 = false;
                        }
                    }
                } else {
                    var43 = true;
                }
                var339 = !var43;
            } else {
                var339 = true;
            }
            if (var339) {
                return false;
            }
            var var342: Int = var124 - var104;
            var var343: Int = var113 - var93;
            var var345: Int = (var342 < 0 ? -var342 : var342);
            var var347: Int = (var343 < 0 ? -var343 : var343);
            var var348: Bool = var345 > var347;
            if (var345 > var347) {
                var125 = var104;
                var28 = var93;
                var29 = var124;
                var30 = var113;
            }
            if (var29 < var125) {
                var349 = var125;
                var125 = var29;
                var29 = var349;
                var350 = var28;
                var28 = var30;
                var30 = var350;
            }
            var var351: Int = var29 - var125;
            var var352: Int = var30 - var28;
            var var354: Int = Math.floor((var30 - var28 < 0 ? -var352 : var352));
            var var358: Int = Math.floor(var351 / 2.0);
            var var47: Int = var28;
            var var48: Int = (var28 < var30 ? 1 : -1);
            var var359: Bool = true;
            if (var348) {
                var50 = var29 + 1;
                for (var360 in var125...var50) {
                    if (var4._level == null) {
                        var362 = null;
                    } else {
                        var362 = var4._level.map;
                    }
                    if (var47 >= 0 && var47 < var362.wid && var360 >= 0 && var360 < var362.hei) {
                        if (var47 >= 0 && var47 < var362.wid && var360 >= 0 && var360 < var362.hei) {
                            wid2 = var362.wid;
                            var381 = var362.collisions[var47 + var360 * var362.wid] & 1 != 0;
                        } else {
                            var381 = true;
                        }
                        if (var381) {
                            wid3 = var362.wid;
                            if (var362.collisions[var47 + var360 * var362.wid] & 4 == 0) {
                                if (var60) {
                                    if (var4._level == null) {
                                        var395 = null;
                                    } else {
                                        var395 = var4._level.map;
                                    }
                                    if (var47 >= 0 && var47 < var395.wid && var360 >= 0 && var360 < var395.hei) {
                                        if (var395.collisions[var47 + var360 * var395.wid] & 8 != 0) {
                                            if (var47 < 0 || var47 >= var395.wid || var360 + 1 < 0 || var360 + 1 >= var395.hei || var395.collisions[var47 + (var360 + 1) * var395.wid] & 1 != 0) {
                                                var56 = var47 >= 0 && var47 < var395.wid && var360 - 1 >= 0 && var360 - 1 < var395.hei && var395.collisions[var47 + (var360 - 1) * var395.wid] & 512 != 0;
                                            } else {
                                                var56 = true;
                                            }
                                        } else {
                                            var56 = false;
                                        }
                                    } else {
                                        var56 = false;
                                    }
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = true;
                            }
                        } else {
                            var56 = true;
                        }
                    } else {
                        if (var60) {
                            if (var4._level == null) {
                                var395 = null;
                            } else {
                                var395 = var4._level.map;
                            }
                            if (var47 >= 0 && var47 < var395.wid && var360 >= 0 && var360 < var395.hei) {
                                if (var395.collisions[var47 + var360 * var395.wid] & 8 != 0) {
                                    if (var47 < 0 || var47 >= var395.wid || var360 + 1 < 0 || var360 + 1 >= var395.hei || var395.collisions[var47 + (var360 + 1) * var395.wid] & 1 != 0) {
                                        var56 = var47 >= 0 && var47 < var395.wid && var360 - 1 >= 0 && var360 - 1 < var395.hei && var395.collisions[var47 + (var360 - 1) * var395.wid] & 512 != 0;
                                    } else {
                                        var56 = true;
                                    }
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = false;
                            }
                        } else {
                            var56 = false;
                        }
                    }
                    if (!var56) {
                        if (var4._level == null) {
                            var449 = null;
                        } else {
                            var449 = var4._level.map;
                        }
                        var451 = cast(var3, Int);
                        wid4 = var449.wid;
                        var454 = var47 + var360 * var449.wid;
                        if (var454 >= var449.fastSpots.length) {
                            var58 = false;
                        } else {
                            var459 = var449.fastSpots[var454];
                            if (var459 != null) {
                                if (var451 > 31) {
                                    var463 = var459.high;
                                } else {
                                    var463 = var459.low;
                                }
                                var58 = var463 & 1 << var451 != 0;
                            } else {
                                var58 = false;
                            }
                        }
                    } else {
                        var58 = true;
                    }
                    if (!var58) {
                        var359 = false;
                        break;
                    }
                    var469 = var358 - var354;
                    var358 = var469;
                    if (var469 < 0) {
                        var47 += var48;
                        var358 += var351;
                    }
                }
            } else {
                var475 = var29 + 1;
                for (var476 in var125...var475) {
                    if (var4._level == null) {
                        var478 = null;
                    } else {
                        var478 = var4._level.map;
                    }
                    if (var476 >= 0 && var476 < var478.wid && var47 >= 0 && var47 < var478.hei) {
                        if (var476 >= 0 && var476 < var478.wid && var47 >= 0 && var47 < var478.hei) {
                            wid5 = var478.wid;
                            var500 = var478.collisions[var476 + var47 * var478.wid] & 1 != 0;
                        } else {
                            var500 = true;
                        }
                        if (var500) {
                            wid6 = var478.wid;
                            if (var478.collisions[var476 + var47 * var478.wid] & 4 == 0) {
                                if (var60) {
                                    if (var4._level == null) {
                                        var514 = null;
                                    } else {
                                        var514 = var4._level.map;
                                    }
                                    if (var476 >= 0 && var476 < var514.wid && var47 >= 0 && var47 < var514.hei) {
                                        if (var514.collisions[var476 + var47 * var514.wid] & 8 != 0) {
                                            if (var476 < 0 || var476 >= var514.wid || var47 + 1 < 0 || var47 + 1 >= var514.hei || var514.collisions[var476 + (var47 + 1) * var514.wid] & 1 != 0) {
                                                var569 = var476 >= 0 && var476 < var514.wid && var47 - 1 >= 0 && var47 - 1 < var514.hei && var514.collisions[var476 + (var47 - 1) * var514.wid] & 512 != 0;
                                            } else {
                                                var569 = true;
                                            }
                                        } else {
                                            var569 = false;
                                        }
                                    } else {
                                        var569 = false;
                                    }
                                } else {
                                    var569 = false;
                                }
                            } else {
                                var569 = true;
                            }
                        } else {
                            var569 = true;
                        }
                    } else {
                        if (var60) {
                            if (var4._level == null) {
                                var514 = null;
                            } else {
                                var514 = var4._level.map;
                            }
                            if (var476 >= 0 && var476 < var514.wid && var47 >= 0 && var47 < var514.hei) {
                                if (var514.collisions[var476 + var47 * var514.wid] & 8 != 0) {
                                    if (var476 < 0 || var476 >= var514.wid || var47 + 1 < 0 || var47 + 1 >= var514.hei || var514.collisions[var476 + (var47 + 1) * var514.wid] & 1 != 0) {
                                        var569 = var476 >= 0 && var476 < var514.wid && var47 - 1 >= 0 && var47 - 1 < var514.hei && var514.collisions[var476 + (var47 - 1) * var514.wid] & 512 != 0;
                                    } else {
                                        var569 = true;
                                    }
                                } else {
                                    var569 = false;
                                }
                            } else {
                                var569 = false;
                            }
                        } else {
                            var569 = false;
                        }
                    }
                    if (!var569) {
                        if (var4._level == null) {
                            var571 = null;
                        } else {
                            var571 = var4._level.map;
                        }
                        var573 = cast(var3, Int);
                        wid7 = var571.wid;
                        var576 = var476 + var47 * var571.wid;
                        if (var576 >= var571.fastSpots.length) {
                            var579 = false;
                        } else {
                            var582 = var571.fastSpots[var576];
                            if (var582 != null) {
                                if (var573 > 31) {
                                    var586 = var582.high;
                                } else {
                                    var586 = var582.low;
                                }
                                var579 = var586 & 1 << var573 != 0;
                            } else {
                                var579 = false;
                            }
                        }
                    } else {
                        var579 = true;
                    }
                    if (!var579) {
                        var359 = false;
                        break;
                    }
                    var592 = var358 - var354;
                    var358 = var592;
                    if (var592 < 0) {
                        var47 += var48;
                        var358 += var351;
                    }
                }
            }
            return var359;
        }
        var var596: Int = var93;
        var var597: Int = var104;
        var var598: Int = var113;
        var var599: Int = var124;
        if (var60) {
            var59 = by.isPositionEmptyWithoutOneWay;
        } else {
            var59 = by.isPositionEmpty;
        }
        if (var59(var93, var104) && var59(var113, var124)) {
            var var603: Int = var124 - var104;
            var604 = var113 - var93;
            var606 = (var603 < 0 ? -var603 : var603);
        } else {
            return false;
        }
        var var608: Int = (var604 < 0 ? -var604 : var604);
        var var609: Bool = var606 > var608;
        if (var606 > var608) {
            var596 = var104;
            var597 = var93;
            var598 = var124;
            var599 = var113;
        }
        if (var598 < var596) {
            var var610: Int = var596;
            var596 = var598;
            var598 = var610;
            var var611: Int = var597;
            var597 = var599;
            var599 = var611;
        }
        var var612: Int = var598 - var596;
        var var613: Int = var599 - var597;
        var var617: Int = Math.floor((var599 - var597 < 0 ? -var613 : var613));
        var var621: Int = Math.floor(var612 / 2.0);
        var var622: Int = var597;
        var var623: Int = (var597 < var599 ? 1 : -1);
        var var624: Bool = true;
        if (var609) {
            var var627: Int = var598 + 1;
            for (var628 in var596...var627) {
                if (!var59(var622, var628)) {
                    var624 = false;
                    break;
                }
                var631 = var621 - var617;
                var621 = var631;
                if (var631 < 0) {
                    var622 += var623;
                    var621 += var612;
                }
            }
        } else {
            var var637: Int = var598 + 1;
            for (var638 in var596...var637) {
                if (!var59(var638, var622)) {
                    var624 = false;
                    break;
                }
                var641 = var621 - var617;
                var621 = var641;
                if (var641 < 0) {
                    var622 += var623;
                    var621 += var612;
                }
            }
        }
        return var624;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var29: Room;
        var var30: LevelMap;
        var var99: Room;
        var var101: LevelMap;
        var var107: Int;
        var var109: Room;
        var var111: LevelMap;
        var cPoint: tool.CPoint;
        super.onActivate(by, lp);
        if (!by.inventory.hasItem("TeleportKey")) {
            var cd2: tool.Cooldown = this.cd;
            var var46: Float = Math.ffloor(0.7 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(641728512);
            if (get2 == null || var46 >= get2.frames || !false) {
                if (var46 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var46;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(641728512, var46);
                        cd2.fastCheck.set(641728512, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this._level.fx.electricPillar((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 24.0, 60.0, 2071776);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/rune_tp_rub.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            return;
        }
        if (this._level == null) {
            var29 = null;
        } else {
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.map;
            }
            var29 = var30.getRoomAt(this.cx, this.cy);
        }
        for (m in var29.getMarkersOfType("RedTeleporter")) {
            if (this._level == null) {
                var99 = null;
            } else {
                if (this._level == null) {
                    var101 = null;
                } else {
                    var101 = this._level.map;
                }
                var99 = var101.getRoomAt(this.cx, this.cy);
            }
            var107 = var99.x + m.cx;
            if (this._level == null) {
                var109 = null;
            } else {
                if (this._level == null) {
                    var111 = null;
                } else {
                    var111 = this._level.map;
                }
                var109 = var111.getRoomAt(this.cx, this.cy);
            }
            cPoint = new tool.CPoint(var107, var109.y + m.cy);
            if (cPoint != null && cPoint.cx == this.cx && cPoint.cy == this.cy) {
                continue;
            }
            if (!this.hasBeenUsed) {
                this.hasBeenUsed = true;
                HUD.ME.minimap.linkBetween(this.cx, this.cy, cPoint.cx, cPoint.cy);
            }
            new cine.RedTeleportation(by, this, cPoint);
            break;
        }
    }

    public override function postUpdate(): Void {
        var var12: Bool;
        var var61: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += 6.0;
        if (this.cd.fastCheck.exists(641728512)) {
            var spr3: HSprite = this.spr;
            var var45: Float = tool.Cooldown.inlineL243(spr3.y, Math.random() * 2.0 * (Std.random(2) * 2 - 1), this.cd, 641728512);
            spr3.posChanged = true;
            spr3.y = var45;
            var cd2: tool.Cooldown = this.cd;
            var var54: Float = (0.06 + Math.random() * 0.09) * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var12 = true;
            } else {
                var61 = Math.ffloor(var54 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var61 >= get2.frames || !false) {
                    if (var61 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var61;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var61);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - Math.random() * this.hei, 2071776, 72.0, 1.0 + Math.random() * 2.0, null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RedTeleporter.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.RedTeleporter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasBeenUsed ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hasBeenUsed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.RedTeleporter.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasBeenUsed = input2.get(inPos2) != 0;
    }
}
