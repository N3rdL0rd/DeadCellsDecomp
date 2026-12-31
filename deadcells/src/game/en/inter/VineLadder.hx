// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.NormalMap;

class VineLadder extends en.Interactive {
    public static var __eclids: Array<Int> = [35400, 47977, 38538];

    @:s public var used: Bool = false;
    public var parts: Array<HSprite>;
    @:s public var ladderHei: Int = 0;
    @:s public var distort: Float = 0.0;
    public var color: Int = 10800485;
    @:s public var goingUp: Bool;
    public var triggerSpot: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, goUp: Bool) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.goingUp = goUp;
        this.radius = 16.799999999999997;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.setAffectS(31, 99999.0);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "wormEgg", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.sprScaleX = this.sprScaleY = 0.75;
        this.parts = ([] : Array<HSprite>);
        if (this.used) {
            this.renderLadder();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.parts != null) {
            for (s in this.parts) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function _isOutOfGame(): Bool {
        var viewport: Viewport;
        var n: Int;
        var value: Float;
        if (this._level.viewport != null && this.triggerSpot != null) {
            viewport = this._level.viewport;
            n = 100;
            var value2: Float = (this.triggerSpot.cx + 0.5) * 24.0 - viewport.x;
            value = (value2 < 0.0 ? -value2 : value2);
        } else {
            return super._isOutOfGame();
        }
        var flag: Bool;
        if ((viewport.wid >> 1) + n >= value) {
            var value3: Float = (this.triggerSpot.cy + 0.5) * 24.0 - viewport.y;
            flag = (value3 < 0.0 ? -value3 : value3) <= ((viewport.hei >> 1) + n : Float);
        } else {
            flag = false;
        }
        if (!flag) {
            return super._isOutOfGame();
        }
        return false;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.stopTracking(this);
        var user: User = (this._level == null ? null : this._level.game.user);
        if (user.itemMeta.hasPermanentItem("LadderKey")) {
            HUD.ME.minimap.track(this, 61719, "minimapVine", null, null, null, null, null);
        }
    }

    public override function init(): Void {
        if (this.used) {
            this.buildLadder();
        }
        super.init();
        if (!this.used) {
            this.triggerSpot = new tool.CPoint(this.cx, this._level.map.getCeilY(this.cx, this.cy, null, null) - 2);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.parts) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.parts = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var hasColl: Bool;
        if (!this.used && super.canBeActivated(by)) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var this2: Entity = this;
            if (Std.is(by, en.inter.Door) || Std.is(by, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var byCx: Int;
                byCx = by.cx;
                var byCy: Int;
                byCy = by.cy;
                hasColl = levelMap.hasColl(byCx, byCy);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(by.cx - 1, by.cy, (null : Null<Int>))) {
                return super.sightCheckCase(by.cx + 1, by.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if ((this : Entity)._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = (this : Entity)._level.map;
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
                var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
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
                var levelMap6: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var levelMap5: LevelMap;
                var flag5: Bool;
                if (!(n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) || levelMap6.hasColl(n4, n5) && levelMap6.collisions[n4 + n5 * levelMap6.wid] & 4 == 0) {
                    if (flag) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                            if (levelMap5.collisions[n4 + n5 * levelMap5.wid] & 8 != 0) {
                                if (levelMap5.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag5 = n4 >= 0 && n4 < levelMap5.wid && rtIndex >= 0 && rtIndex < levelMap5.hei && levelMap5.collisions[n4 + (rtIndex) * levelMap5.wid] & 512 != 0;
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
                    var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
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
                    var levelMap8: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = this2._level.map;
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
                        var levelMap10: LevelMap = (this2._level == null ? null : this2._level.map);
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
                    var levelMap11: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (this2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = this2._level.map;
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
                        var levelMap13: LevelMap = (this2._level == null ? null : this2._level.map);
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
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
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
        if (!this._level.game.hero.inventory.hasItem("LadderKey")) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(413138944, 0.5 * this.cd.baseFps, false);
        } else {
            this.activate();
            return;
        }
        this._level.fx.vineLadderReact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 3047732);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }

    public function activate(): Void {
        this.used = true;
        this.buildLadder();
        this.renderLadder();
        var ladderHei: Int = this.ladderHei;
        for (d in 0...ladderHei) {
            if (this.goingUp) {
                this._level.fx.vegetalExplosion((this.cx + this.xr) * 24.0, (this.cy - (d + 0.5)) * 24.0, 3710533);
            } else {
                this._level.fx.vegetalExplosion((this.cx + this.xr) * 24.0, (this.cy + 1 + (d + 0.5)) * 24.0, 3710533);
            }
        }
        this._level.fx.groundExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 3710533, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/rune_grow.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public function buildLadder(): Void {
        this.ladderHei = 1;
        var y: Int;
        if (this.goingUp) {
            y = this.cy;
            while (true) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                if (levelMap.hasColl(cx2, y)) {
                    break;
                }
                if (y == this.cy) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap2.addSpot(2, this.cx, y);
                }
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Float;
                cx3 = this.cx;
                var value: Float;
                value = y;
                levelMap3.addSpot(0, cx3, value);
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Float;
                cx4 = this.cx;
                var value2: Float;
                value2 = y;
                levelMap4.addSpot(18, cx4, value2);
                y--;
                this.ladderHei++;
            }
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            levelMap5.addSpot(1, this.cx, y - 1);
            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
            levelMap6.addSpot(18, this.cx, y - 1);
        } else {
            var foundHole: Bool = false;
            var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
            levelMap7.addSpot(1, this.cx, this.cy);
            y = this.cy + 1;
            while (true) {
                var flag: Bool;
                if (foundHole) {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    var cx5: Int;
                    cx5 = this.cx;
                    flag = !(levelMap8.hasColl(cx5, y));
                } else {
                    flag = true;
                }
                if (!flag) {
                    break;
                }
                var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                var cx6: Int;
                cx6 = this.cx;
                if (levelMap9.hasColl(cx6, y)) {
                    foundHole = true;
                }
                var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                var cx7: Float;
                cx7 = this.cx;
                var value3: Float;
                value3 = y;
                levelMap10.addSpot(0, cx7, value3);
                var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                var cx8: Float;
                cx8 = this.cx;
                var value4: Float;
                value4 = y;
                levelMap11.addSpot(18, cx8, value4);
                y++;
                this.ladderHei++;
            }
            var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
            levelMap12.addSpot(2, this.cx, y);
            var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
            levelMap13.addSpot(18, this.cx, y);
        }
        var onScreenPadding: Int = this.onScreenPadding;
        var n: Int = this.ladderHei * 24;
        var onScreenPadding3: Int = (onScreenPadding < n ? n : onScreenPadding);
        this.onScreenPadding = onScreenPadding3;
    }

    public function renderLadder(): Void {
        var nrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/gameElements_n.png", hxd.res.Image); }) : hxd.res.Image)));
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: 13496691, outer: (7972425 : Null<Int>), animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        var glowShader: GlowKey = new GlowKey(colorsData);
            var n: Int;
        var e: HSprite;
        if (this.goingUp) {
            var y = this.cy;
            while (true) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var spotK = 1;
                var rpvar70 = this.cx + Std.int(y) * levelMap.wid;
                var flag: Bool;
                if (rpvar70 >= levelMap.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags = levelMap.fastSpots[rpvar70];
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
                }
                if (flag) {
                    break;
                }
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var spotK2 = 1;
                var rpvar26 = this.cx + (y - 1) * levelMap2.wid;
                var isLast: Bool;
                if (rpvar26 >= levelMap2.fastSpots.length) {
                    isLast = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap2.fastSpots[rpvar26];
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { isLast = true; } else { isLast = false; }
                }
                var assetsGameElements: SpriteLib;
                assetsGameElements = Assets.gameElements;
                var str: String;
                str = (isLast ? "vineTopOn" : "vine");
                var rpRng2: Int -> Int = null;
                var rpParent2: h2d.Object = null;
                var rpFrame2: Int = 0;
                if (str == null || rpFrame2 < 0 || !assetsGameElements.groups.exists(str) || (assetsGameElements.groups.get(str) : LibGroup).frames.length <= rpFrame2) {
                    throw "Unknown group " + str;
                }
                var currentGroup: LibGroup = (str == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(str));
                var rpRng3: ((Int) -> Int);
                rpRng3 = (rpRng2 == null ? Std.random : rpRng2);
                var n2: Null<Int> = rpRng3(currentGroup.frames.length);
                var rpSmooth2: Null<Bool> = null;
                if (n2 == null) {
                    n2 = 0;
                }
                e = new HSprite(assetsGameElements, str, n2);
                if (rpParent2 != null) {
                    rpParent2.addChild(e);
                }
                var ePivot: SpritePivot;
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (rpSmooth2 != null) {
                    e.smooth = rpSmooth2;
                }
                e.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(e, "MainProps");
                var addShader2: hxsl.Shader;
                addShader2 = e.addShader(nrmShader);
                (cast addShader2 : NormalMap);
                var addShader3: hxsl.Shader;
                addShader3 = e.addShader(glowShader);
                (cast addShader3 : GlowKey);
                var ePivot2: SpritePivot;
                ePivot2 = e.pivot;
                ePivot2.centerFactorX = 0.5;
                ePivot2.centerFactorY = 0.5;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
                e.x = (this.cx + this.xr) * 24.0;
                e.y = (y + 0.5) * 24.0;
                this.parts.push(e);
                y--;
            }
        } else {
            var y = this.cy;
            var first: Bool = true;
            while (true) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var spotK3 = 2;
                var rpvar132 = this.cx + Std.int(y) * levelMap3.wid;
                var flag2: Bool;
                if (rpvar132 >= levelMap3.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot3: SpotFlags = levelMap3.fastSpots[rpvar132];
                    if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag2 = true; } else { flag2 = false; }
                }
                if (flag2) {
                    break;
                }
                var assetsGameElements2: SpriteLib;
                assetsGameElements2 = Assets.gameElements;
                var str2: String;
                str2 = (first ? "vineTopOn" : "vine");
                var rpRng: Int -> Int = null;
                var rpParent: h2d.Object = null;
                var rpFrame: Int = 0;
                if (str2 == null || rpFrame < 0 || !assetsGameElements2.groups.exists(str2) || (assetsGameElements2.groups.get(str2) : LibGroup).frames.length <= rpFrame) {
                    throw "Unknown group " + str2;
                }
                var currentGroup2: LibGroup = (str2 == null ? assetsGameElements2.currentGroup : assetsGameElements2.groups.get(str2));
                var rpRng4: ((Int) -> Int);
                rpRng4 = (rpRng == null ? Std.random : rpRng);
                var n3: Null<Int> = rpRng4(currentGroup2.frames.length);
                var rpSmooth: Null<Bool> = null;
                if (n3 == null) {
                    n3 = 0;
                }
                e = new HSprite(assetsGameElements2, str2, n3);
                if (rpParent != null) {
                    rpParent.addChild(e);
                }
                var ePivot3: SpritePivot;
                ePivot3 = e.pivot;
                ePivot3.centerFactorX = 0.0;
                ePivot3.centerFactorY = 0.0;
                ePivot3.usingFactor = true;
                ePivot3.isUndefined = false;
                if (rpSmooth != null) {
                    e.smooth = rpSmooth;
                }
                first = false;
                e.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(e, "MainProps");
                var addShader4: hxsl.Shader;
                addShader4 = e.addShader(nrmShader);
                (cast addShader4 : NormalMap);
                var addShader5: hxsl.Shader;
                addShader5 = e.addShader(glowShader);
                (cast addShader5 : GlowKey);
                var ePivot4: SpritePivot;
                ePivot4 = e.pivot;
                ePivot4.centerFactorX = 0.5;
                ePivot4.centerFactorY = 0.5;
                ePivot4.usingFactor = true;
                ePivot4.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
                e.x = (this.cx + this.xr) * 24.0;
                e.y = (y + 0.5) * 24.0;
                this.parts.push(e);
                y++;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var i: Int = 0;
        for (e in this.parts) {
            var value: Float;
            value = Math.sin(1.57 * i / (this.ladderHei * 0.5 - 1.0));
            var d: Float;
            d = 2.0 * value;
            var value2: Float;
            value2 = this.cx + this.xr;
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime: Float;
            ftime = me.ftime;
            var value3: Float;
            value3 = Math.cos(me.ftime * 0.1 + i * 0.3);
            e.x = value2 * 24.0 + d * value3;
            i++;
        }
        this.distort += super.get_tmod() * 0.1 * (this.cd.fastCheck.exists(413138944) ? 3 : 1) * (this.cd.fastCheck.exists(415236096) ? 2 : 1);
        var spr2: HSprite = this.spr;
        var scaleX: Float = spr2.scaleX * (0.92 + 0.08 * Math.cos(this.distort));
        spr2.scaleX = scaleX;
        var spr3: HSprite = this.spr;
        var scaleY: Float = spr3.scaleY * (0.92 + 0.08 * Math.sin(this.distort));
        spr3.scaleY = scaleY;
        if (this.used) {
            var p: HSprite = this.parts[Std.random(this.parts.length)];
            this._level.fx.vineLadderPart(p.x, p.y, 3234098);
        }
        if (!this.cd._hasSetF(417333248, 0.07 * this.cd.baseFps, false)) {
            this._level.fx.smellSmoke(this, this.color, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip;
        if (!this._level.game.hero.inventory.hasItem("LadderKey")) {
            e = super.createLightTip(null);
            e.setDelayS(1.0);
            e.addActivate(GetText.inlineL113(Lang.t, "Chatouiller", null), null, 16767232);
        } else {
            e = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var value3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            value = value2 * value2 + value3 * value3;
        }
        if (value <= 9.0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(415236096, this.cd.baseFps, false);
        }
        var flag: Bool;
        if (!this.used) {
            var heroCx: Float = this._level.game.hero.cx;
            var heroCy: Float = this._level.game.hero.cy;
            var triggerSpotCx: Float = this.triggerSpot.cx;
            var triggerSpotCy: Float = this.triggerSpot.cy;
            flag = Math.sqrt((heroCx - triggerSpotCx) * (heroCx - triggerSpotCx) + (heroCy - triggerSpotCy) * (heroCy - triggerSpotCy)) <= 1.0;
        } else {
            flag = false;
        }
        if (flag) {
            this.activate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.VineLadder.__eclids;
    }
}
