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

    @:s public var hasBeenUsed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 72.0;
        this.hasBeenUsed = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "redTeleporter", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, Assets.gameElements.getNormalMapFromGroup("redTeleporter"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        super.setAffectS(31, 99999.0);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 16771142, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
        var l: tool.EntityLight = super.createConfLight("RedTeleporter");
        l.offY = -5.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var genBit: Null<Int> = null;
        var lootBit: Null<Int> = null;
        var gameplayBit: Null<Int> = 3;
        var metaBit: Null<Int> = null;
        var visualBit: Null<Int> = null;
        var flags: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag: Bool = (genBit != null ? flags.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? flags.lootFlags & 1 << cast(lootBit, Int) != 0 : (gameplayBit != null ? flags.gameplayFlags & 1 << cast(gameplayBit, Int) != 0 : (metaBit != null ? flags.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? flags.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
        if (flag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)) != null) {
                if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "TeleportGate" || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "Corridor") {
                var value: Float;
                var value2: Float;
                    var level2: pr.Level = this._level;
                    var cx: Int = this.cx;
                    if (super.get_pf() == null) {
                        value = 0.0;
                    } else {
                        var value3: Float = this.cx + this.xr;
                        var pf: Platform = super.get_pf();
                        var value4: Float = value3 - (pf.left + pf.wid - 1 + 1);
                        value = (value4 < 0.0 ? -value4 : value4);
                    }
                    if (super.get_pf() == null) {
                        value2 = 0.0;
                    } else {
                        var value5: Float = this.cx + this.xr - super.get_pf().left;
                        value2 = (value5 < 0.0 ? -value5 : value5);
                    }
                    var flag2: Null<Bool> = true;
                    if (flag2 == null) {
                        flag2 = false;
                    }
                    (new en.inter.DarknessRemover(level2, cx + 2 * (value2 < value ? 1 : -1), this.cy, cast 3, flag2)).init();
                }
            }
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (!(this._level == null ? null : this._level.map).hasMarker("NoMinimap", this.cx, this.cy)) {
            if ((this._level == null ? null : this._level.game.user).itemMeta.hasPermanentItem("TeleportKey")) {
                HUD.ME.minimap.track(this, 15540223, "minimapRune", null, null, null, null, null);
            }
            if (this.hasBeenUsed) {
                var room: Room = this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy);
                for (m in room.getMarkersOfType("RedTeleporter")) {
                    var t: tool.CPoint = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + m.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + m.cy);
                    if (t != null && t.cx == this.cx && t.cy == this.cy) {
                        continue;
                    }
                    this.hasBeenUsed = true;
                    HUD.ME.minimap.linkBetween(this.cx, this.cy, t.cx, t.cy);
                    break;
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip;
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
        var hasColl: Bool;
        if (super.canBeActivated(by)) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if (by._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = by._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                        if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag2 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                var n10: Int;
                n10 = cast(n, Int);
                var n11: Int;
                n11 = n2 + n3 * levelMap4.wid;
                if (n11 >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[n11];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                var levelMap6: LevelMap;
                var flag5: Bool;
                if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if (by._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = by._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                            if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag5 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap7: LevelMap = (by._level == null ? null : by._level.map);
                    var n12: Int;
                    n12 = cast(n, Int);
                    var n13: Int;
                    n13 = n4 + n5 * levelMap7.wid;
                    if (n13 >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[n13];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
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
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (by2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = by2._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag8 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap10: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap10.wid;
                        if (n29 >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (by2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = by2._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag10 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap13: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap13.wid;
                        if (n33 >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag12: Bool = n40 > n42;
        if (flag12) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!by.inventory.hasItem("TeleportKey")) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(641728512, 0.7 * this.cd.baseFps, false);
            this._level.fx.electricPillar((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 24.0, 60.0, 2071776);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/rune_tp_rub.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            return;
        }
        for (m in (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).getMarkersOfType("RedTeleporter")) {
            var t: tool.CPoint = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + m.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + m.cy);
            if (t != null && t.cx == this.cx && t.cy == this.cy) {
                continue;
            }
            if (!this.hasBeenUsed) {
                this.hasBeenUsed = true;
                HUD.ME.minimap.linkBetween(this.cx, this.cy, t.cx, t.cy);
            }
            new cine.RedTeleportation(by, this, t);
            break;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y += 6.0;
        if (this.cd.fastCheck.exists(641728512)) {
            var spr3: HSprite = this.spr;
            var inlineL243: Float = tool.Cooldown.inlineL243(spr3.y, Math.random() * 2.0 * (Std.random(2) * 2 - 1), this.cd, 641728512);
            spr3.y = inlineL243;
            var rate: tool.Cooldown = this.cd;
            if (!this.cd._hasSetF(146800640, (0.06 + Math.random() * 0.09) * rate.baseFps, false)) {
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * Math.random(), 2071776, 72.0, 1.0 + Math.random() * 2.0, null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RedTeleporter.__eclids;
    }
}
