// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.Visibility.Wall;

class Door extends en.Interactive {
    public static var __eclids: Array<Int> = [30924, 47977, 38538];

    public var face: HSprite;
    public var side: HSprite;
    public var closedSideId: String;
    public var openSideId: String;
    public var hinge: HSprite;
    public var occlusion: HSprite;
    public var sideWid: Int;
    public var darkColorsApplied: Bool = false;
    public var gradient: HSprite;
    public var fxOpenFactor: Float;
    @:s public var openFactor: Float = 0.0;
    @:s public var _breakable: Bool;
    @:s public var broken: Bool = false;
    @:s public var lastHitDir: Int = 1;
    @:s public var locked: Bool;
    @:s public var autoClose: Bool;
    @:s public var _closed: Bool;
    public var lightSegment: Wall;
    public var openSfx: hxd.res.Sound;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics(true);
        super.set_team(this._level.teamMob);
        super.initLife(1.0, null);
        super.set_targetable(true);
        this.locked = false;
        this.set_breakable(false);
        this.autoClose = true;
        this.activationPriority = 2.0;
        this.setAffectS(25, 99999.0);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 89, 90, 91:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_open.wav", hxd.res.Sound); }) : hxd.res.Sound);
        if (this.destroyed) {
            this.applyPermanentlyOpen();
        }
    }

    public function applyPermanentlyOpen(): Void {
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        levelMap.removeSpot(3, this.cx, this.cy);
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this._closed) {
            this.openFactor = 0.75;
        }
        this.fxOpenFactor = this.openFactor;
        this.updateLightBlocking();
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public function set_closed(b: Bool): Bool {
        if (this._breakable && this.broken && b) {
            throw "Can't close broken door";
        }
        this._closed = b;
        this.applyCollisions();
        super.set_targetable(b);
        return b;
    }

    public function set_breakable(b: Bool): Bool {
        this._breakable = b;
        if (this._breakable) {
            super.removeAllAffects(22);
        } else {
            this.setAffectS(22, 99999.0);
        }
        return b;
    }

    public override function colorize(c: Int, ratio: Null<Float> = 1.0): Void {
        super.colorize(c, ratio);
        this.face.set_colorMatrix(this.colorMatrix);
        this.side.set_colorMatrix(this.colorMatrix);
    }

    public override function uncolorize(): Void {
        super.uncolorize();
        this.face.set_colorMatrix(null);
        this.side.set_colorMatrix(null);
    }

    public function updateDoorSkin(): Void {
        inline function clamp(f: Float): Float {
            var min: Float = 0.0;
            var max: Float = 1.0;
            return f < min ? min : (f > max ? max : f);
        }
        this.gradient.set_visible(this.spr.visible && this.life > 0);
        this.face.set_visible(this.side.set_visible(this.hinge.set_visible(this.spr.visible)));
        if (!this.occlusion.destroyed) {
            this.occlusion.set_visible(this.spr.visible && this.life > 0);
        }
        if (this.life <= 0 && !this.darkColorsApplied) {
            this.darkColorsApplied = true;
            var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
            var w2: Float = scrollerFogColor.w;
            var clamp2: Float = clamp(w2);
            var n: Int = Std.int(clamp2 * 255.0 + 0.499) << 24;
            var x2: Float = scrollerFogColor.x;
            var clamp3: Float = clamp(x2);
            var n2: Int = n | Std.int(clamp3 * 255.0 + 0.499) << 16;
            var y2: Float = scrollerFogColor.y;
            var clamp4: Float = clamp(y2);
            var n3: Int = n2 | Std.int(clamp4 * 255.0 + 0.499) << 8;
            var z2: Float = scrollerFogColor.z;
            var clamp5: Float = clamp(z2);
            var n4: Int = n3 | Std.int(clamp5 * 255.0 + 0.499) & 16777215;
            var value: Float = (n4 >> 16 & 255) / 255.0;
            var value2: Float = (n4 >> 8 & 255) / 255.0;
            var value3: Float = (n4 & 255) / 255.0;
            var value4: Float;
            if (value2 >= value && value3 >= value) {
                value4 = value;
            } else {
                if (value3 >= value2) {
                    value4 = value2;
                } else {
                    value4 = value3;
                }
            }
            var value5: Float;
            if (value >= value2 && value >= value3) {
                value5 = value;
            } else {
                if (value2 >= value3) {
                    value5 = value2;
                } else {
                    value5 = value3;
                }
            }
            var value6: Float = value5 - value4;
            var value7: Float = 0.0;
            var value8: Float = 0.0;
            if (value6 != 0.0) {
                value8 = value6 / value5;
                var value9: Float;
                value9 = ((value5 - value) / 6.0 + value6 / 2.0) / value6;
                var value10: Float;
                value10 = ((value5 - value2) / 6.0 + value6 / 2.0) / value6;
                var value11: Float;
                value11 = ((value5 - value3) / 6.0 + value6 / 2.0) / value6;
                if (value == value5) {
                    value7 = value11 - value10;
                } else {
                    if (value2 == value5) {
                        value7 = 0.3333333333333333 + value9 - value11;
                    } else {
                        if (value3 == value5) {
                            value7 = 0.6666666666666666 + value10 - value9;
                        }
                    }
                }
                if (value7 < 0.0) {
                    value7 += 1.0;
                }
                if (value7 > 1.0) {
                    value7 -= 1.0;
                }
            }
            var v: Float = 0.1;
            var r: Int = 0;
            var g: Int = 0;
            var b: Int = 0;
            var rf: Float = 0.0;
            var gf: Float = 0.0;
            var bf: Float = 0.0;
            if (value8 == 0.0) {
                r = g = b = Math.round(v * 255.0);
            } else {
                var h6: Float = value7 * 6.0;
                var sector: Int = Math.floor(value7 * 6.0);
                var p: Float = v * (1.0 - value8);
                var q: Float = v * (1.0 - value8 * (h6 - sector));
                var t: Float = v * (1.0 - value8 * (1.0 - (h6 - sector)));
                if (sector == 0 || sector == 6) {
                    rf = v;
                    gf = t;
                    bf = p;
                } else if (sector == 1) {
                    rf = q;
                    gf = v;
                    bf = p;
                } else if (sector == 2) {
                    rf = p;
                    gf = v;
                    bf = t;
                } else if (sector == 3) {
                    rf = p;
                    gf = q;
                    bf = v;
                } else if (sector == 4) {
                    rf = t;
                    gf = p;
                    bf = v;
                } else {
                    rf = v;
                    gf = p;
                    bf = q;
                }
                r = Math.round(rf * 255.0);
                g = Math.round(gf * 255.0);
                b = Math.round(bf * 255.0);
            }
            var dark: Int = r << 16 | g << 8 | b;
            var value12: Null<Float> = 0.7;
            var value13: Null<Float> = null;
            if (value12 == null) {
                value12 = 1.0;
            }
            if (null == null) {
                value13 = 1.0 - cast(value12, Float);
            }
            var value14: Float = cast(value12, Float) * (dark >>> 16 & 255) / 255.0;
            var value15: Float = cast(value12, Float) * (dark >>> 8 & 255) / 255.0;
            var value16: Float = cast(value12, Float) * (dark & 255) / 255.0;
            var values: Array<Float> = [cast(value13, Float) + value14, value15, value16, 0.0, value14, cast(value13, Float) + value15, value16, 0.0, value14, value15, cast(value13, Float) + value16, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.face.set_colorMatrix(h3d.Matrix.L(values));
            var value17: Null<Float> = 0.5;
            var value18: Null<Float> = null;
            if (value17 == null) {
                value17 = 1.0;
            }
            if (null == null) {
                value18 = 1.0 - cast(value17, Float);
            }
            var value19: Float = cast(value17, Float) * (dark >>> 16 & 255) / 255.0;
            var value20: Float = cast(value17, Float) * (dark >>> 8 & 255) / 255.0;
            var value21: Float = cast(value17, Float) * (dark & 255) / 255.0;
            var values2: Array<Float> = [cast(value18, Float) + value19, value20, value21, 0.0, value19, cast(value18, Float) + value20, value21, 0.0, value19, value20, cast(value18, Float) + value21, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.hinge.set_colorMatrix(h3d.Matrix.L(values2));
            var value22: Null<Float> = 0.7;
            var value23: Null<Float> = null;
            if (value22 == null) {
                value22 = 1.0;
            }
            if (null == null) {
                value23 = 1.0 - cast(value22, Float);
            }
            var value24: Float = cast(value22, Float) * (dark >>> 16 & 255) / 255.0;
            var value25: Float = cast(value22, Float) * (dark >>> 8 & 255) / 255.0;
            var value26: Float = cast(value22, Float) * (dark & 255) / 255.0;
            var values3: Array<Float> = [cast(value23, Float) + value24, value25, value26, 0.0, value24, cast(value23, Float) + value25, value26, 0.0, value24, value25, cast(value23, Float) + value26, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.side.set_colorMatrix(h3d.Matrix.L(values3));
        }
    }

    public function getLevelAtlas(tileId: String): SpriteLib {
        var assetsCommon: SpriteLib = Assets.common;
        var i: Int = 0;
        if (tileId != null && i >= 0 && assetsCommon.groups.exists(tileId) && (assetsCommon.groups.get(tileId) : LibGroup).frames.length > i) {
            return Assets.common;
        }
        return this._level.slib;
    }

    public function initDoorSkin(faceId: String, sideId: String, hingeId: String, gradientId: String, sideWid: Null<Int>, lib: SpriteLib): Void {
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        if (lib == null) {
            lib = Assets.common;
        }
        this.hinge = new HSprite(((lib == Assets.common ? this.getLevelAtlas(hingeId) : lib)), hingeId);
        var hingePivot: SpritePivot = this.hinge.pivot;
        hingePivot.centerFactorX = 0.5;
        hingePivot.centerFactorY = 1.0;
        hingePivot.usingFactor = true;
        hingePivot.isUndefined = false;
        this._level.scroller.addChildAt(this.hinge, Const.DP_ROOM_BACK);
        this.face = new HSprite(((lib == Assets.common ? this.getLevelAtlas(faceId) : lib)), faceId);
        var facePivot: SpritePivot = this.face.pivot;
        facePivot.centerFactorX = 0.0;
        facePivot.centerFactorY = 1.0;
        facePivot.usingFactor = true;
        facePivot.isUndefined = false;
        this._level.scroller.addChildAt(this.face, Const.DP_ROOM_BACK);
        if (gradientId == null) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = cast 0;
            var centerFactorY: Null<Float> = cast 1;
            var rtSpriteSmooth32: Null<Bool> = null;
            var rtSpriteParent32: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "whiteGradient", n);
            if (rtSpriteParent32 != null) {
                rtSpriteParent32.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth32 != null) {
                hSprite.smooth = rtSpriteSmooth32;
            }
            this.gradient = hSprite;
        } else {
            var levelAtlas: SpriteLib = this.getLevelAtlas(gradientId);
            var n2: Null<Int> = 0;
            var centerFactorX2: Null<Float> = cast 0;
            var centerFactorY2: Null<Float> = cast 1;
            var rtSpriteSmooth59: Null<Bool> = null;
            var rtSpriteParent59: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite2: HSprite = new HSprite(levelAtlas, gradientId, n2);
            if (rtSpriteParent59 != null) {
                rtSpriteParent59.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(centerFactorX2, Float);
            pivot3.centerFactorY = cast(centerFactorY2, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth59 != null) {
                hSprite2.smooth = rtSpriteSmooth59;
            }
            this.gradient = hSprite2;
        }
        {
            var gradient: HSprite = this.gradient;
            var scrollerAmbientLight: h3d.Vector = this._level.lDisp.level.scroller.ambientLight;
            var w2: Float = scrollerAmbientLight.w;
            var rtChannelMin: Float;
            var rtChannelMin3568: Float = 0.0;
            var rtChannelMax3568: Float = 1.0;
            if (w2 < rtChannelMin3568) {
                rtChannelMin = rtChannelMin3568;
            } else {
                if (w2 > rtChannelMax3568) {
                    rtChannelMin = rtChannelMax3568;
                } else {
                    rtChannelMin = w2;
                }
            }
            var n3: Int = Std.int(rtChannelMin * 255.0 + 0.499) << 24;
            var x2: Float = scrollerAmbientLight.x;
            var rtChannelMin2: Float;
            var rtChannelMin3902: Float = 0.0;
            var rtChannelMax3902: Float = 1.0;
            if (x2 < rtChannelMin3902) {
                rtChannelMin2 = rtChannelMin3902;
            } else {
                if (x2 > rtChannelMax3902) {
                    rtChannelMin2 = rtChannelMax3902;
                } else {
                    rtChannelMin2 = x2;
                }
            }
            var n4: Int = n3 | Std.int(rtChannelMin2 * 255.0 + 0.499) << 16;
            var y2: Float = scrollerAmbientLight.y;
            var rtChannelMin3: Float;
            var rtChannelMin4244: Float = 0.0;
            var rtChannelMax4244: Float = 1.0;
            if (y2 < rtChannelMin4244) {
                rtChannelMin3 = rtChannelMin4244;
            } else {
                if (y2 > rtChannelMax4244) {
                    rtChannelMin3 = rtChannelMax4244;
                } else {
                    rtChannelMin3 = y2;
                }
            }
            var n5: Int = n4 | Std.int(rtChannelMin3 * 255.0 + 0.499) << 8;
            var z2: Float = scrollerAmbientLight.z;
            var rtChannelMin4: Float;
            var rtChannelMin4585: Float = 0.0;
            var rtChannelMax4585: Float = 1.0;
            if (z2 < rtChannelMin4585) {
                rtChannelMin4 = rtChannelMin4585;
            } else {
                if (z2 > rtChannelMax4585) {
                    rtChannelMin4 = rtChannelMax4585;
                } else {
                    rtChannelMin4 = z2;
                }
            }
            var n6: Int = n5 | Std.int(rtChannelMin4 * 255.0 + 0.499) & 16777215;
            var value: Float = (n6 >> 16 & 255) / 255.0;
            var value2: Float = (n6 >> 8 & 255) / 255.0;
            var value3: Float = (n6 & 255) / 255.0;
            var value4: Float;
            if (value2 >= value && value3 >= value) {
                value4 = value;
            } else {
                if (value3 >= value2) {
                    value4 = value2;
                } else {
                    value4 = value3;
                }
            }
            var value5: Float;
            if (value >= value2 && value >= value3) {
                value5 = value;
            } else {
                if (value2 >= value3) {
                    value5 = value2;
                } else {
                    value5 = value3;
                }
            }
            var value6: Float = value5 - value4;
            var value7: Float = 0.0;
            var value8: Float = 0.0;
            if (value6 != 0.0) {
                value8 = value6 / value5;
                var value9: Float = ((value5 - value) / 6.0 + value6 / 2.0) / value6;
                var value10: Float = ((value5 - value2) / 6.0 + value6 / 2.0) / value6;
                var value11: Float = ((value5 - value3) / 6.0 + value6 / 2.0) / value6;
                if (value == value5) {
                    value7 = value11 - value10;
                } else {
                    if (value2 == value5) {
                        value7 = 0.3333333333333333 + value9 - value11;
                    } else {
                        if (value3 == value5) {
                            value7 = 0.6666666666666666 + value10 - value9;
                        }
                    }
                }
                if (value7 < 0.0) {
                    value7 += 1.0;
                }
                if (value7 > 1.0) {
                    value7 -= 1.0;
                }
            }
            var v: Float = 0.1;
            var n7: Int;
            var n8: Int;
            var n9: Int;
            if (value8 == 0.0) {
                var n10: Int = Math.round(v * 255.0);
                n7 = n10;
                n8 = n10;
                n9 = n10;
            } else {
                var value12: Float = value7 * 6.0;
                var n11: Int = Math.floor(value7 * 6.0);
                var value13: Float = v * (1.0 - value8);
                var value14: Float = v * (1.0 - value8 * (value12 - n11));
                var value15: Float = v * (1.0 - value8 * (1.0 - (value12 - n11)));
                var value16: Float;
                var value17: Float;
                var value18: Float;
                if (n11 == 0 || n11 == 6) {
                    value16 = v;
                    value17 = value15;
                    value18 = value13;
                } else if (n11 == 1) {
                    value16 = value14;
                    value17 = v;
                    value18 = value13;
                } else if (n11 == 2) {
                    value16 = value13;
                    value17 = v;
                    value18 = value15;
                } else if (n11 == 3) {
                    value16 = value13;
                    value17 = value14;
                    value18 = v;
                } else if (n11 == 4) {
                    value16 = value15;
                    value17 = value13;
                    value18 = v;
                } else {
                    value16 = v;
                    value17 = value13;
                    value18 = value14;
                }
                n9 = Math.round(value16 * 255.0);
                n8 = Math.round(value17 * 255.0);
                n7 = Math.round(value18 * 255.0);
            }
            var color: h3d.Vector = gradient.color;
            var value19: Null<Float> = 1.0;
            if (value19 == null) {
                value19 = 1.0;
            }
            var n12: Int = Std.int(cast(value19, Float) * 255.0) << 24 | (n9 << 16 | n8 << 8 | n7);
            color.x = (n12 >> 16 & 255) / 255.0;
            color.y = (n12 >> 8 & 255) / 255.0;
            color.z = (n12 & 255) / 255.0;
            color.w = (n12 >>> 24) / 255.0;
        }
        this._level.scroller.addChildAt(this.gradient, Const.DP_ROOM_BACK);
        this.closedSideId = sideId;
        this.side = new HSprite(((lib == Assets.common ? this.getLevelAtlas(sideId) : lib)), sideId);
        var sidePivot: SpritePivot = this.side.pivot;
        sidePivot.centerFactorX = 0.5;
        sidePivot.centerFactorY = 1.0;
        sidePivot.usingFactor = true;
        sidePivot.isUndefined = false;
        this._level.scroller.addChildAt(this.side, Const.DP_ROOM_BACK);
        this.sideWid = (sideWid == null ? {
            var side: HSprite = this.side;
            var iPoint: h2d.col.IPoint;
            if (!side.destroyed && side.lib != null && side.groupName != null && side.frameData != null) {
                var frameData: FrameData;
                frameData = side.frameData;
                side.rawTile.setPosition(frameData.x, frameData.y);
                side.rawTile.setSize(frameData.wid, frameData.hei);
                var realX2: Float;
                realX2 = frameData.realX;
                var realY2: Float;
                realY2 = frameData.realY;
                var realWid: Float;
                realWid = frameData.realWid;
                var realHei: Float;
                realHei = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                if (side.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(side.pivot.coordX + realX2);
                    iPoint.y = -Std.int(side.pivot.coordY + realY2);
                } else if (side.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid * side.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * side.pivot.centerFactorY + realY2);
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = side.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = side.rawTile.height;
                iPoint = new h2d.col.IPoint();
                if (side.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(side.pivot.coordX);
                    iPoint.y = -Std.int(side.pivot.coordY);
                } else if (side.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * side.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * side.pivot.centerFactorY);
                }
            }
            side.rawTile.dx = iPoint.x;
            side.rawTile.dy = iPoint.y;
            side.rawTile.width;
        } : cast(sideWid, Int));
        var n13: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY3: Null<Float> = cast 1;
        var rtSpriteSmooth302: Null<Bool> = null;
        var rtSpriteParent302: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n13 == null) {
            n13 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "doorOcclusion", n13);
        if (rtSpriteParent302 != null) {
            rtSpriteParent302.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth302 != null) {
            hSprite3.smooth = rtSpriteSmooth302;
        }
        this.occlusion = hSprite3;
        this._level.scroller.addChildAt(this.occlusion, Const.DP_ROOM_BACK);
        this.updateDoorSkin();
    }

    public override function dispose(): Void {
        super.dispose();
        var face: HSprite = this.face;
        if (face != null && face.parent != null) {
            face.parent.removeChild(face);
        }
        var side: HSprite = this.side;
        if (side != null && side.parent != null) {
            side.parent.removeChild(side);
        }
        var gradient: HSprite = this.gradient;
        if (gradient != null && gradient.parent != null) {
            gradient.parent.removeChild(gradient);
        }
        var occlusion: HSprite = this.occlusion;
        if (occlusion != null && occlusion.parent != null) {
            occlusion.parent.removeChild(occlusion);
        }
        var hinge: HSprite = this.hinge;
        if (hinge != null && hinge.parent != null) {
            hinge.parent.removeChild(hinge);
        }
    }

    public function open(openDir: Int, durationMs: Null<Int> = 400, finalRatio: Null<Float> = 0.75): Void {
        if (this._breakable && this.broken || !this._closed) {
            return;
        }
        this.set_closed(false);
        var dir: Int = (openDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.openFactor = cast(finalRatio, Float);
        if (cast(finalRatio, Float) < 1.0) {
            this.tw.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, cast 0, this.openFactor + 0.09, TType.TLinear, (durationMs != null ? (cast(durationMs, Int) : Float) : null)).chainMs(this.openFactor, TType.TEaseOut, cast(durationMs, Int) * 1.5);
        } else {
            this.tw.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, cast 0, this.openFactor, TType.TEaseOut, (durationMs != null ? (cast(durationMs, Int) : Float) : null));
        }
        this.cd._setF(50331648, 2.0 * this.cd.baseFps, false);
        this._level.lAudio.playEventAt(this.openSfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function close(delayMs: Int = 400): Void {
        this.openFactor = 0.0;
        this.tw.create_(function(): Dynamic { return this.fxOpenFactor; }, function(value: Dynamic): Void {
            this.fxOpenFactor = cast(value, Float);
        }, null, this.openFactor, TType.TLinear, (delayMs : Float));
        this.set_closed(true);
        var inlineL41: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 30318);
        this.bumpOutOfTheDoor(inlineL41);
        var inlineL41_2: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
        this.bumpOutOfTheDoor(inlineL41_2);
        var inlineL41_3: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
        this.bumpOutOfTheDoor(inlineL41_3);
        var inlineL41_4: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 27931);
        this.bumpOutOfTheDoor(inlineL41_4);
    }

    public function bumpOutOfTheDoor(all: Array<Entity>): Void {
        var chei = Std.int(this.hei / 24.0);
        for (e in all) {
            if (e.cx != this.cx || e.cy < this.cy - chei || this.cy < e.cy) {
                continue;
            }
            e.cx += e.dir;
            e.xr = e.dir == 1 ? 0.1 : 0.9;
        }
    }

    public function openWithAKick(by: en.Hero): Void {
        var dir: Int = (((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(50331648, 2.0 * this.cd.baseFps, false);
        by.lockControlsS(0.3);
        var play: AnimManager = by.spr.get_anim().play("rollStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        play.play("rollEnd", 1, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.75;
        }
        by.bump(this.dir * 0.4, 0.0, null);
        var value: Null<Float> = 0.04;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 14332798, null);
        this.set_closed(false);
        this._level.viewport.bumpDir(this.dir, null);
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, cast 0, 1.0, TType.TLinear, cast 200);
        _tween.delayMs(50.0);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(0.7, TType.TEaseOut, cast 1500);
        this._level.lAudio.playEventAt(this.openSfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function openFast(dir: Int, finalFactor: Null<Float> = 0.7): Void {
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(50331648, 2.0 * this.cd.baseFps, false);
        var value: Null<Float> = 0.04;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, dir, 14332798, null);
        this.set_closed(false);
        this._level.viewport.bumpDir(dir, null);
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, cast 0, 1.0, TType.TLinear, cast 200);
        _tween.delayMs(50.0);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(cast(finalFactor, Float), TType.TEaseOut, cast 1500);
        this._level.lAudio.playEventAt(this.openSfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function closeFast(cb: (Void -> Void)): Void {
        var value: Null<Float> = 0.04;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this.set_closed(true);
        this._level.viewport.bumpAng((this.dir == 1 ? 0.0 : 3.14), null);
        this.openFactor = 0.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, null, 0.0, TType.TEaseIn, cast 230);
        _tween.end(() -> {
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventOn((cast loader.loadCache("sfx/inter/door_close.wav", hxd.res.Sound) : hxd.res.Sound), this, 0.75, null, null);
        this._level.viewport.shakeS(0.7, 0.4, 1.5);
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 14332798, null);
        if (cb != null) {
            cb();
        }
        return;
    }).chainMs(0.2, TType.TEaseOut, cast 100).chainMs(0.0, TType.TEaseIn, cast 100).chainMs(0.05, TType.TEaseOut, cast 100).chainMs(0.0, TType.TEaseOut, cast 100);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.updateDoorSkin();
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var carrier: Entity;
        var dir: Int;
        var trueSource: Entity;
        super.onDamage(a);
        if (a.carrier != null) {
            carrier = (a.carrier != null ? a.carrier : a.source);
            dir = carrier.dir;
        } else {
            dir = a.dirSourceToTarget();
        }
        this.lastHitDir = dir;
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            a.source.bdx *= 0.5;
            a.source.bump(-a.dirSourceToTarget() * 0.04, 0.0, null);
        }
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.lastHitDir, 8933662, null);
        this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 25, this.lastHitDir);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, 0.08 + Math.random() * 0.039999999999999994, 0.0, TType.TLinear, 150.0);
        var carrier2: Entity;
        if (a.carrier != null) {
            carrier2 = a.carrier;
        } else {
            carrier2 = a.source;
        }
        if (carrier2 != null && Std.is(a.carrier != null ? a.carrier : a.source, en.Bullet)) {
            trueSource = (cast (a.carrier != null ? a.carrier : a.source) : en.Bullet).parent;
        } else {
            trueSource = a.source;
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var dirSourceToTarget: Int = a.dirSourceToTarget();
        this.lastHitDir = dirSourceToTarget;
        dirSourceToTarget = (dirSourceToTarget >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dirSourceToTarget) {
            this.onDirChange(dirSourceToTarget);
        }
        @:bypassAccessor this.dir = dirSourceToTarget;
        if (this.life > 0) {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, 0.08 + Math.random() * 0.039999999999999994, 0.0, TType.TLinear, 150.0);
        }
        if (!this._breakable && (!this.locked || (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) && this.tryToUnlock((cast a.source : en.Hero)))) {
            this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.lastHitDir, 8933662, null);
            this.locked = false;
            this.open(this.lastHitDir, 150, null);
        }
        if (this._closed && !this._breakable) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(413138944, (0.06 + Math.random() * 0.06) * cd3.baseFps, false);
            this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.lastHitDir, 9220541, null);
            if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                a.source.bump(this.lastHitDir * 0.03, 0.0, null);
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        if (this.maxLife > 3 && prevLife >= this.maxLife * 0.25 && !this.cd._hasSetF(765460480, (cast 20) * this.cd.baseFps, false)) {
            super.heal(5 + Std.random(6));
            return true;
        }
        return false;
    }

    public function doorExplosionFx(): Void {
        this._level.fx.doorExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.lastHitDir, 14063996);
        this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 50, this.lastHitDir);
        this._level.viewport.bumpAng((this.dir == 1 ? 0.0 : 3.14), null);
    }

    public override function onDie(): Void {
        this.broken = true;
        this.set_closed(false);
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function():Dynamic { return this.fxOpenFactor; }, function(v:Dynamic):Void { this.fxOpenFactor = cast(v,Float);}, cast 0, 1.0, TType.TBurnIn, cast 150);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(0.7, TType.TEaseOut, cast 1500);
        this.applyPermanentlyOpen();
        if (Main.ME.options.assistMode.modeAuto && pr.Game.ME.hero != null) {
            var dir: Int = (pr.Game.ME.hero.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.lastHitDir = dir;
        }
        this.doorExplosionFx();
        var flag: Bool;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var dir2: Int;
            if (e == null) {
                dir2 = this.dir;
            } else {
                dir2= ((this.cx+this.xr)*24.0 > (e.cx+e.xr)*24.0 ? -1 : 1);
            }
            var flag2: Bool;
            if (dir2 == this.lastHitDir) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var halfHeight = 0.020833333333333332;
                    var value2 = this.cx + this.xr - (e.cx + e.xr);
                    var value3 = this.cy + this.yr - halfHeight * this.hei - (e.cy + e.yr - halfHeight * e.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag2 = value <= 49.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var value4:Float = this.cy - e.cy;
                var distY = (value4 < 0.0 ? -value4 : value4);
                flag = distY <= 2.0;
            } else {
                flag = false;
            }
            if (flag && e.canBeHitBy(this) && e._team == this._level.teamMob) {
                e.bump(this.lastHitDir * 0.4, 0.0, null);
                e.setAffectS(8, 3.0);
                e.cd._setF(574619648,3.0*e.cd.baseFps,false);
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this._level.game.hasGameplayMod(GameplayMod.ExplodingDoors)) {
            var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
            g.init();
            g.cd._setF(369098752,(cast 1)*g.cd.baseFps,false);
            g.dx = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            var ySpeed = 0.3+Math.random()*0.2;
            g.dy = -ySpeed;
            var fx: Fx = this._level.fx;
            var r: Float = cast 6;
            var all: Array<Entity> = this._level.entities;
            g.onAboutToExplode = () -> fx.warnCircle((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 0.3, null);
            g.onTrigger = () -> {
                var value2: Float;
                var value5: Float;
                var value3: en.gr.EnemyGrenade;
                var value4: Float;
                var flag3: Bool;
                var tr0_var361_2: Bool;
                var flag: Int;
                var values: Array<Float>;
                var value6: Float;
                var a: tool.atk.AttackData;
                var values2: Array<Float>;
                var value7: Float;
                var this2: en.inter.Door;
                var gameHero: en.Hero;
                var this3: en.inter.Door;
                var value8: Dynamic;
                var brutalityTier3: Int;
                fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, 8401798);
                var n: Int = 0;
                while(n<all.length){
                    var e=all[n];
                    n++;
                    if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            if (e == null) {
                                value5 = 99999.0;
                            } else {
                                var mul = 0.020833333333333332;
                                var dx = g.cx+g.xr-(e.cx+e.xr);
                                var dy = g.cy+g.yr-mul*g.hei-(e.cy+e.yr-mul*e.hei);
                                value5 = dx*dx+dy*dy;
                            }
                            value2 = Math.sqrt(value5);
                        }
                        flag3 = value2 <= r;
                    } else {
                        flag3 = false;
                    }
                    if (flag3 && (Std.is(e, en.Hero) || Std.is(e, en.Mob))) {
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = g;
                        var tr0_var13: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            if (g._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = g._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            tr0_var361_2 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    tr0_var361_2 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
                        if (e._team == this._level.teamHero) {
                            values = [10.0];
                            var randomSource:libs.Rand=null;
                            if (values.length == 1) {
                                if (Cdb.NO_RANDOM) {
                                    value6 = values[0];
                                } else {
                                    var value9: Float = values[0];
                                    var value10: Float;
                                    if (randomSource == null) {
                                        value10 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                        randomSource.seed = seed;
                                        value10 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value11: Float = value9 * value10;
                                    var value12: Float;
                                    if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                                        value12 = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0)));
                                    } else {
                                        value12 = value11;
                                    }
                                    value6 = value12;
                                }
                            } else {
                                if (randomSource == null) {
                                    var value13: Float = values[0];
                                    var upper=values[1];
                                    value6 = value13 + Math.random() * (upper - value13);
                                } else {
                                    var value14: Float = values[0];
                                    var seed2: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                    randomSource.seed = seed2;
                                    value6 = value14 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value14);
                                }
                            }
                            a = tool.atk.AttackUtils.createFromMob(this, value6, null);
                            a.addTag(9);
                            tool.atk.AttackUtils.hit(a, e);
                        } else {
                            values2 = [135.0];
                            var randomSource:libs.Rand=null;
                            if (values2.length == 1) {
                                if (Cdb.NO_RANDOM) {
                                    value7 = values2[0];
                                } else {
                                    var value15: Float = values2[0];
                                    var value16: Float;
                                    if (randomSource == null) {
                                        value16 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed3: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                        randomSource.seed = seed3;
                                        value16 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value17: Float = value15 * value16;
                                    var value18: Float;
                                    if (Type.typeof(values2[0]) == Type.ValueType.TInt) {
                                        value18 = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0)));
                                    } else {
                                        value18 = value17;
                                    }
                                    value7 = value18;
                                }
                            } else {
                                if (randomSource == null) {
                                    var value19: Float = values2[0];
                                    var upper=values2[1];
                                    value7 = value19 + Math.random() * (upper - value19);
                                } else {
                                    var value20: Float = values2[0];
                                    var seed4: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                    randomSource.seed = seed4;
                                    value7 = value20 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (values2[1] - value20);
                                }
                            }
                            this2 = this;
                            gameHero = this2._level.game.hero;
                            var brutalityTier: Int = gameHero.brutalityTier;
                            var survivalTier: Int = gameHero.survivalTier;
                            var tacticTier: Int = gameHero.tacticTier;
                            var survivalTier3: Int;
                            if (tacticTier < survivalTier) {
                                survivalTier3 = survivalTier;
                            } else {
                                survivalTier3 = tacticTier;
                            }
                            this3 = this;
                            value8 = value7;
                            if (survivalTier3 < brutalityTier) {
                                brutalityTier3 = brutalityTier;
                            } else {
                                brutalityTier3 = survivalTier3;
                            }
                            a = tool.atk.AttackUtils.createFromHero(this3, value8, brutalityTier3);
                            a.addTag(7);
                            tool.atk.AttackUtils.hit(a, e);
                        }
                    }
                }
                return;
            };
        }
        this.updateLightBlocking();
        this.updateDoorSkin();
    }

    public function updateLightBlocking(): Void {
        if (this._closed && !this.broken && this.life > 0 && !this.destroyed) {
            if (this.lightSegment == null) {
                this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
                this.lightSegment.setValues((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 0.1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - Std.int(this.hei / 24.0) * 24 + 0.1);
            }
        } else {
            if (this.lightSegment != null) {
                this._level.scroller.lightVisibility.releaseDynamicWall(this.lightSegment);
                this.lightSegment = null;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._closed && !this.broken && this._breakable) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
                var flag: Bool;
                if (e.cy >= this.cy - Std.int(this.hei / 24.0) && this.cy >= e.cy) {
                    if (e.dir == ((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1)) {
                        var value: Float;
                        value = e.cx - this.cx;
                        flag = (value < 0.0 ? -value : value) <= 1.0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag && !this.cd._hasSetF(1008730112, this.cd.baseFps, false)) {
                    tool.atk.AttackUtils.createFromHeroAndHit(e, 1, Std.int((e.brutalityTier + e.survivalTier + e.tacticTier) / 3.0), this);
                }
            }
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (h.cy >= this.cy - Std.int(this.hei / 24.0) && this.cy >= h.cy) {
                    if (h.canBreakDoors()) {
                        if (h.dir == ((this.cx + this.xr) * 24.0 < (h.cx + h.xr) * 24.0 ? -1 : 1)) {
                            var value2: Float;
                            value2 = h.cx - this.cx;
                            if ((value2 < 0.0 ? -value2 : value2) <= 1.0 && !this.cd._hasSetF(1010827264, this.cd.baseFps, false)) {
                                tool.atk.AttackUtils.createFromHeroAndHit(h, 1, Std.int((h.brutalityTier + h.survivalTier + h.tacticTier) / 3.0), this);
                            }
                        }
                    }
                    var value3: Float;
                    value3 = (this.cx + this.xr) * 24.0 - (h.cx + h.xr) * 24.0;
                    var flag2: Bool;
                    if ((value3 < 0.0 ? -value3 : value3) <= 31.200000000000003) {
                        if (h.affects[96].length > 0) {
                            if (h.dir == ((this.cx + this.xr) * 24.0 < (h.cx + h.xr) * 24.0 ? -1 : 1)) {
                                var value4: Float;
                                value4 = h.dx + h.bdx;
                                flag2 = (value4 < 0.0 ? -value4 : value4) >= 0.1;
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(h, 1, Std.int((h.brutalityTier + h.survivalTier + h.tacticTier) / 3.0), this);
                    }
                }
            }
        }
        if (!this._closed && !this.broken && !this.cd.fastCheck.exists(50331648)) {
            var heroIsNear: Bool = false;
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (h.cy >= this.cy - Std.int(this.hei / 24.0) && this.cy + 2 >= h.cy && Math.abs(h.cx - this.cx) < 4.0) {
                    heroIsNear = true;
                    break;
                }
            }
            if (!heroIsNear && this.autoClose) {
                this.close();
            }
        }
        this.updateLightBlocking();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hinge2: HSprite = this.hinge;
        hinge2.x = ((this.cx + this.xr) * 24.0);
        var hinge3: HSprite = this.hinge;
        hinge3.y = ((this.cy + this.yr) * 24.0);
        var spr2: HSprite = this.spr;
        var x: Float = spr2.x - Std.int(this.dir * this.sideWid * 0.5);
        spr2.x = x;
        if (this.cd.fastCheck.exists(413138944) && !this.broken) {
            var spr3: HSprite = this.spr;
            var x2: Float = spr3.x + Math.cos(3.14 * pr.Game.ME.ftime * 0.9 * this.cd._getRatio(413138944));
            spr3.x = x2;
        }
        var face3: HSprite = this.face;
        var hei2: Float = this.hei;
        var face2: HSprite = this.face;
        var iPoint: h2d.col.IPoint;
        if (!face2.destroyed && face2.lib != null && face2.groupName != null && face2.frameData != null) {
            var frameData2: FrameData = face2.frameData;
            face2.rawTile.setPosition(frameData2.x, frameData2.y);
            face2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var owner1505 = face2.pivot;
            if (!owner1505.isUndefined && !owner1505.usingFactor) {
                iPoint.x = -Std.int(face2.pivot.coordX + realX2);
                iPoint.y = -Std.int(face2.pivot.coordY + realY2);
            } else {
                var pv1 = face2.pivot;
                if (!pv1.isUndefined && pv1.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * face2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * face2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = face2.rawTile.width;
            var rawTileHeight: Float = face2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pv2 = face2.pivot;
            if (!pv2.isUndefined && !pv2.usingFactor) {
                iPoint.x = -Std.int(face2.pivot.coordX);
                iPoint.y = -Std.int(face2.pivot.coordY);
            } else {
                var pv3 = face2.pivot;
                if (!pv3.isUndefined && pv3.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * face2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * face2.pivot.centerFactorY);
                }
            }
        }
        face2.rawTile.dx = iPoint.x;
        face2.rawTile.dy = iPoint.y;
        face3.scaleY = hei2 / face2.rawTile.height;
        var side2: HSprite = this.side;
        var hei3: Float = this.hei;
        var side3: HSprite = this.side;
        var iPoint2: h2d.col.IPoint;
        if (!side3.destroyed && side3.lib != null && side3.groupName != null && side3.frameData != null) {
            var frameData3: FrameData = side3.frameData;
            side3.rawTile.setPosition(frameData3.x, frameData3.y);
            side3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var owner3570 = side3.pivot;
            if (!owner3570.isUndefined && !owner3570.usingFactor) {
                iPoint2.x = -Std.int(side3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(side3.pivot.coordY + realY3);
            } else {
                var pv4 = side3.pivot;
                if (!pv4.isUndefined && pv4.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * side3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * side3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = side3.rawTile.width;
            var rawTileHeight2: Float = side3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pv5 = side3.pivot;
            if (!pv5.isUndefined && !pv5.usingFactor) {
                iPoint2.x = -Std.int(side3.pivot.coordX);
                iPoint2.y = -Std.int(side3.pivot.coordY);
            } else {
                var pv6 = side3.pivot;
                if (!pv6.isUndefined && pv6.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * side3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * side3.pivot.centerFactorY);
                }
            }
        }
        side3.rawTile.dx = iPoint2.x;
        side3.rawTile.dy = iPoint2.y;
        side2.scaleY = hei3 / side3.rawTile.height;
        var face4: HSprite = this.face;
        face4.x = this.spr.x;
        var face5: HSprite = this.face;
        face5.y = this.spr.y;
        var face6: HSprite = this.face;
        face6.scaleX = this.dir * this.fxOpenFactor;
        var side4: HSprite = this.side;
        var faceX: Float = this.face.x;
        var face7: HSprite = this.face;
        var iPoint3: h2d.col.IPoint;
        if (!face7.destroyed && face7.lib != null && face7.groupName != null && face7.frameData != null) {
            var frameData4: FrameData = face7.frameData;
            face7.rawTile.setPosition(frameData4.x, frameData4.y);
            face7.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var owner5986 = face7.pivot;
            if (!owner5986.isUndefined && !owner5986.usingFactor) {
                iPoint3.x = -Std.int(face7.pivot.coordX + realX4);
                iPoint3.y = -Std.int(face7.pivot.coordY + realY4);
            } else {
                var pv7 = face7.pivot;
                if (!pv7.isUndefined && pv7.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * face7.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * face7.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = face7.rawTile.width;
            var rawTileHeight3: Float = face7.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var pv8 = face7.pivot;
            if (!pv8.isUndefined && !pv8.usingFactor) {
                iPoint3.x = -Std.int(face7.pivot.coordX);
                iPoint3.y = -Std.int(face7.pivot.coordY);
            } else {
                var pv9 = face7.pivot;
                if (!pv9.isUndefined && pv9.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * face7.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * face7.pivot.centerFactorY);
                }
            }
        }
        face7.rawTile.dx = iPoint3.x;
        face7.rawTile.dy = iPoint3.y;
        side4.x = faceX + face7.rawTile.width * this.face.scaleX + this.sideWid * 0.5 * this.side.scaleX;
        var side5: HSprite = this.side;
        side5.y = this.face.y;
        if (this.openSideId == null) {
            var side6: HSprite = this.side;
            side6.scaleX = this.dir * (1.0 - this.fxOpenFactor);
        } else {
            var r: Float = 0.6;
            var side7: HSprite = this.side;
            side7.scaleX = (this.fxOpenFactor < r ? this.dir * (1.0 - this.fxOpenFactor) : this.dir * (1.0 - (this.fxOpenFactor - r) / (1.0 - r)));
            if (this.fxOpenFactor >= r && this.side.groupName != this.openSideId) {
                                this.side.set(null, this.openSideId);
            }
            if (this.fxOpenFactor < r && this.side.groupName != this.closedSideId) {
                                this.side.set(null, this.closedSideId);
            }
        }
        var gradient2: HSprite = this.gradient;
        gradient2.x = this.face.x;
        gradient2.y = this.face.y;
        var gradient3: HSprite = this.gradient;
        var face8: HSprite = this.face;
        var iPoint4: h2d.col.IPoint;
        if (!face8.destroyed && face8.lib != null && face8.groupName != null && face8.frameData != null) {
            var frameData5: FrameData = face8.frameData;
            face8.rawTile.setPosition(frameData5.x, frameData5.y);
            face8.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            iPoint4 = new h2d.col.IPoint();
            var owner9554 = face8.pivot;
            if (!owner9554.isUndefined && !owner9554.usingFactor) {
                iPoint4.x = -Std.int(face8.pivot.coordX + realX5);
                iPoint4.y = -Std.int(face8.pivot.coordY + realY5);
            } else {
                var pv10 = face8.pivot;
                if (!pv10.isUndefined && pv10.usingFactor) {
                    iPoint4.x = -Std.int(realWid5 * face8.pivot.centerFactorX + realX5);
                    iPoint4.y = -Std.int(realHei5 * face8.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = face8.rawTile.width;
            var rawTileHeight4: Float = face8.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            var pv11 = face8.pivot;
            if (!pv11.isUndefined && !pv11.usingFactor) {
                iPoint4.x = -Std.int(face8.pivot.coordX);
                iPoint4.y = -Std.int(face8.pivot.coordY);
            } else {
                var pv12 = face8.pivot;
                if (!pv12.isUndefined && pv12.usingFactor) {
                    iPoint4.x = -Std.int(rawTileWidth4 * face8.pivot.centerFactorX);
                    iPoint4.y = -Std.int(rawTileHeight4 * face8.pivot.centerFactorY);
                }
            }
        }
        face8.rawTile.dx = iPoint4.x;
        face8.rawTile.dy = iPoint4.y;
        var value: Float = face8.rawTile.width * this.face.scaleX;
        var gradient4: HSprite = this.gradient;
        var iPoint5: h2d.col.IPoint;
        if (!gradient4.destroyed && gradient4.lib != null && gradient4.groupName != null && gradient4.frameData != null) {
            var frameData6: FrameData = gradient4.frameData;
            gradient4.rawTile.setPosition(frameData6.x, frameData6.y);
            gradient4.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            iPoint5 = new h2d.col.IPoint();
            var owner11577 = gradient4.pivot;
            if (!owner11577.isUndefined && !owner11577.usingFactor) {
                iPoint5.x = -Std.int(gradient4.pivot.coordX + realX6);
                iPoint5.y = -Std.int(gradient4.pivot.coordY + realY6);
            } else {
                var pv13 = gradient4.pivot;
                if (!pv13.isUndefined && pv13.usingFactor) {
                    iPoint5.x = -Std.int(realWid6 * gradient4.pivot.centerFactorX + realX6);
                    iPoint5.y = -Std.int(realHei6 * gradient4.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = gradient4.rawTile.width;
            var rawTileHeight5: Float = gradient4.rawTile.height;
            iPoint5 = new h2d.col.IPoint();
            var pv14 = gradient4.pivot;
            if (!pv14.isUndefined && !pv14.usingFactor) {
                iPoint5.x = -Std.int(gradient4.pivot.coordX);
                iPoint5.y = -Std.int(gradient4.pivot.coordY);
            } else {
                var pv15 = gradient4.pivot;
                if (!pv15.isUndefined && pv15.usingFactor) {
                    iPoint5.x = -Std.int(rawTileWidth5 * gradient4.pivot.centerFactorX);
                    iPoint5.y = -Std.int(rawTileHeight5 * gradient4.pivot.centerFactorY);
                }
            }
        }
        gradient4.rawTile.dx = iPoint5.x;
        gradient4.rawTile.dy = iPoint5.y;
        gradient3.scaleX = value / gradient4.rawTile.width;
        var gradient5: HSprite = this.gradient;
        var face9: HSprite = this.face;
        var iPoint6: h2d.col.IPoint;
        if (!face9.destroyed && face9.lib != null && face9.groupName != null && face9.frameData != null) {
            var frameData7: FrameData = face9.frameData;
            face9.rawTile.setPosition(frameData7.x, frameData7.y);
            face9.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            iPoint6 = new h2d.col.IPoint();
            var owner13721 = face9.pivot;
            if (!owner13721.isUndefined && !owner13721.usingFactor) {
                iPoint6.x = -Std.int(face9.pivot.coordX + realX7);
                iPoint6.y = -Std.int(face9.pivot.coordY + realY7);
            } else {
                var pv16 = face9.pivot;
                if (!pv16.isUndefined && pv16.usingFactor) {
                    iPoint6.x = -Std.int(realWid7 * face9.pivot.centerFactorX + realX7);
                    iPoint6.y = -Std.int(realHei7 * face9.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = face9.rawTile.width;
            var rawTileHeight6: Float = face9.rawTile.height;
            iPoint6 = new h2d.col.IPoint();
            var pv17 = face9.pivot;
            if (!pv17.isUndefined && !pv17.usingFactor) {
                iPoint6.x = -Std.int(face9.pivot.coordX);
                iPoint6.y = -Std.int(face9.pivot.coordY);
            } else {
                var pv18 = face9.pivot;
                if (!pv18.isUndefined && pv18.usingFactor) {
                    iPoint6.x = -Std.int(rawTileWidth6 * face9.pivot.centerFactorX);
                    iPoint6.y = -Std.int(rawTileHeight6 * face9.pivot.centerFactorY);
                }
            }
        }
        face9.rawTile.dx = iPoint6.x;
        face9.rawTile.dy = iPoint6.y;
        var value2: Float = face9.rawTile.height * this.face.scaleY;
        var gradient6: HSprite = this.gradient;
        var iPoint7: h2d.col.IPoint;
        if (!gradient6.destroyed && gradient6.lib != null && gradient6.groupName != null && gradient6.frameData != null) {
            var frameData8: FrameData = gradient6.frameData;
            gradient6.rawTile.setPosition(frameData8.x, frameData8.y);
            gradient6.rawTile.setSize(frameData8.wid, frameData8.hei);
            var realX8: Float = frameData8.realX;
            var realY8: Float = frameData8.realY;
            var realWid8: Float = frameData8.realWid;
            var realHei8: Float = frameData8.realHei;
            iPoint7 = new h2d.col.IPoint();
            var owner15748 = gradient6.pivot;
            if (!owner15748.isUndefined && !owner15748.usingFactor) {
                iPoint7.x = -Std.int(gradient6.pivot.coordX + realX8);
                iPoint7.y = -Std.int(gradient6.pivot.coordY + realY8);
            } else {
                var pv19 = gradient6.pivot;
                if (!pv19.isUndefined && pv19.usingFactor) {
                    iPoint7.x = -Std.int(realWid8 * gradient6.pivot.centerFactorX + realX8);
                    iPoint7.y = -Std.int(realHei8 * gradient6.pivot.centerFactorY + realY8);
                }
            }
        } else {
            var rawTileWidth7: Float = gradient6.rawTile.width;
            var rawTileHeight7: Float = gradient6.rawTile.height;
            iPoint7 = new h2d.col.IPoint();
            var pv20 = gradient6.pivot;
            if (!pv20.isUndefined && !pv20.usingFactor) {
                iPoint7.x = -Std.int(gradient6.pivot.coordX);
                iPoint7.y = -Std.int(gradient6.pivot.coordY);
            } else {
                var pv21 = gradient6.pivot;
                if (!pv21.isUndefined && pv21.usingFactor) {
                    iPoint7.x = -Std.int(rawTileWidth7 * gradient6.pivot.centerFactorX);
                    iPoint7.y = -Std.int(rawTileHeight7 * gradient6.pivot.centerFactorY);
                }
            }
        }
        gradient6.rawTile.dx = iPoint7.x;
        gradient6.rawTile.dy = iPoint7.y;
        gradient5.scaleY = value2 / gradient6.rawTile.height;
        if (this.occlusion != null && !this.occlusion.destroyed) {
            var occlusion2: HSprite = this.occlusion;
            occlusion2.scaleY = this.hei / 24.0;
            var occlusion3: HSprite = this.occlusion;
            var sideX: Float = this.side.x;
            var sideScaleX: Float = this.side.scaleX;
            var side10: HSprite = this.side;
            var iPoint8: h2d.col.IPoint;
            if (!side10.destroyed && side10.lib != null && side10.groupName != null && side10.frameData != null) {
                var frameData9: FrameData;
                frameData9 = side10.frameData;
                side10.rawTile.setPosition(frameData9.x, frameData9.y);
                side10.rawTile.setSize(frameData9.wid, frameData9.hei);
                var realX9: Float;
                realX9 = frameData9.realX;
                var realY9: Float;
                realY9 = frameData9.realY;
                var realWid9: Float;
                realWid9 = frameData9.realWid;
                var realHei9: Float;
                realHei9 = frameData9.realHei;
                iPoint8 = new h2d.col.IPoint();
                var owner18393 = side10.pivot;
                if (!owner18393.isUndefined && !owner18393.usingFactor) {
                    iPoint8.x = -Std.int(side10.pivot.coordX + realX9);
                    iPoint8.y = -Std.int(side10.pivot.coordY + realY9);
                } else {
                    var pv22 = side10.pivot;
                    if (!pv22.isUndefined && pv22.usingFactor) {
                        iPoint8.x = -Std.int(realWid9 * side10.pivot.centerFactorX + realX9);
                        iPoint8.y = -Std.int(realHei9 * side10.pivot.centerFactorY + realY9);
                    }
                }
            } else {
                var rawTileWidth8: Float;
                rawTileWidth8 = side10.rawTile.width;
                var rawTileHeight8: Float;
                rawTileHeight8 = side10.rawTile.height;
                iPoint8 = new h2d.col.IPoint();
                var pv23 = side10.pivot;
                if (!pv23.isUndefined && !pv23.usingFactor) {
                    iPoint8.x = -Std.int(side10.pivot.coordX);
                    iPoint8.y = -Std.int(side10.pivot.coordY);
                } else {
                    var pv24 = side10.pivot;
                    if (!pv24.isUndefined && pv24.usingFactor) {
                        iPoint8.x = -Std.int(rawTileWidth8 * side10.pivot.centerFactorX);
                        iPoint8.y = -Std.int(rawTileHeight8 * side10.pivot.centerFactorY);
                    }
                }
            }
            side10.rawTile.dx = iPoint8.x;
            side10.rawTile.dy = iPoint8.y;
            occlusion3.x = sideX + sideScaleX * side10.rawTile.width;
            var occlusion4: HSprite = this.occlusion;
            occlusion4.y = this.spr.y;
            var occlusion5: HSprite = this.occlusion;
            occlusion5.scaleX = this.dir * 0.3 * (1.0 - 0.5 * this.fxOpenFactor);
            this.occlusion.alpha = (this.fxOpenFactor > 0.0 ? 0.5 : 0.0);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (this._closed) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public function tryToUnlock(by: en.Hero): Bool {
        return false;
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (!this.locked || this.tryToUnlock(by)) {
            this.locked = false;
            var byPos: Float = (by.cx + by.xr) * 24.0;
            this.open(((this.cx + this.xr) * 24.0 < byPos ? -1 : 1), null, null);
        }
        if (this.locked) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function applyCollisions(): Void {
        var levelMap: LevelMap;
        var c: Int;
        var c1: Int;
        var levelMap2: LevelMap;
        var flag: Bool;
        var fastSpot: SpotFlags;
        var n: Int;
        var flag2: Bool;
        var map3: LevelMap;
        var n2: Int;
        var flag3: Bool;
        var fastSpot2: SpotFlags;
        var n3: Int;
        var flag4: Bool;
        var fastSpot3: SpotFlags;
        var n4: Int;
        var flag5: Bool;
        var map5: LevelMap;
        var n5: Int;
        var flag6: Bool;
        var fastSpot4: SpotFlags;
        var n6: Int;
        var n7: Int = Std.int(this.hei / 24.0);
        for (d in 0...n7) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            c = levelMap.collisions[this.cx + (this.cy - d) * levelMap.wid];
            c1 = c & -3;
            c1 = (this._closed ? c1 | 1 : c1 & -2);
            c1 = c1 & -5;
            c1 = c1 | 32;
            c = c1;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            levelMap2.collisions[this.cx + (this.cy - d) * levelMap2.wid] = c1;
        }
        if (this._closed) {
            var map2: LevelMap = this._level.map;
            var n8: Int = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map2.wid;
            if (n8 >= map2.fastSpots.length) {
                flag = false;
            } else {
                fastSpot = map2.fastSpots[n8];
                var spotK: Int = 19;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            flag2 = !flag;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this._level.map.addSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
        } else {
            if (!this._closed) {
                map3 = this._level.map;
                n2 = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map3.wid;
                if (n2 >= map3.fastSpots.length) {
                    flag3 = false;
                } else {
                    fastSpot2 = map3.fastSpots[n2];
                    var spotK2: Int = 19;
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                this._level.map.removeSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
            }
        }
        if (this._closed) {
            var map4: LevelMap = this._level.map;
            var n9: Int = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map4.wid;
            if (n9 >= map4.fastSpots.length) {
                flag4 = false;
            } else {
                fastSpot3 = map4.fastSpots[n9];
                var spotK3: Int = 20;
                if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag4 = true; } else { flag4 = false; }
            }
            flag5 = !flag4;
        } else {
            flag5 = false;
        }
        if (flag5) {
            this._level.map.addSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
        } else {
            if (!this._closed) {
                map5 = this._level.map;
                n5 = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map5.wid;
                if (n5 >= map5.fastSpots.length) {
                    flag6 = false;
                } else {
                    fastSpot4 = map5.fastSpots[n5];
                    var spotK4: Int = 20;
                    if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag6 = true; } else { flag6 = false; }
                }
            } else {
                flag6 = false;
            }
            if (flag6) {
                this._level.map.removeSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Door.__eclids;
    }
}
