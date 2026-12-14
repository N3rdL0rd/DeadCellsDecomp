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
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.Visibility.Wall;
class Door extends en.Interactive {
    public static var __eclids: Array<Int> = [30924, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Door);

    public var face: HSprite;
    public var side: HSprite;
    public var closedSideId: String;
    public var openSideId: String;
    public var hinge: HSprite;
    public var occlusion: HSprite;
    public var sideWid: Int;
    public var darkColorsApplied: Bool;
    public var gradient: HSprite;
    public var fxOpenFactor: Float;
    public var openFactor: Float;
    public var _breakable: Bool;
    public var broken: Bool;
    public var lastHitDir: Int;
    public var locked: Bool;
    public var autoClose: Bool;
    public var _closed: Bool;
    public var lightSegment: Wall;
    public var openSfx: hxd.res.Sound;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.lastHitDir = 1;
        this.broken = false;
        this.openFactor = 0.0;
        this.darkColorsApplied = false;
        super(lvl, x, y);
        super.disableAllPhysics(true);
        super.set_team(this._level.teamMob);
        super.initLife(1.0, null);
        super.set_targetable(true);
        this.locked = false;
        this.set_breakable(false);
        this.autoClose = true;
        this.activationPriority = 2.0;
        this.setAffectS(25, 99999.0, 0.0, null);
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
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_open.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.destroyed) {
            this.applyPermanentlyOpen();
        }
    }

    public function applyPermanentlyOpen(): Void {
        var var2: LevelMap;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var2.removeSpot(3, this.cx, this.cy);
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

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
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
            this.setAffectS(22, 99999.0, 0.0, null);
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
        var var16: Float;
        var var20: Float;
        var var26: Float;
        var var31: Float;
        var var145: Float;
        var var39: Float;
        var var151: Float;
        var var157: Float;
        var var163: Float;
        var var51: Int;
        var var184: Int;
        var var185: Int;
        var var186: Int;
        var var188: Float;
        var var189: Int;
        var var191: Float;
        var var193: Float;
        var var199: Float;
        var var201: Float;
        var var202: Float;
        var var203: Float;
        this.gradient.set_visible(this.spr.visible && this.life > 0);
        this.face.set_visible(this.side.set_visible(this.hinge.set_visible(this.spr.visible)));
        if (!this.occlusion.destroyed) {
            this.occlusion.set_visible(this.spr.visible && this.life > 0);
        }
        if (this.life <= 0 && !this.darkColorsApplied) {
            this.darkColorsApplied = true;
            var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
            var w2: Float = scrollerFogColor.w;
            if (w2 < 0.0) {
                var16 = 0.0;
            } else {
                if (w2 > 1.0) {
                    var16 = 1.0;
                } else {
                    var16 = w2;
                }
            }
            var var110: Int = Std.int(var16 * 255.0 + 0.499) << 24;
            var x2: Float = scrollerFogColor.x;
            if (x2 < 0.0) {
                var20 = 0.0;
            } else {
                if (x2 > 1.0) {
                    var20 = 1.0;
                } else {
                    var20 = x2;
                }
            }
            var var116: Int = var110 | Std.int(var20 * 255.0 + 0.499) << 16;
            var y2: Float = scrollerFogColor.y;
            if (y2 < 0.0) {
                var26 = 0.0;
            } else {
                if (y2 > 1.0) {
                    var26 = 1.0;
                } else {
                    var26 = y2;
                }
            }
            var var123: Int = var116 | Std.int(var26 * 255.0 + 0.499) << 8;
            var z2: Float = scrollerFogColor.z;
            if (z2 < 0.0) {
                var31 = 0.0;
            } else {
                if (z2 > 1.0) {
                    var31 = 1.0;
                } else {
                    var31 = z2;
                }
            }
            var var131: Int = var123 | Std.int(var31 * 255.0 + 0.499) & 16777215;
            var var140: Float = (var131 >> 16 & 255) / 255.0;
            var var142: Float = (var131 >> 8 & 255) / 255.0;
            var var144: Float = (var131 & 255) / 255.0;
            if (var142 >= var140 && var144 >= var140) {
                var145 = var140;
            } else {
                if (var144 >= var142) {
                    var145 = var142;
                } else {
                    var145 = var144;
                }
            }
            if (var140 >= var142 && var140 >= var144) {
                var39 = var140;
            } else {
                if (var142 >= var144) {
                    var39 = var142;
                } else {
                    var39 = var144;
                }
            }
            var var40: Float = var39 - var145;
            var var41: Float = 0.0;
            var var42: Float = 0.0;
            if (var40 != 0.0) {
                var42 = var40 / var39;
                var151 = ((var39 - var140) / 6.0 + var40 / 2.0) / var40;
                var157 = ((var39 - var142) / 6.0 + var40 / 2.0) / var40;
                var163 = ((var39 - var144) / 6.0 + var40 / 2.0) / var40;
                if (var140 == var39) {
                    var41 = var163 - var157;
                } else {
                    if (var142 == var39) {
                        var41 = 0.3333333333333333 + var151 - var163;
                    } else {
                        if (var144 == var39) {
                            var41 = 0.6666666666666666 + var157 - var151;
                        }
                    }
                }
                if (var41 < 0.0) {
                    var41 += 1.0;
                }
                if (var41 > 1.0) {
                    var41 -= 1.0;
                }
            }
            if (var42 == 0.0) {
                var51 = Math.round(0.1 * 255.0);
                var184 = var51;
                var185 = var51;
                var186 = var51;
            } else {
                var188 = var41 * 6.0;
                var189 = Math.floor(var41 * 6.0);
                var191 = 0.1 * (1.0 - var42);
                var193 = 0.1 * (1.0 - var42 * (var188 - var189));
                var199 = 0.1 * (1.0 - var42 * (1.0 - (var188 - var189)));
                if (var189 != 0 && var189 != 6) {
                    switch (var189) {
                        case 1:
                            var201 = var193;
                            var202 = 0.1;
                            var203 = var191;
                        case 2:
                            var201 = var191;
                            var202 = 0.1;
                            var203 = var199;
                        case 3:
                            var201 = var191;
                            var202 = var193;
                            var203 = 0.1;
                        case 4:
                            var201 = var199;
                            var202 = var191;
                            var203 = 0.1;
                        default:
                            var201 = 0.1;
                            var202 = var191;
                            var203 = var193;
                    }
                } else {
                    var201 = 0.1;
                    var202 = var199;
                    var203 = var191;
                }
                var186 = Math.round(var201 * 255.0);
                var185 = Math.round(var202 * 255.0);
                var184 = Math.round(var203 * 255.0);
            }
            var dark: Int = var186 << 16 | var185 << 8 | var184;
            var var61: Null<Float> = 0.7;
            var var62: Null<Float> = null;
            if (var61 == null) {
                var61 = 1.0;
            }
            if (null == null) {
                var62 = 1.0 - cast(var61, Float);
            }
            var var239: Float = cast(var61, Float) * (dark >>> 16 & 255) / 255.0;
            var var244: Float = cast(var61, Float) * (dark >>> 8 & 255) / 255.0;
            var var249: Float = cast(var61, Float) * (dark & 255) / 255.0;
            var var66: Array<Float> = [cast(var62, Float) + var239, var244, var249, 0.0, var239, cast(var62, Float) + var244, var249, 0.0, var239, var244, cast(var62, Float) + var249, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.face.set_colorMatrix(h3d.Matrix.L(var66));
            var var316: Null<Float> = 0.5;
            var var71: Null<Float> = null;
            if (var316 == null) {
                var316 = 1.0;
            }
            if (null == null) {
                var71 = 1.0 - cast(var316, Float);
            }
            var var334: Float = cast(var316, Float) * (dark >>> 16 & 255) / 255.0;
            var var339: Float = cast(var316, Float) * (dark >>> 8 & 255) / 255.0;
            var var344: Float = cast(var316, Float) * (dark & 255) / 255.0;
            var var70: Array<Float> = [cast(var71, Float) + var334, var339, var344, 0.0, var334, cast(var71, Float) + var339, var344, 0.0, var334, var339, cast(var71, Float) + var344, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.hinge.set_colorMatrix(h3d.Matrix.L(var70));
            var var413: Null<Float> = 0.7;
            var var77: Null<Float> = null;
            if (var413 == null) {
                var413 = 1.0;
            }
            if (null == null) {
                var77 = 1.0 - cast(var413, Float);
            }
            var var431: Float = cast(var413, Float) * (dark >>> 16 & 255) / 255.0;
            var var436: Float = cast(var413, Float) * (dark >>> 8 & 255) / 255.0;
            var var440: Float = cast(var413, Float) * (dark & 255) / 255.0;
            var var76: Array<Float> = [cast(var77, Float) + var431, var436, var440, 0.0, var431, cast(var77, Float) + var436, var440, 0.0, var431, var436, cast(var77, Float) + var440, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.side.set_colorMatrix(h3d.Matrix.L(var76));
        }
    }

    public function getLevelAtlas(tileId: String): SpriteLib {
        var assetsCommon: SpriteLib = Assets.common;
        if (tileId != null && 0 >= 0 && assetsCommon.groups.exists(tileId) && (assetsCommon.groups.get(tileId) : LibGroup).frames.length > 0) {
            return Assets.common;
        }
        return this._level.slib;
    }

    public function initDoorSkin(faceId: String, sideId: String, hingeId: String, gradientId: String, sideWid: Null<Int>, lib: SpriteLib): Void {
        var var94: SpriteLib;
        var var102: SpriteLib;
        var var38: Float;
        var var44: Float;
        var var50: Float;
        var var55: Float;
        var var199: Float;
        var var63: Float;
        var var238: Int;
        var var239: Int;
        var var240: Int;
        var var255: Float;
        var var256: Float;
        var var257: Float;
        var var318: SpriteLib;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var88: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        if (lib == null) {
            lib = Assets.common;
        }
        if (lib == Assets.common) {
            var94 = this.getLevelAtlas(hingeId);
        } else {
            var94 = lib;
        }
        this.hinge = new HSprite(var94, hingeId, 0, null);
        var hingePivot: SpritePivot = this.hinge.pivot;
        hingePivot.centerFactorX = 0.5;
        hingePivot.centerFactorY = 1.0;
        hingePivot.usingFactor = true;
        hingePivot.isUndefined = false;
        this._level.scroller.addChildAt(this.hinge, Const.DP_ROOM_BACK);
        if (lib == Assets.common) {
            var102 = this.getLevelAtlas(faceId);
        } else {
            var102 = lib;
        }
        this.face = new HSprite(var102, faceId, 0, null);
        var facePivot: SpritePivot = this.face.pivot;
        facePivot.centerFactorX = 0.0;
        facePivot.centerFactorY = 1.0;
        facePivot.usingFactor = true;
        facePivot.isUndefined = false;
        this._level.scroller.addChildAt(this.face, Const.DP_ROOM_BACK);
        if (gradientId == null) {
            var var115: Null<Int> = 0;
            var var117: Null<Float> = cast 0;
            var var119: Null<Float> = cast 1;
            if (var119 == null) {
                var119 = 0.0;
            }
            if (var117 == null) {
                var117 = 0.0;
            }
            if (var115 == null) {
                var115 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "whiteGradient", var115, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var117, Float);
            pivot2.centerFactorY = cast(var119, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.gradient = hSprite;
        } else {
            var levelAtlas: SpriteLib = this.getLevelAtlas(gradientId);
            var var137: Null<Int> = 0;
            var var139: Null<Float> = cast 0;
            var var141: Null<Float> = cast 1;
            if (var141 == null) {
                var141 = 0.0;
            }
            if (var139 == null) {
                var139 = 0.0;
            }
            if (var137 == null) {
                var137 = 0;
            }
            var hSprite2: HSprite = new HSprite(levelAtlas, gradientId, var137, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var139, Float);
            pivot3.centerFactorY = cast(var141, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.gradient = hSprite2;
        }
        var gradient2: HSprite = this.gradient;
        var scrollerAmbientLight: h3d.Vector = this._level.lDisp.level.scroller.ambientLight;
        var w2: Float = scrollerAmbientLight.w;
        if (w2 < 0.0) {
            var38 = 0.0;
        } else {
            if (w2 > 1.0) {
                var38 = 1.0;
            } else {
                var38 = w2;
            }
        }
        var var165: Int = Std.int(var38 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerAmbientLight.x;
        if (x2 < 0.0) {
            var44 = 0.0;
        } else {
            if (x2 > 1.0) {
                var44 = 1.0;
            } else {
                var44 = x2;
            }
        }
        var var41: Int = var165 | Std.int(var44 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerAmbientLight.y;
        if (y2 < 0.0) {
            var50 = 0.0;
        } else {
            if (y2 > 1.0) {
                var50 = 1.0;
            } else {
                var50 = y2;
            }
        }
        var var177: Int = var41 | Std.int(var50 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerAmbientLight.z;
        if (z2 < 0.0) {
            var55 = 0.0;
        } else {
            if (z2 > 1.0) {
                var55 = 1.0;
            } else {
                var55 = z2;
            }
        }
        var var185: Int = var177 | Std.int(var55 * 255.0 + 0.499) & 16777215;
        var var194: Float = (var185 >> 16 & 255) / 255.0;
        var var196: Float = (var185 >> 8 & 255) / 255.0;
        var var198: Float = (var185 & 255) / 255.0;
        if (var196 >= var194 && var198 >= var194) {
            var199 = var194;
        } else {
            if (var198 >= var196) {
                var199 = var196;
            } else {
                var199 = var198;
            }
        }
        if (var194 >= var196 && var194 >= var198) {
            var63 = var194;
        } else {
            if (var196 >= var198) {
                var63 = var196;
            } else {
                var63 = var198;
            }
        }
        var var64: Float = var63 - var199;
        var var65: Float = 0.0;
        var var66: Float = 0.0;
        if (var64 != 0.0) {
            var66 = var64 / var63;
            var var205: Float = ((var63 - var194) / 6.0 + var64 / 2.0) / var64;
            var var211: Float = ((var63 - var196) / 6.0 + var64 / 2.0) / var64;
            var var217: Float = ((var63 - var198) / 6.0 + var64 / 2.0) / var64;
            if (var194 == var63) {
                var65 = var217 - var211;
            } else {
                if (var196 == var63) {
                    var65 = 0.3333333333333333 + var205 - var217;
                } else {
                    if (var198 == var63) {
                        var65 = 0.6666666666666666 + var211 - var205;
                    }
                }
            }
            if (var65 < 0.0) {
                var65 += 1.0;
            }
            if (var65 > 1.0) {
                var65 -= 1.0;
            }
        }
        if (var66 == 0.0) {
            var var75: Int = Math.round(0.1 * 255.0);
            var238 = var75;
            var239 = var75;
            var240 = var75;
        } else {
            var var242: Float = var65 * 6.0;
            var var243: Int = Math.floor(var65 * 6.0);
            var var245: Float = 0.1 * (1.0 - var66);
            var var247: Float = 0.1 * (1.0 - var66 * (var242 - var243));
            var var253: Float = 0.1 * (1.0 - var66 * (1.0 - (var242 - var243)));
            if (var243 != 0 && var243 != 6) {
                switch (var243) {
                    case 1:
                        var255 = var247;
                        var256 = 0.1;
                        var257 = var245;
                    case 2:
                        var255 = var245;
                        var256 = 0.1;
                        var257 = var253;
                    case 3:
                        var255 = var245;
                        var256 = var247;
                        var257 = 0.1;
                    case 4:
                        var255 = var253;
                        var256 = var245;
                        var257 = 0.1;
                    default:
                        var255 = 0.1;
                        var256 = var245;
                        var257 = var247;
                }
            } else {
                var255 = 0.1;
                var256 = var253;
                var257 = var245;
            }
            var240 = Math.round(var255 * 255.0);
            var239 = Math.round(var256 * 255.0);
            var238 = Math.round(var257 * 255.0);
        }
        var color2: h3d.Vector = gradient2.color;
        var var271: Null<Float> = 1.0;
        if (var271 == null) {
            var271 = 1.0;
        }
        var var285: Int = Std.int(cast(var271, Float) * 255.0) << 24 | var240 << 16 | var239 << 8 | var238;
        color2.x = (var285 >> 16 & 255) / 255.0;
        color2.y = (var285 >> 8 & 255) / 255.0;
        color2.z = (var285 & 255) / 255.0;
        color2.w = (var285 >>> 24) / 255.0;
        this._level.scroller.addChildAt(this.gradient, Const.DP_ROOM_BACK);
        this.closedSideId = sideId;
        if (lib == Assets.common) {
            var318 = this.getLevelAtlas(sideId);
        } else {
            var318 = lib;
        }
        this.side = new HSprite(var318, sideId, 0, null);
        var sidePivot: SpritePivot = this.side.pivot;
        sidePivot.centerFactorX = 0.5;
        sidePivot.centerFactorY = 1.0;
        sidePivot.usingFactor = true;
        sidePivot.isUndefined = false;
        this._level.scroller.addChildAt(this.side, Const.DP_ROOM_BACK);
        if (sideWid == null) {
            var side2: HSprite = this.side;
            if (!side2.destroyed && side2.lib != null && side2.groupName != null && side2.frameData != null) {
                frameData2 = side2.frameData;
                side2.rawTile.setPosition(frameData2.x, frameData2.y);
                side2.rawTile.setSize(frameData2.wid, frameData2.hei);
                realX2 = frameData2.realX;
                realY2 = frameData2.realY;
                realWid2 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var88 = new h2d.col.IPoint();
                if (!side2.pivot.isUndefined && !side2.pivot.usingFactor) {
                    var88.x = -Std.int(side2.pivot.coordX + realX2);
                    var88.y = -Std.int(side2.pivot.coordY + realY2);
                } else {
                    if (!side2.pivot.isUndefined && side2.pivot.usingFactor) {
                        var88.x = -Std.int(realWid2 * side2.pivot.centerFactorX + realX2);
                        var88.y = -Std.int(realHei2 * side2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = side2.rawTile.width;
                rawTileHeight = side2.rawTile.height;
                var88 = new h2d.col.IPoint();
                if (!side2.pivot.isUndefined && !side2.pivot.usingFactor) {
                    var88.x = -Std.int(side2.pivot.coordX);
                    var88.y = -Std.int(side2.pivot.coordY);
                } else {
                    if (!side2.pivot.isUndefined && side2.pivot.usingFactor) {
                        var88.x = -Std.int(rawTileWidth * side2.pivot.centerFactorX);
                        var88.y = -Std.int(rawTileHeight * side2.pivot.centerFactorY);
                    }
                }
            }
            side2.rawTile.dx = var88.x;
            side2.rawTile.dy = var88.y;
            var41 = side2.rawTile.width;
        } else {
            var41 = cast(sideWid, Int);
        }
        this.sideWid = var41;
        var var412: Null<Int> = 0;
        var var414: Null<Float> = cast 0;
        var var416: Null<Float> = cast 1;
        if (var416 == null) {
            var416 = 0.0;
        }
        if (var414 == null) {
            var414 = 0.0;
        }
        if (var412 == null) {
            var412 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "doorOcclusion", var412, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var414, Float);
        pivot4.centerFactorY = cast(var416, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.occlusion = hSprite3;
        this._level.scroller.addChildAt(this.occlusion, Const.DP_ROOM_BACK);
        this.updateDoorSkin();
    }

    public override function dispose(): Void {
        super.dispose();
        var face2: HSprite = this.face;
        if (face2 != null && face2.parent != null) {
            face2.parent.removeChild(face2);
        }
        var side2: HSprite = this.side;
        if (side2 != null && side2.parent != null) {
            side2.parent.removeChild(side2);
        }
        var gradient2: HSprite = this.gradient;
        if (gradient2 != null && gradient2.parent != null) {
            gradient2.parent.removeChild(gradient2);
        }
        var occlusion2: HSprite = this.occlusion;
        if (occlusion2 != null && occlusion2.parent != null) {
            occlusion2.parent.removeChild(occlusion2);
        }
        var hinge2: HSprite = this.hinge;
        if (hinge2 != null && hinge2.parent != null) {
            hinge2.parent.removeChild(hinge2);
        }
    }

    public function open(openDir: Int, durationMs: Null<Int> = 400, finalRatio: Null<Float> = 0.75): Void {
        var var16: (Void -> Float);
        var var18: ((Float) -> Void);
        var var20: Null<Float>;
        var _tween: Tween;
        var var60: (Void -> Float);
        var var62: ((Float) -> Void);
        var var70: Null<Float>;
        var cdInst: tool.Cooldown.CdInst;
        if (this._breakable && this.broken || !this._closed) {
            return;
        }
        this.set_closed(false);
        var var40: Int = (openDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var40) {
            this.onDirChange(var40);
        }
        this.dir = var40;
        this.openFactor = cast(finalRatio, Float);
        if (cast(finalRatio, Float) < 1.0) {
            var tw2: Tweenie = this.tw;
            var var15: (Void -> Dynamic) = () -> this.fxOpenFactor;
            if (var15 == null) {
                var16 = null;
            } else {
                var16 = () -> cast(var15(), Float);
            }
            var var17: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
            var18 = var17;
            var var11: Null<Float> = cast 0;
            var var49: Float = this.openFactor + 0.09;
            var var19: TType = TType.TLinear;
            if (durationMs != null) {
                var20 = (cast(durationMs, Int) : Float);
            } else {
                var20 = null;
            }
            _tween = tw2.create_(var16, var18, var11, var49, var19, var20);
            _tween.chainMs(this.openFactor, TType.TEaseOut, cast(durationMs, Int) * 1.5);
        } else {
            var tw3: Tweenie = this.tw;
            var var59: (Void -> Dynamic) = () -> this.fxOpenFactor;
            if (var59 == null) {
                var60 = null;
            } else {
                var60 = () -> cast(var59(), Float);
            }
            var var61: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
            var62 = var61;
            var var65: Null<Float> = cast 0;
            var openFactor2: Float = this.openFactor;
            var var67: TType = TType.TEaseOut;
            if (durationMs != null) {
                var70 = (cast(durationMs, Int) : Float);
            } else {
                var70 = null;
            }
            _tween = tw3.create_(var60, var62, var65, openFactor2, var67, var70);
        }
        var cd2: tool.Cooldown = this.cd;
        var var79: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(50331648);
        if (get2 == null || var79 >= get2.frames || !false) {
            if (var79 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var79;
                } else {
                    cdInst = new tool.Cooldown.CdInst(50331648, var79);
                    cd2.fastCheck.set(50331648, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.lAudio.playEventAt(this.openSfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function close(delayMs: Int = 400): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        this.openFactor = 0.0;
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, this.openFactor, TType.TLinear, (delayMs : Float));
        this.set_closed(true);
        var var21: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 30318);
        this.bumpOutOfTheDoor(var21);
        var var28: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
        this.bumpOutOfTheDoor(var28);
        var var33: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
        this.bumpOutOfTheDoor(var33);
        var var38: Array<Entity> = pr.Level.inlineL41(this._level.entitiesByClass, 27931);
        this.bumpOutOfTheDoor(var38);
    }

    public function bumpOutOfTheDoor(all: Array<Dynamic>): Void {
        var chei: Int = Std.int(this.hei / 24.0);
        for (e in (cast all : Array<Entity>)) {
            if (e.cx == this.cx && e.cy >= this.cy - chei && this.cy >= e.cy) {
                e.cx += e.dir;
                e.xr = (e.dir == 1 ? 0.1 : 0.9);
            }
        }
    }

    public function openWithAKick(by: en.Hero): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var39: (Void -> Float);
        var var41: ((Float) -> Void);
        var var58: Int = (((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var58) {
            this.onDirChange(var58);
        }
        this.dir = var58;
        var cd2: tool.Cooldown = this.cd;
        var var68: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(50331648);
        if (get2 == null || var68 >= get2.frames || !false) {
            if (var68 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var68;
                } else {
                    cdInst = new tool.Cooldown.CdInst(50331648, var68);
                    cd2.fastCheck.set(50331648, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        by.lockControlsS(0.3);
        var play2: AnimManager = by.spr.get_anim().play("rollStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.play("rollEnd", 1, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.75;
        }
        by.bump(this.dir * 0.4, 0.0, null);
        var var26: Null<Float> = 0.04;
        var var27: Null<Float> = 0.5;
        if (var27 == null) {
            var27 = 0.1;
        }
        if (var26 == null) {
            var26 = 0.35;
        }
        this._level.fx.customMask(16777215, cast(var26, Float), 0.04, cast(var27, Float), cast(var27, Float) * 1.5, null);
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 14332798, null);
        this.set_closed(false);
        this._level.viewport.bumpDir(this.dir, null);
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var38: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var38 == null) {
            var39 = null;
        } else {
            var39 = () -> cast(var38(), Float);
        }
        var var40: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var41 = var40;
        var _tween: Tween = tw2.create_(var39, var41, cast 0, 1.0, TType.TLinear, cast 200);
        _tween.delayMs(50.0);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(0.7, TType.TEaseOut, cast 1500);
        this._level.lAudio.playEventAt(this.openSfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function openFast(dir: Int, finalFactor: Null<Float> = 0.7): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var32: (Void -> Float);
        var var34: ((Float) -> Void);
        var var5: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var5) {
            this.onDirChange(var5);
        }
        this.dir = var5;
        var cd2: tool.Cooldown = this.cd;
        var var50: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(50331648);
        if (get2 == null || var50 >= get2.frames || !false) {
            if (var50 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var50;
                } else {
                    cdInst = new tool.Cooldown.CdInst(50331648, var50);
                    cd2.fastCheck.set(50331648, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var var18: Null<Float> = 0.04;
        var var19: Null<Float> = 0.5;
        if (var19 == null) {
            var19 = 0.1;
        }
        if (var18 == null) {
            var18 = 0.35;
        }
        this._level.fx.customMask(16777215, cast(var18, Float), 0.04, cast(var19, Float), cast(var19, Float) * 1.5, null);
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, dir, 14332798, null);
        this.set_closed(false);
        this._level.viewport.bumpDir(dir, null);
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var31: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var31 == null) {
            var32 = null;
        } else {
            var32 = () -> cast(var31(), Float);
        }
        var var33: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var34 = var33;
        var _tween: Tween = tw2.create_(var32, var34, cast 0, 1.0, TType.TLinear, cast 200);
        _tween.delayMs(50.0);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(cast(finalFactor, Float), TType.TEaseOut, cast 1500);
        this._level.lAudio.playEventAt(this.openSfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function closeFast(cb: (Void -> Void)): Void {
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var var4: Null<Float> = 0.04;
        var var5: Null<Float> = 0.5;
        if (var5 == null) {
            var5 = 0.1;
        }
        if (var4 == null) {
            var4 = 0.35;
        }
        this._level.fx.customMask(16777215, cast(var4, Float), 0.04, cast(var5, Float), cast(var5, Float) * 1.5, null);
        this.set_closed(true);
        this._level.viewport.bumpAng((this.dir == 1 ? 0.0 : 3.14), null);
        this.openFactor = 0.0;
        var tw2: Tweenie = this.tw;
        var var20: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> cast(var20(), Float);
        }
        var var22: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var23 = var22;
        var _tween: Tween = tw2.create_(var21, var23, null, 0.0, TType.TEaseIn, cast 230);
        _tween.end(() -> {
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/inter/door_close.wav", hxd.res.Sound) : hxd.res.Sound), this, 0.75, null, null);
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
        var var31: Entity;
        var var3: Int;
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var var96: Entity;
        var var98: Entity;
        var var101: Entity;
        var var29: en.Bullet;
        var trueSource: Entity;
        super.onDamage(a);
        if (a.carrier != null) {
            if (a.carrier != null) {
                var31 = a.carrier;
            } else {
                var31 = a.source;
            }
            var3 = var31.dir;
        } else {
            var3 = a.dirSourceToTarget();
        }
        this.lastHitDir = var3;
        var var32: Int = (var3 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var32) {
            this.onDirChange(var32);
        }
        this.dir = var32;
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var aSource: Entity = a.source;
            aSource.bdx *= 0.5;
            a.source.bump(-a.dirSourceToTarget() * 0.04, 0.0, null);
        }
        this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.lastHitDir, 8933662, null);
        this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 25, this.lastHitDir);
        var tw2: Tweenie = this.tw;
        var var20: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> cast(var20(), Float);
        }
        var var22: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var23 = var22;
        var _tween: Tween = tw2.create_(var21, var23, 0.08 + Math.random() * 0.039999999999999994, 0.0, TType.TLinear, 150.0);
        if (a.carrier != null) {
            var96 = a.carrier;
        } else {
            var96 = a.source;
        }
        if (var96 != null) {
            if (a.carrier != null) {
                var98 = a.carrier;
            } else {
                var98 = a.source;
            }
            var is2: Bool = Std.is(var98, en.Bullet);
            if (is2) {
                if (a.carrier != null) {
                    var101 = a.carrier;
                } else {
                    var101 = a.source;
                }
                var29 = (cast var101 : en.Bullet);
                trueSource = var29.parent;
            } else {
                trueSource = a.source;
            }
        } else {
            trueSource = a.source;
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        super.applyAttackResult(a);
        var dirSourceToTarget2: Int = a.dirSourceToTarget();
        this.lastHitDir = dirSourceToTarget2;
        var var37: Int = (dirSourceToTarget2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var37) {
            this.onDirChange(var37);
        }
        this.dir = var37;
        if (this.life > 0) {
            var tw2: Tweenie = this.tw;
            var var8: (Void -> Dynamic) = () -> this.fxOpenFactor;
            if (var8 == null) {
                var9 = null;
            } else {
                var9 = () -> cast(var8(), Float);
            }
            var var10: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
            var11 = var10;
            var _tween: Tween = tw2.create_(var9, var11, 0.08 + Math.random() * 0.039999999999999994, 0.0, TType.TLinear, 150.0);
        }
        if (!this._breakable && (!this.locked || (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) && this.tryToUnlock((cast a.source : en.Hero)))) {
            this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.lastHitDir, 8933662, null);
            this.locked = false;
            this.open(this.lastHitDir, 150, null);
        }
        if (this._closed && !this._breakable) {
            var cd2: tool.Cooldown = this.cd;
            var var92: Float = Math.ffloor((0.06 + Math.random() * 0.06) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
            if (get2 == null || var92 >= get2.frames || !false) {
                if (var92 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var92;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(413138944, var92);
                        cd2.fastCheck.set(413138944, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.lastHitDir, 9220541, null);
            if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                a.source.bump(this.lastHitDir * 0.03, 0.0, null);
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var13: Bool;
        var var30: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var46: Bool;
        super.tryToPreventDeath(a, prevLife);
        if (this.maxLife > 3 && prevLife >= this.maxLife * 0.25) {
            var cd2: tool.Cooldown = this.cd;
            var var24: Float = (cast 20) * this.cd.baseFps;
            if (cd2.fastCheck.exists(765460480)) {
                var13 = true;
            } else {
                var30 = Math.ffloor(var24 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(765460480);
                if (get2 == null || var30 >= get2.frames || !false) {
                    if (var30 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var30;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(765460480, var30);
                            cd2.fastCheck.set(765460480, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var46 = !var13;
        } else {
            var46 = false;
        }
        if (var46) {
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
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var var86: Int;
        var var100: Float;
        var var108: Float;
        var var121: Float;
        var var41: Bool;
        var var129: Float;
        var var42: Bool;
        var eCd: tool.Cooldown;
        var var150: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.broken = true;
        this.set_closed(false);
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, cast 0, 1.0, TType.TBurnIn, cast 150);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(0.7, TType.TEaseOut, cast 1500);
        this.applyPermanentlyOpen();
        if (Main.ME.options.assistMode.modeAuto && pr.Game.ME.hero != null) {
            var var79: Int = (pr.Game.ME.hero.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var79) {
                this.onDirChange(var79);
            }
            this.dir = var79;
            this.lastHitDir = var79;
        }
        this.doorExplosionFx();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e == null) {
                var86 = this.dir;
            } else {
                var86 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var86 == this.lastHitDir) {
                if (e == null) {
                    var100 = 99999.0;
                } else {
                    var108 = this.cx + this.xr - (e.cx + e.xr);
                    var121 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var100 = var108 * var108 + var121 * var121;
                }
                var41 = var100 <= 49.0;
            } else {
                var41 = false;
            }
            if (var41) {
                var129 = this.cy - e.cy;
                var42 = (var129 < 0.0 ? -var129 : var129) <= 2.0;
            } else {
                var42 = false;
            }
            if (var42 && e.canBeHitBy(this) && e._team == this._level.teamMob) {
                e.bump(this.lastHitDir * 0.4, 0.0, null);
                e.setAffectS(8, 3.0, 0.0, null);
                eCd = e.cd;
                var150 = Math.ffloor(3.0 * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(574619648);
                if (get2 != null && var150 < get2.frames && false) {
                    continue;
                }
                if (var150 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var150;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(574619648, var150);
                        eCd.fastCheck.set(574619648, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this._level.game.hasGameplayMod(GameplayMod.ExplodingDoors)) {
            var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
            g.init();
            var gCd: tool.Cooldown = g.cd;
            var var200: Float = Math.ffloor((cast 1) * g.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
            if (get3 == null || var200 >= get3.frames || !false) {
                if (var200 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        gCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        gCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var200;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(369098752, var200);
                        gCd.fastCheck.set(369098752, cdInst2);
                        gCd.cdList.push(cdInst2);
                    }
                }
            }
            g.dx = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            g.dy = -(0.3 + Math.random() * 0.2);
            var fx: Fx = this._level.fx;
            var r: Float = cast 6;
            var all: Array<Dynamic> = this._level.entities;
            g.onAboutToExplode = () -> fx.warnCircle((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 0.3, null);
            g.onTrigger = () -> {
        var e: Entity;
        var var108: Float;
        var var110: Float;
        var var112: en.gr.EnemyGrenade;
        var cx2: Int;
        var cx3: Float;
        var var115: en.gr.EnemyGrenade;
        var xr2: Float;
        var var116: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var120: Float;
        var var121: en.gr.EnemyGrenade;
        var cy2: Int;
        var cy3: Float;
        var var124: en.gr.EnemyGrenade;
        var yr2: Float;
        var var126: Float;
        var var127: en.gr.EnemyGrenade;
        var hei2: Float;
        var var129: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var133: Float;
        var eHei: Float;
        var var135: Float;
        var var24: Bool;
        var var33: Bool;
        var var31: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var var163: en.gr.EnemyGrenade;
        var eCx4: Int;
        var var166: Int;
        var eCy4: Int;
        var sightCheckCase2: Bool;
        var var169: en.gr.EnemyGrenade;
        var eCx5: Int;
        var var172: Int;
        var eCy5: Int;
        var var177: Bool;
        var var178: Bool;
        var var179: en.gr.EnemyGrenade;
        var cx4: Int;
        var cx5: Float;
        var var182: en.gr.EnemyGrenade;
        var xr3: Float;
        var var189: Int;
        var gCd: en.gr.EnemyGrenade;
        var cy4: Int;
        var cy5: Float;
        var var193: en.gr.EnemyGrenade;
        var yr3: Float;
        var var197: Float;
        var var198: en.gr.EnemyGrenade;
        var hei3: Float;
        var var205: Int;
        var eCx6: Int;
        var eCx7: Float;
        var eXr2: Float;
        var cdInst2: Int;
        var eCy6: Int;
        var eCy7: Float;
        var eYr2: Float;
        var var220: Float;
        var eHei2: Float;
        var var227: Int;
        var var228: Int;
        var var42: Int;
        var var43: Int;
        var var44: Int;
        var var230: LevelMap;
        var wid3: Int;
        var var249: Bool;
        var wid5: Int;
        var var36: LevelMap;
        var cdInst: Bool;
        var var316: LevelMap;
        var var318: Int;
        var wid6: Int;
        var var321: Int;
        var var52: Bool;
        var fastSpots2: Array<Dynamic>;
        var var53: SpotFlags;
        var var329: Int;
        var var335: LevelMap;
        var wid7: Int;
        var var357: Bool;
        var wid8: Int;
        var var48: LevelMap;
        var var54: Bool;
        var var426: LevelMap;
        var var428: Int;
        var wid9: Int;
        var var431: Int;
        var var55: Bool;
        var fastSpots3: Array<Dynamic>;
        var var436: SpotFlags;
        var var440: Int;
        var var445: Bool;
        var var448: Int;
        var var449: Int;
        var var451: Int;
        var var453: Int;
        var var454: Bool;
        var var455: Int;
        var var456: Int;
        var var457: Int;
        var var458: Int;
        var var460: Int;
        var var464: Int;
        var var59: Int;
        var var60: Int;
        var var465: Bool;
        var var62: Int;
        var var468: LevelMap;
        var wid4: Int;
        var var487: Bool;
        var wid10: Int;
        var var501: LevelMap;
        var var68: Bool;
        var var555: LevelMap;
        var var557: Int;
        var wid11: Int;
        var var560: Int;
        var var70: Bool;
        var fastSpots4: Array<Dynamic>;
        var var565: SpotFlags;
        var var569: Int;
        var var575: Int;
        var var581: Int;
        var var584: LevelMap;
        var wid12: Int;
        var var606: Bool;
        var wid13: Int;
        var var620: LevelMap;
        var var675: Bool;
        var var677: LevelMap;
        var var679: Int;
        var wid14: Int;
        var var682: Int;
        var var685: Bool;
        var fastSpots5: Array<Dynamic>;
        var var688: SpotFlags;
        var var692: Int;
        var var698: Int;
        var var702: Int;
        var var703: Int;
        var var704: Int;
        var var705: Int;
        var var71: ((Int, Int) -> Bool);
        var var711: Int;
        var var712: Int;
        var var714: Int;
        var var716: Int;
        var var717: Bool;
        var var718: Int;
        var var719: Int;
        var var720: Int;
        var var721: Int;
        var var725: Int;
        var var729: Int;
        var var730: Int;
        var var731: Int;
        var var732: Bool;
        var var735: Int;
        var var739: Int;
        var var745: Int;
        var var749: Int;
        var var74: Array<Float>;
        var var773: Float;
        var var776: Float;
        var var785: Float;
        var seed2: Float;
        var var790: Float;
        var var803: Float;
        var var817: Float;
        var var820: Float;
        var var836: Float;
        var seed3: Float;
        var var844: Float;
        var a: tool.atk.AttackData;
        var var874: Array<Float>;
        var var886: Float;
        var var889: Float;
        var var898: Float;
        var seed4: Float;
        var var903: Float;
        var var916: Float;
        var var932: Float;
        var var935: Float;
        var var951: Float;
        var seed5: Float;
        var var959: Float;
        var var977: en.inter.Door;
        var var978: pr.Level;
        var gameHero: en.Hero;
        var brutalityTier2: Int;
        var survivalTier2: Int;
        var tacticTier2: Int;
        var var982: Int;
        var var983: en.inter.Door;
        var var984: Dynamic;
        var var985: Int;
        fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, 8401798);
        var var101: Int = 0;
        while (true) {
            if (var101 >= all.length) {
                break;
            }
            e = all[var101];
            var101++;
            if (e.life > 0 && !e.destroyed) {
                var var19: en.inter.Door = this;
                if (e.canBeHitBy(var19)) {
                    if (e == null) {
                        var108 = 99999.0;
                    } else {
                        if (e == null) {
                            var110 = 99999.0;
                        } else {
                            var112 = g;
                            cx2 = var112.cx;
                            cx3 = var112.cx;
                            var115 = g;
                            xr2 = var115.xr;
                            var116 = cx3 + var115.xr;
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var120 = var116 - (eCx2 + e.xr);
                            var121 = g;
                            cy2 = var121.cy;
                            cy3 = var121.cy;
                            var124 = g;
                            yr2 = var124.yr;
                            var126 = cy3 + var124.yr;
                            var127 = g;
                            hei2 = var127.hei;
                            var129 = var126 - 0.020833333333333332 * var127.hei;
                            eCy = e.cy;
                            eCy2 = e.cy;
                            eYr = e.yr;
                            var133 = eCy2 + e.yr;
                            eHei = e.hei;
                            var135 = var133 - 0.020833333333333332 * e.hei;
                            var110 = var120 * var120 + (var129 - var135) * (var129 - var135);
                        }
                        var108 = Math.sqrt(var110);
                    }
                    var24 = var108 <= r;
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
            if (var24 && (Std.is(e, en.Hero) || Std.is(e, en.Mob))) {
                var var17: Entity = g;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var33 = false;
                } else {
                    if (g._level == null) {
                        var31 = null;
                    } else {
                        var31 = g._level.map;
                    }
                    eCx3 = e.cx;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < var31.wid && eCy3 >= 0 && eCy3 < var31.hei) {
                        wid2 = var31.wid;
                        var33 = var31.collisions[eCx3 + eCy3 * var31.wid] & 1 != 0;
                    } else {
                        var33 = true;
                    }
                }
                if (var33) {
                    var163 = g;
                    eCx4 = e.cx;
                    var166 = e.cx - 1;
                    eCy4 = e.cy;
                    sightCheckCase2 = var163.sightCheckCase(var166, e.cy, false, null);
                    if (!sightCheckCase2) {
                        var169 = g;
                        eCx5 = e.cx;
                        var172 = e.cx + 1;
                        eCy5 = e.cy;
                        var177 = var169.sightCheckCase(var172, e.cy, false, null);
                    } else {
                        var177 = true;
                    }
                    var178 = var177;
                } else {
                    var179 = g;
                    cx4 = var179.cx;
                    cx5 = var179.cx;
                    var182 = g;
                    xr3 = var182.xr;
                    var189 = Std.int((cx5 + var182.xr) * 24.0 / 24.0);
                    gCd = g;
                    cy4 = gCd.cy;
                    cy5 = gCd.cy;
                    var193 = g;
                    yr3 = var193.yr;
                    var197 = (cy5 + var193.yr) * 24.0;
                    var198 = g;
                    hei3 = var198.hei;
                    var205 = Std.int((var197 - var198.hei * 0.5) / 24.0);
                    eCx6 = e.cx;
                    eCx7 = e.cx;
                    eXr2 = e.xr;
                    cdInst2 = Std.int((eCx7 + e.xr) * 24.0 / 24.0);
                    eCy6 = e.cy;
                    eCy7 = e.cy;
                    eYr2 = e.yr;
                    var220 = (eCy7 + e.yr) * 24.0;
                    eHei2 = e.hei;
                    var227 = Std.int((var220 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var228 = var189;
                        var42 = var205;
                        var43 = cdInst2;
                        var44 = var227;
                        if (var17._level == null) {
                            var230 = null;
                        } else {
                            var230 = var17._level.map;
                        }
                        if (var189 >= 0 && var189 < var230.wid && var205 >= 0 && var205 < var230.hei) {
                            if (var189 >= 0 && var189 < var230.wid && var205 >= 0 && var205 < var230.hei) {
                                wid3 = var230.wid;
                                var249 = var230.collisions[var189 + var205 * var230.wid] & 1 != 0;
                            } else {
                                var249 = true;
                            }
                            if (var249) {
                                wid5 = var230.wid;
                                if (var230.collisions[var189 + var205 * var230.wid] & 4 == 0) {
                                    if (false) {
                                        if (var17._level == null) {
                                            var36 = null;
                                        } else {
                                            var36 = var17._level.map;
                                        }
                                        if (var189 >= 0 && var189 < var36.wid && var205 >= 0 && var205 < var36.hei) {
                                            if (var36.collisions[var189 + var205 * var36.wid] & 8 != 0) {
                                                if (var189 < 0 || var189 >= var36.wid || var205 + 1 < 0 || var205 + 1 >= var36.hei || var36.collisions[var189 + (var205 + 1) * var36.wid] & 1 != 0) {
                                                    cdInst = var189 >= 0 && var189 < var36.wid && var205 - 1 >= 0 && var205 - 1 < var36.hei && var36.collisions[var189 + (var205 - 1) * var36.wid] & 512 != 0;
                                                } else {
                                                    cdInst = true;
                                                }
                                            } else {
                                                cdInst = false;
                                            }
                                        } else {
                                            cdInst = false;
                                        }
                                    } else {
                                        cdInst = false;
                                    }
                                } else {
                                    cdInst = true;
                                }
                            } else {
                                cdInst = true;
                            }
                        } else {
                            if (false) {
                                if (var17._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var17._level.map;
                                }
                                if (var189 >= 0 && var189 < var36.wid && var205 >= 0 && var205 < var36.hei) {
                                    if (var36.collisions[var189 + var205 * var36.wid] & 8 != 0) {
                                        if (var189 < 0 || var189 >= var36.wid || var205 + 1 < 0 || var205 + 1 >= var36.hei || var36.collisions[var189 + (var205 + 1) * var36.wid] & 1 != 0) {
                                            cdInst = var189 >= 0 && var189 < var36.wid && var205 - 1 >= 0 && var205 - 1 < var36.hei && var36.collisions[var189 + (var205 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            cdInst = true;
                                        }
                                    } else {
                                        cdInst = false;
                                    }
                                } else {
                                    cdInst = false;
                                }
                            } else {
                                cdInst = false;
                            }
                        }
                        if (!cdInst) {
                            if (var17._level == null) {
                                var316 = null;
                            } else {
                                var316 = var17._level.map;
                            }
                            var318 = cast(null, Int);
                            wid6 = var316.wid;
                            var321 = var189 + var205 * var316.wid;
                            if (var321 >= var316.fastSpots.length) {
                                var52 = false;
                            } else {
                                fastSpots2 = var316.fastSpots;
                                var53 = var316.fastSpots[var321];
                                if (var53 != null) {
                                    if (var318 > 31) {
                                        var329 = var53.high;
                                    } else {
                                        var329 = var53.low;
                                    }
                                    var52 = var329 & 1 << var318 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            var52 = true;
                        }
                        if (var52) {
                            if (var17._level == null) {
                                var335 = null;
                            } else {
                                var335 = var17._level.map;
                            }
                            if (cdInst2 >= 0 && cdInst2 < var335.wid && var227 >= 0 && var227 < var335.hei) {
                                if (cdInst2 >= 0 && cdInst2 < var335.wid && var227 >= 0 && var227 < var335.hei) {
                                    wid7 = var335.wid;
                                    var357 = var335.collisions[cdInst2 + var227 * var335.wid] & 1 != 0;
                                } else {
                                    var357 = true;
                                }
                                if (var357) {
                                    wid8 = var335.wid;
                                    if (var335.collisions[cdInst2 + var227 * var335.wid] & 4 == 0) {
                                        if (false) {
                                            if (var17._level == null) {
                                                var48 = null;
                                            } else {
                                                var48 = var17._level.map;
                                            }
                                            if (cdInst2 >= 0 && cdInst2 < var48.wid && var227 >= 0 && var227 < var48.hei) {
                                                if (var48.collisions[cdInst2 + var227 * var48.wid] & 8 != 0) {
                                                    if (cdInst2 < 0 || cdInst2 >= var48.wid || var227 + 1 < 0 || var227 + 1 >= var48.hei || var48.collisions[cdInst2 + (var227 + 1) * var48.wid] & 1 != 0) {
                                                        var54 = cdInst2 >= 0 && cdInst2 < var48.wid && var227 - 1 >= 0 && var227 - 1 < var48.hei && var48.collisions[cdInst2 + (var227 - 1) * var48.wid] & 512 != 0;
                                                    } else {
                                                        var54 = true;
                                                    }
                                                } else {
                                                    var54 = false;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    var54 = true;
                                }
                            } else {
                                if (false) {
                                    if (var17._level == null) {
                                        var48 = null;
                                    } else {
                                        var48 = var17._level.map;
                                    }
                                    if (cdInst2 >= 0 && cdInst2 < var48.wid && var227 >= 0 && var227 < var48.hei) {
                                        if (var48.collisions[cdInst2 + var227 * var48.wid] & 8 != 0) {
                                            if (cdInst2 < 0 || cdInst2 >= var48.wid || var227 + 1 < 0 || var227 + 1 >= var48.hei || var48.collisions[cdInst2 + (var227 + 1) * var48.wid] & 1 != 0) {
                                                var54 = cdInst2 >= 0 && cdInst2 < var48.wid && var227 - 1 >= 0 && var227 - 1 < var48.hei && var48.collisions[cdInst2 + (var227 - 1) * var48.wid] & 512 != 0;
                                            } else {
                                                var54 = true;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            }
                            if (!var54) {
                                if (var17._level == null) {
                                    var426 = null;
                                } else {
                                    var426 = var17._level.map;
                                }
                                var428 = cast(null, Int);
                                wid9 = var426.wid;
                                var431 = cdInst2 + var227 * var426.wid;
                                if (var431 >= var426.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    fastSpots3 = var426.fastSpots;
                                    var436 = var426.fastSpots[var431];
                                    if (var436 != null) {
                                        if (var428 > 31) {
                                            var440 = var436.high;
                                        } else {
                                            var440 = var436.low;
                                        }
                                        var55 = var440 & 1 << var428 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                var55 = true;
                            }
                            var445 = !var55;
                        } else {
                            var445 = true;
                        }
                        if (var445) {
                            var178 = false;
                        } else {
                            var448 = var227 - var205;
                            var449 = cdInst2 - var189;
                            var451 = (var448 < 0 ? -var448 : var448);
                            var453 = (var449 < 0 ? -var449 : var449);
                            var454 = var451 > var453;
                            if (var451 > var453) {
                                var228 = var205;
                                var42 = var189;
                                var43 = var227;
                                var44 = cdInst2;
                            }
                            if (var43 < var228) {
                                var455 = var228;
                                var228 = var43;
                                var43 = var455;
                                var456 = var42;
                                var42 = var44;
                                var44 = var456;
                            }
                            var457 = var43 - var228;
                            var458 = var44 - var42;
                            var460 = Math.floor((var44 - var42 < 0 ? -var458 : var458));
                            var464 = Math.floor(var457 / 2.0);
                            var59 = var42;
                            var60 = (var42 < var44 ? 1 : -1);
                            var465 = true;
                            if (var454) {
                                var62 = var43 + 1;
                                for (var466 in var228...var62) {
                                    if (var17._level == null) {
                                        var468 = null;
                                    } else {
                                        var468 = var17._level.map;
                                    }
                                    if (var59 >= 0 && var59 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                        if (var59 >= 0 && var59 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                            wid4 = var468.wid;
                                            var487 = var468.collisions[var59 + var466 * var468.wid] & 1 != 0;
                                        } else {
                                            var487 = true;
                                        }
                                        if (var487) {
                                            wid10 = var468.wid;
                                            if (var468.collisions[var59 + var466 * var468.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var17._level == null) {
                                                        var501 = null;
                                                    } else {
                                                        var501 = var17._level.map;
                                                    }
                                                    if (var59 >= 0 && var59 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                                        if (var501.collisions[var59 + var466 * var501.wid] & 8 != 0) {
                                                            if (var59 < 0 || var59 >= var501.wid || var466 + 1 < 0 || var466 + 1 >= var501.hei || var501.collisions[var59 + (var466 + 1) * var501.wid] & 1 != 0) {
                                                                var68 = var59 >= 0 && var59 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var59 + (var466 - 1) * var501.wid] & 512 != 0;
                                                            } else {
                                                                var68 = true;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var17._level == null) {
                                                var501 = null;
                                            } else {
                                                var501 = var17._level.map;
                                            }
                                            if (var59 >= 0 && var59 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                                if (var501.collisions[var59 + var466 * var501.wid] & 8 != 0) {
                                                    if (var59 < 0 || var59 >= var501.wid || var466 + 1 < 0 || var466 + 1 >= var501.hei || var501.collisions[var59 + (var466 + 1) * var501.wid] & 1 != 0) {
                                                        var68 = var59 >= 0 && var59 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var59 + (var466 - 1) * var501.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    if (!var68) {
                                        if (var17._level == null) {
                                            var555 = null;
                                        } else {
                                            var555 = var17._level.map;
                                        }
                                        var557 = cast(null, Int);
                                        wid11 = var555.wid;
                                        var560 = var59 + var466 * var555.wid;
                                        if (var560 >= var555.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            fastSpots4 = var555.fastSpots;
                                            var565 = var555.fastSpots[var560];
                                            if (var565 != null) {
                                                if (var557 > 31) {
                                                    var569 = var565.high;
                                                } else {
                                                    var569 = var565.low;
                                                }
                                                var70 = var569 & 1 << var557 != 0;
                                            } else {
                                                var70 = false;
                                            }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var465 = false;
                                        break;
                                    }
                                    var575 = var464 - var460;
                                    var464 = var575;
                                    if (var575 < 0) {
                                        var59 += var60;
                                        var464 += var457;
                                    }
                                }
                            } else {
                                var581 = var43 + 1;
                                for (var582 in var228...var581) {
                                    if (var17._level == null) {
                                        var584 = null;
                                    } else {
                                        var584 = var17._level.map;
                                    }
                                    if (var582 >= 0 && var582 < var584.wid && var59 >= 0 && var59 < var584.hei) {
                                        if (var582 >= 0 && var582 < var584.wid && var59 >= 0 && var59 < var584.hei) {
                                            wid12 = var584.wid;
                                            var606 = var584.collisions[var582 + var59 * var584.wid] & 1 != 0;
                                        } else {
                                            var606 = true;
                                        }
                                        if (var606) {
                                            wid13 = var584.wid;
                                            if (var584.collisions[var582 + var59 * var584.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var17._level == null) {
                                                        var620 = null;
                                                    } else {
                                                        var620 = var17._level.map;
                                                    }
                                                    if (var582 >= 0 && var582 < var620.wid && var59 >= 0 && var59 < var620.hei) {
                                                        if (var620.collisions[var582 + var59 * var620.wid] & 8 != 0) {
                                                            if (var582 < 0 || var582 >= var620.wid || var59 + 1 < 0 || var59 + 1 >= var620.hei || var620.collisions[var582 + (var59 + 1) * var620.wid] & 1 != 0) {
                                                                var675 = var582 >= 0 && var582 < var620.wid && var59 - 1 >= 0 && var59 - 1 < var620.hei && var620.collisions[var582 + (var59 - 1) * var620.wid] & 512 != 0;
                                                            } else {
                                                                var675 = true;
                                                            }
                                                        } else {
                                                            var675 = false;
                                                        }
                                                    } else {
                                                        var675 = false;
                                                    }
                                                } else {
                                                    var675 = false;
                                                }
                                            } else {
                                                var675 = true;
                                            }
                                        } else {
                                            var675 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var17._level == null) {
                                                var620 = null;
                                            } else {
                                                var620 = var17._level.map;
                                            }
                                            if (var582 >= 0 && var582 < var620.wid && var59 >= 0 && var59 < var620.hei) {
                                                if (var620.collisions[var582 + var59 * var620.wid] & 8 != 0) {
                                                    if (var582 < 0 || var582 >= var620.wid || var59 + 1 < 0 || var59 + 1 >= var620.hei || var620.collisions[var582 + (var59 + 1) * var620.wid] & 1 != 0) {
                                                        var675 = var582 >= 0 && var582 < var620.wid && var59 - 1 >= 0 && var59 - 1 < var620.hei && var620.collisions[var582 + (var59 - 1) * var620.wid] & 512 != 0;
                                                    } else {
                                                        var675 = true;
                                                    }
                                                } else {
                                                    var675 = false;
                                                }
                                            } else {
                                                var675 = false;
                                            }
                                        } else {
                                            var675 = false;
                                        }
                                    }
                                    if (!var675) {
                                        if (var17._level == null) {
                                            var677 = null;
                                        } else {
                                            var677 = var17._level.map;
                                        }
                                        var679 = cast(null, Int);
                                        wid14 = var677.wid;
                                        var682 = var582 + var59 * var677.wid;
                                        if (var682 >= var677.fastSpots.length) {
                                            var685 = false;
                                        } else {
                                            fastSpots5 = var677.fastSpots;
                                            var688 = var677.fastSpots[var682];
                                            if (var688 != null) {
                                                if (var679 > 31) {
                                                    var692 = var688.high;
                                                } else {
                                                    var692 = var688.low;
                                                }
                                                var685 = var692 & 1 << var679 != 0;
                                            } else {
                                                var685 = false;
                                            }
                                        }
                                    } else {
                                        var685 = true;
                                    }
                                    if (!var685) {
                                        var465 = false;
                                        break;
                                    }
                                    var698 = var464 - var460;
                                    var464 = var698;
                                    if (var698 < 0) {
                                        var59 += var60;
                                        var464 += var457;
                                    }
                                }
                            }
                            var178 = var465;
                        }
                    } else {
                        var702 = var189;
                        var703 = var205;
                        var704 = cdInst2;
                        var705 = var227;
                        if (false) {
                            var71 = g.isPositionEmptyWithoutOneWay;
                        } else {
                            var71 = g.isPositionEmpty;
                        }
                        if (var71(var189, var205) && var71(cdInst2, var227)) {
                            var711 = var227 - var205;
                            var712 = cdInst2 - var189;
                            var714 = (var711 < 0 ? -var711 : var711);
                            var716 = (var712 < 0 ? -var712 : var712);
                            var717 = var714 > var716;
                            if (var714 > var716) {
                                var702 = var205;
                                var703 = var189;
                                var704 = var227;
                                var705 = cdInst2;
                            }
                            if (var704 < var702) {
                                var718 = var702;
                                var702 = var704;
                                var704 = var718;
                                var719 = var703;
                                var703 = var705;
                                var705 = var719;
                            }
                            var720 = var704 - var702;
                            var721 = var705 - var703;
                            var725 = Math.floor((var705 - var703 < 0 ? -var721 : var721));
                            var729 = Math.floor(var720 / 2.0);
                            var730 = var703;
                            var731 = (var703 < var705 ? 1 : -1);
                            var732 = true;
                            if (var717) {
                                var735 = var704 + 1;
                                for (var736 in var702...var735) {
                                    if (!var71(var730, var736)) {
                                        var732 = false;
                                        break;
                                    }
                                    var739 = var729 - var725;
                                    var729 = var739;
                                    if (var739 < 0) {
                                        var730 += var731;
                                        var729 += var720;
                                    }
                                }
                            } else {
                                var745 = var704 + 1;
                                for (var746 in var702...var745) {
                                    if (!var71(var746, var730)) {
                                        var732 = false;
                                        break;
                                    }
                                    var749 = var729 - var725;
                                    var729 = var749;
                                    if (var749 < 0) {
                                        var730 += var731;
                                        var729 += var720;
                                    }
                                }
                            }
                            var178 = var732;
                        } else {
                            var178 = false;
                        }
                    }
                }
            } else {
                var178 = false;
            }
            if (var178) {
                if (e._team == this._level.teamHero) {
                    var74 = [10.0];
                    if (var74.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var773 = var74[0];
                        } else {
                            var776 = var74[0];
                            if (null == null) {
                                var785 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                seed2 = null.seed;
                                var790 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var790;
                                var785 = 0.9 + ((Std.int(var790) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var803 = var776 * var785;
                            if (Type.typeof(var74[0]) == Type.ValueType.TInt) {
                                var817 = Std.int((var803 > 0.0 ? var803 + 0.5 : (var803 < 0.0 ? var803 - 0.5 : 0.0)));
                            } else {
                                var817 = var803;
                            }
                            var773 = var817;
                        }
                    } else {
                        if (null == null) {
                            var820 = var74[0];
                            var773 = var820 + Math.random() * (var74[1] - var820);
                        } else {
                            var836 = var74[0];
                            seed3 = null.seed;
                            var844 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var844;
                            var773 = var836 + ((Std.int(var844) & 1073741823) : Int) % 10007 / 10007.0 * (var74[1] - var836);
                        }
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, var773, null);
                    a.addTag(9);
                    tool.atk.AttackUtils.hit(a, e);
                } else {
                    var874 = [135.0];
                    if (var874.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var886 = var874[0];
                        } else {
                            var889 = var874[0];
                            if (null == null) {
                                var898 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                seed4 = null.seed;
                                var903 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var903;
                                var898 = 0.9 + ((Std.int(var903) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var916 = var889 * var898;
                            if (Type.typeof(var874[0]) == Type.ValueType.TInt) {
                                var932 = Std.int((var916 > 0.0 ? var916 + 0.5 : (var916 < 0.0 ? var916 - 0.5 : 0.0)));
                            } else {
                                var932 = var916;
                            }
                            var886 = var932;
                        }
                    } else {
                        if (null == null) {
                            var935 = var874[0];
                            var886 = var935 + Math.random() * (var874[1] - var935);
                        } else {
                            var951 = var874[0];
                            seed5 = null.seed;
                            var959 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var959;
                            var886 = var951 + ((Std.int(var959) & 1073741823) : Int) % 10007 / 10007.0 * (var874[1] - var951);
                        }
                    }
                    var977 = this;
                    var978 = var977._level;
                    gameHero = var977._level.game.hero;
                    brutalityTier2 = gameHero.brutalityTier;
                    survivalTier2 = gameHero.survivalTier;
                    tacticTier2 = gameHero.tacticTier;
                    if (tacticTier2 < survivalTier2) {
                        var982 = survivalTier2;
                    } else {
                        var982 = tacticTier2;
                    }
                    var983 = this;
                    var984 = var886;
                    if (var982 < brutalityTier2) {
                        var985 = brutalityTier2;
                    } else {
                        var985 = var982;
                    }
                    a = tool.atk.AttackUtils.createFromHero(var983, var984, var985);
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
        var var56: Float;
        var var18: Bool;
        var cd2: tool.Cooldown;
        var cdBaseFps: Float;
        var var21: Bool;
        var var67: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var84: Bool;
        var var134: Float;
        var cd3: tool.Cooldown;
        var cdBaseFps2: Float;
        var var144: Bool;
        var var148: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var169: Bool;
        var var196: Float;
        var var224: Float;
        var var228: Bool;
        super.fixedUpdate();
        if (this._closed && !this.broken && this._breakable) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
                if (e.cy >= this.cy - Std.int(this.hei / 24.0) && this.cy >= e.cy) {
                    if (e.dir == ((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1)) {
                        var56 = e.cx - this.cx;
                        var18 = (var56 < 0.0 ? -var56 : var56) <= 1.0;
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = false;
                }
                if (var18) {
                    cd2 = this.cd;
                    cdBaseFps = this.cd.baseFps;
                    if (cd2.fastCheck.exists(1008730112)) {
                        var21 = true;
                    } else {
                        var67 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(1008730112);
                        if (get2 == null || var67 >= get2.frames || !false) {
                            if (var67 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var67;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1008730112, var67);
                                    cd2.fastCheck.set(1008730112, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var21 = false;
                    }
                    var84 = !var21;
                } else {
                    var84 = false;
                }
                if (var84) {
                    tool.atk.AttackUtils.createFromHeroAndHit(e, 1, Std.int((e.brutalityTier + e.survivalTier + e.tacticTier) / 3.0), this);
                }
            }
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (h.cy >= this.cy - Std.int(this.hei / 24.0) && this.cy >= h.cy) {
                    if (h.canBreakDoors()) {
                        if (h.dir == ((this.cx + this.xr) * 24.0 < (h.cx + h.xr) * 24.0 ? -1 : 1)) {
                            var134 = h.cx - this.cx;
                            if ((var134 < 0.0 ? -var134 : var134) <= 1.0) {
                                cd3 = this.cd;
                                cdBaseFps2 = this.cd.baseFps;
                                if (cd3.fastCheck.exists(1010827264)) {
                                    var144 = true;
                                } else {
                                    var148 = Math.ffloor(cdBaseFps2 * 1000.0) / 1000.0;
                                    get3 = cd3.fastCheck.get(1010827264);
                                    if (get3 == null || var148 >= get3.frames || !false) {
                                        if (var148 <= 0.0 && get3 != null) {
                                            if (get3 != null) {
                                                cd3.cdList.remove(get3);
                                                get3.frames = 0.0;
                                                cd3.fastCheck.remove(get3.k);
                                            }
                                        } else {
                                            if (get3 != null) {
                                                get3.frames = var148;
                                            } else {
                                                cdInst2 = new tool.Cooldown.CdInst(1010827264, var148);
                                                cd3.fastCheck.set(1010827264, cdInst2);
                                                cd3.cdList.push(cdInst2);
                                            }
                                        }
                                    }
                                    var144 = false;
                                }
                                var169 = !var144;
                            } else {
                                var169 = false;
                            }
                            if (var169) {
                                tool.atk.AttackUtils.createFromHeroAndHit(h, 1, Std.int((h.brutalityTier + h.survivalTier + h.tacticTier) / 3.0), this);
                            }
                        }
                    }
                    var196 = (this.cx + this.xr) * 24.0 - (h.cx + h.xr) * 24.0;
                    if ((var196 < 0.0 ? -var196 : var196) <= 31.200000000000003) {
                        if (h.affects[96].length > 0) {
                            if (h.dir == ((this.cx + this.xr) * 24.0 < (h.cx + h.xr) * 24.0 ? -1 : 1)) {
                                var224 = h.dx + h.bdx;
                                var228 = (var224 < 0.0 ? -var224 : var224) >= 0.1;
                            } else {
                                var228 = false;
                            }
                        } else {
                            var228 = false;
                        }
                    } else {
                        var228 = false;
                    }
                    if (var228) {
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
        var var21: h2d.col.IPoint;
        var var184: h2d.col.IPoint;
        var var290: h2d.col.IPoint;
        var var393: Float;
        var side8: HSprite;
        var openSideId2: String;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var433: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var435: LibGroup;
        var var438: FrameData;
        var side9: HSprite;
        var closedSideId2: String;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var507: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var512: LibGroup;
        var var515: FrameData;
        var var581: h2d.col.IPoint;
        var var672: h2d.col.IPoint;
        var var763: h2d.col.IPoint;
        var var854: h2d.col.IPoint;
        var frameData9: FrameData;
        var realX9: Float;
        var realY9: Float;
        var realWid9: Float;
        var realHei9: Float;
        var var957: h2d.col.IPoint;
        var rawTileWidth8: Float;
        var rawTileHeight8: Float;
        super.postUpdate();
        var hinge2: HSprite = this.hinge;
        hinge2.posChanged = true;
        hinge2.x = (this.cx + this.xr) * 24.0;
        var hinge3: HSprite = this.hinge;
        hinge3.posChanged = true;
        hinge3.y = (this.cy + this.yr) * 24.0;
        var spr2: HSprite = this.spr;
        var var69: Float = spr2.x - Std.int(this.dir * this.sideWid * 0.5);
        spr2.posChanged = true;
        spr2.x = var69;
        if (this.cd.fastCheck.exists(413138944) && !this.broken) {
            var spr3: HSprite = this.spr;
            var var86: Float = spr3.x + Math.cos(3.14 * pr.Game.ME.ftime * 0.9 * this.cd._getRatio(413138944));
            spr3.posChanged = true;
            spr3.x = var86;
        }
        var face3: HSprite = this.face;
        var hei2: Float = this.hei;
        var face2: HSprite = this.face;
        if (!face2.destroyed && face2.lib != null && face2.groupName != null && face2.frameData != null) {
            var frameData2: FrameData = face2.frameData;
            face2.rawTile.setPosition(frameData2.x, frameData2.y);
            face2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var21 = new h2d.col.IPoint();
            if (!face2.pivot.isUndefined && !face2.pivot.usingFactor) {
                var21.x = -Std.int(face2.pivot.coordX + realX2);
                var21.y = -Std.int(face2.pivot.coordY + realY2);
            } else {
                if (!face2.pivot.isUndefined && face2.pivot.usingFactor) {
                    var21.x = -Std.int(realWid2 * face2.pivot.centerFactorX + realX2);
                    var21.y = -Std.int(realHei2 * face2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = face2.rawTile.width;
            var rawTileHeight: Float = face2.rawTile.height;
            var21 = new h2d.col.IPoint();
            if (!face2.pivot.isUndefined && !face2.pivot.usingFactor) {
                var21.x = -Std.int(face2.pivot.coordX);
                var21.y = -Std.int(face2.pivot.coordY);
            } else {
                if (!face2.pivot.isUndefined && face2.pivot.usingFactor) {
                    var21.x = -Std.int(rawTileWidth * face2.pivot.centerFactorX);
                    var21.y = -Std.int(rawTileHeight * face2.pivot.centerFactorY);
                }
            }
        }
        face2.rawTile.dx = var21.x;
        face2.rawTile.dy = var21.y;
        face3.posChanged = true;
        face3.scaleY = hei2 / face2.rawTile.height;
        var side2: HSprite = this.side;
        var hei3: Float = this.hei;
        var side3: HSprite = this.side;
        if (!side3.destroyed && side3.lib != null && side3.groupName != null && side3.frameData != null) {
            var frameData3: FrameData = side3.frameData;
            side3.rawTile.setPosition(frameData3.x, frameData3.y);
            side3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var184 = new h2d.col.IPoint();
            if (!side3.pivot.isUndefined && !side3.pivot.usingFactor) {
                var184.x = -Std.int(side3.pivot.coordX + realX3);
                var184.y = -Std.int(side3.pivot.coordY + realY3);
            } else {
                if (!side3.pivot.isUndefined && side3.pivot.usingFactor) {
                    var184.x = -Std.int(realWid3 * side3.pivot.centerFactorX + realX3);
                    var184.y = -Std.int(realHei3 * side3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = side3.rawTile.width;
            var rawTileHeight2: Float = side3.rawTile.height;
            var184 = new h2d.col.IPoint();
            if (!side3.pivot.isUndefined && !side3.pivot.usingFactor) {
                var184.x = -Std.int(side3.pivot.coordX);
                var184.y = -Std.int(side3.pivot.coordY);
            } else {
                if (!side3.pivot.isUndefined && side3.pivot.usingFactor) {
                    var184.x = -Std.int(rawTileWidth2 * side3.pivot.centerFactorX);
                    var184.y = -Std.int(rawTileHeight2 * side3.pivot.centerFactorY);
                }
            }
        }
        side3.rawTile.dx = var184.x;
        side3.rawTile.dy = var184.y;
        side2.posChanged = true;
        side2.scaleY = hei3 / side3.rawTile.height;
        var face4: HSprite = this.face;
        face4.posChanged = true;
        face4.x = this.spr.x;
        var face5: HSprite = this.face;
        face5.posChanged = true;
        face5.y = this.spr.y;
        var face6: HSprite = this.face;
        face6.posChanged = true;
        face6.scaleX = this.dir * this.fxOpenFactor;
        var side4: HSprite = this.side;
        var faceX: Float = this.face.x;
        var face7: HSprite = this.face;
        if (!face7.destroyed && face7.lib != null && face7.groupName != null && face7.frameData != null) {
            var frameData4: FrameData = face7.frameData;
            face7.rawTile.setPosition(frameData4.x, frameData4.y);
            face7.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var290 = new h2d.col.IPoint();
            if (!face7.pivot.isUndefined && !face7.pivot.usingFactor) {
                var290.x = -Std.int(face7.pivot.coordX + realX4);
                var290.y = -Std.int(face7.pivot.coordY + realY4);
            } else {
                if (!face7.pivot.isUndefined && face7.pivot.usingFactor) {
                    var290.x = -Std.int(realWid4 * face7.pivot.centerFactorX + realX4);
                    var290.y = -Std.int(realHei4 * face7.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = face7.rawTile.width;
            var rawTileHeight3: Float = face7.rawTile.height;
            var290 = new h2d.col.IPoint();
            if (!face7.pivot.isUndefined && !face7.pivot.usingFactor) {
                var290.x = -Std.int(face7.pivot.coordX);
                var290.y = -Std.int(face7.pivot.coordY);
            } else {
                if (!face7.pivot.isUndefined && face7.pivot.usingFactor) {
                    var290.x = -Std.int(rawTileWidth3 * face7.pivot.centerFactorX);
                    var290.y = -Std.int(rawTileHeight3 * face7.pivot.centerFactorY);
                }
            }
        }
        face7.rawTile.dx = var290.x;
        face7.rawTile.dy = var290.y;
        side4.posChanged = true;
        side4.x = faceX + face7.rawTile.width * this.face.scaleX + this.sideWid * 0.5 * this.side.scaleX;
        var side5: HSprite = this.side;
        side5.posChanged = true;
        side5.y = this.face.y;
        if (this.openSideId == null) {
            var side6: HSprite = this.side;
            side6.posChanged = true;
            side6.scaleX = this.dir * (1.0 - this.fxOpenFactor);
        } else {
            var r: Float = 0.6;
            var side7: HSprite = this.side;
            side7.posChanged = true;
            if (this.fxOpenFactor < r) {
                var393 = this.dir * (1.0 - this.fxOpenFactor);
            } else {
                var393 = this.dir * (1.0 - (this.fxOpenFactor - r) / (1.0 - r));
            }
            side7.scaleX = var393;
            if (this.fxOpenFactor >= r && this.side.groupName != this.openSideId) {
                side8 = this.side;
                openSideId2 = this.openSideId;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (openSideId2 == null) {
                        side8.groupName = null;
                        side8.group = null;
                        side8.frameData = null;
                    }
                    if (side8.allocated && side8.lib != null) {
                        side8.lib.removeChild(side8);
                    }
                    side8.lib = null;
                    if (side8.allocated) {
                        side8.lib.addChild(side8);
                    }
                    if (side8.pivot.isUndefined) {
                        pivot2 = side8.pivot;
                        pivot2.centerFactorX = side8.lib.defaultCenterX;
                        pivot2.centerFactorY = side8.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if (openSideId2 != null && openSideId2 != side8.groupName) {
                    side8.groupName = openSideId2;
                }
                if (!side8.destroyed && side8.lib != null && side8.groupName != null) {
                    lib3 = side8.lib;
                    groupName2 = side8.groupName;
                    if (groupName2 == null) {
                        var433 = lib3.currentGroup;
                    } else {
                        var433 = lib3.groups.get(groupName2);
                    }
                    side8.group = var433;
                    lib2 = side8.lib;
                    groupName3 = side8.groupName;
                    if (groupName3 == null) {
                        var435 = lib2.currentGroup;
                    } else {
                        var435 = lib2.groups.get(groupName3);
                    }
                    if (var435 == null) {
                        var438 = null;
                    } else {
                        var438 = var435.frames[0];
                    }
                    side8.frameData = var438;
                    if (side8.frameData == null) {
                        throw 'Unknown frame: ${side8.groupName}(${0})';
                    }
                    if (side8.rawTile == null) {
                        side8.rawTile = side8.lib.pages[side8.frameData.page].clone();
                    } else {
                        side8.rawTile.setTexture(side8.lib.pages[side8.frameData.page].innerTex);
                    }
                    if (side8.lastPage != side8.frameData.page && side8.onPageChange != null) {
                        side8.onPageChange();
                    }
                    side8.lastPage = side8.frameData.page;
                    side8.setFrame(0);
                } else {
                    side8.setEmptyTexture();
                }
            }
            if (this.fxOpenFactor < r && this.side.groupName != this.closedSideId) {
                side9 = this.side;
                closedSideId2 = this.closedSideId;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (closedSideId2 == null) {
                        side9.groupName = null;
                        side9.group = null;
                        side9.frameData = null;
                    }
                    if (side9.allocated && side9.lib != null) {
                        side9.lib.removeChild(side9);
                    }
                    side9.lib = null;
                    if (side9.allocated) {
                        side9.lib.addChild(side9);
                    }
                    if (side9.pivot.isUndefined) {
                        pivot3 = side9.pivot;
                        pivot3.centerFactorX = side9.lib.defaultCenterX;
                        pivot3.centerFactorY = side9.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (closedSideId2 != null && closedSideId2 != side9.groupName) {
                    side9.groupName = closedSideId2;
                }
                if (!side9.destroyed && side9.lib != null && side9.groupName != null) {
                    lib4 = side9.lib;
                    groupName4 = side9.groupName;
                    if (groupName4 == null) {
                        var507 = lib4.currentGroup;
                    } else {
                        var507 = lib4.groups.get(groupName4);
                    }
                    side9.group = var507;
                    lib5 = side9.lib;
                    groupName5 = side9.groupName;
                    if (groupName5 == null) {
                        var512 = lib5.currentGroup;
                    } else {
                        var512 = lib5.groups.get(groupName5);
                    }
                    if (var512 == null) {
                        var515 = null;
                    } else {
                        var515 = var512.frames[0];
                    }
                    side9.frameData = var515;
                    if (side9.frameData == null) {
                        throw 'Unknown frame: ${side9.groupName}(${0})';
                    }
                    if (side9.rawTile == null) {
                        side9.rawTile = side9.lib.pages[side9.frameData.page].clone();
                    } else {
                        side9.rawTile.setTexture(side9.lib.pages[side9.frameData.page].innerTex);
                    }
                    if (side9.lastPage != side9.frameData.page && side9.onPageChange != null) {
                        side9.onPageChange();
                    }
                    side9.lastPage = side9.frameData.page;
                    side9.setFrame(0);
                } else {
                    side9.setEmptyTexture();
                }
            }
        }
        var gradient2: HSprite = this.gradient;
        gradient2.posChanged = true;
        gradient2.x = this.face.x;
        gradient2.posChanged = true;
        gradient2.y = this.face.y;
        var gradient3: HSprite = this.gradient;
        var face8: HSprite = this.face;
        if (!face8.destroyed && face8.lib != null && face8.groupName != null && face8.frameData != null) {
            var frameData5: FrameData = face8.frameData;
            face8.rawTile.setPosition(frameData5.x, frameData5.y);
            face8.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var581 = new h2d.col.IPoint();
            if (!face8.pivot.isUndefined && !face8.pivot.usingFactor) {
                var581.x = -Std.int(face8.pivot.coordX + realX5);
                var581.y = -Std.int(face8.pivot.coordY + realY5);
            } else {
                if (!face8.pivot.isUndefined && face8.pivot.usingFactor) {
                    var581.x = -Std.int(realWid5 * face8.pivot.centerFactorX + realX5);
                    var581.y = -Std.int(realHei5 * face8.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = face8.rawTile.width;
            var rawTileHeight4: Float = face8.rawTile.height;
            var581 = new h2d.col.IPoint();
            if (!face8.pivot.isUndefined && !face8.pivot.usingFactor) {
                var581.x = -Std.int(face8.pivot.coordX);
                var581.y = -Std.int(face8.pivot.coordY);
            } else {
                if (!face8.pivot.isUndefined && face8.pivot.usingFactor) {
                    var581.x = -Std.int(rawTileWidth4 * face8.pivot.centerFactorX);
                    var581.y = -Std.int(rawTileHeight4 * face8.pivot.centerFactorY);
                }
            }
        }
        face8.rawTile.dx = var581.x;
        face8.rawTile.dy = var581.y;
        var var653: Float = face8.rawTile.width * this.face.scaleX;
        var gradient4: HSprite = this.gradient;
        if (!gradient4.destroyed && gradient4.lib != null && gradient4.groupName != null && gradient4.frameData != null) {
            var frameData6: FrameData = gradient4.frameData;
            gradient4.rawTile.setPosition(frameData6.x, frameData6.y);
            gradient4.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            var672 = new h2d.col.IPoint();
            if (!gradient4.pivot.isUndefined && !gradient4.pivot.usingFactor) {
                var672.x = -Std.int(gradient4.pivot.coordX + realX6);
                var672.y = -Std.int(gradient4.pivot.coordY + realY6);
            } else {
                if (!gradient4.pivot.isUndefined && gradient4.pivot.usingFactor) {
                    var672.x = -Std.int(realWid6 * gradient4.pivot.centerFactorX + realX6);
                    var672.y = -Std.int(realHei6 * gradient4.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = gradient4.rawTile.width;
            var rawTileHeight5: Float = gradient4.rawTile.height;
            var672 = new h2d.col.IPoint();
            if (!gradient4.pivot.isUndefined && !gradient4.pivot.usingFactor) {
                var672.x = -Std.int(gradient4.pivot.coordX);
                var672.y = -Std.int(gradient4.pivot.coordY);
            } else {
                if (!gradient4.pivot.isUndefined && gradient4.pivot.usingFactor) {
                    var672.x = -Std.int(rawTileWidth5 * gradient4.pivot.centerFactorX);
                    var672.y = -Std.int(rawTileHeight5 * gradient4.pivot.centerFactorY);
                }
            }
        }
        gradient4.rawTile.dx = var672.x;
        gradient4.rawTile.dy = var672.y;
        gradient3.posChanged = true;
        gradient3.scaleX = var653 / gradient4.rawTile.width;
        var gradient5: HSprite = this.gradient;
        var face9: HSprite = this.face;
        if (!face9.destroyed && face9.lib != null && face9.groupName != null && face9.frameData != null) {
            var frameData7: FrameData = face9.frameData;
            face9.rawTile.setPosition(frameData7.x, frameData7.y);
            face9.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            var763 = new h2d.col.IPoint();
            if (!face9.pivot.isUndefined && !face9.pivot.usingFactor) {
                var763.x = -Std.int(face9.pivot.coordX + realX7);
                var763.y = -Std.int(face9.pivot.coordY + realY7);
            } else {
                if (!face9.pivot.isUndefined && face9.pivot.usingFactor) {
                    var763.x = -Std.int(realWid7 * face9.pivot.centerFactorX + realX7);
                    var763.y = -Std.int(realHei7 * face9.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = face9.rawTile.width;
            var rawTileHeight6: Float = face9.rawTile.height;
            var763 = new h2d.col.IPoint();
            if (!face9.pivot.isUndefined && !face9.pivot.usingFactor) {
                var763.x = -Std.int(face9.pivot.coordX);
                var763.y = -Std.int(face9.pivot.coordY);
            } else {
                if (!face9.pivot.isUndefined && face9.pivot.usingFactor) {
                    var763.x = -Std.int(rawTileWidth6 * face9.pivot.centerFactorX);
                    var763.y = -Std.int(rawTileHeight6 * face9.pivot.centerFactorY);
                }
            }
        }
        face9.rawTile.dx = var763.x;
        face9.rawTile.dy = var763.y;
        var var835: Float = face9.rawTile.height * this.face.scaleY;
        var gradient6: HSprite = this.gradient;
        if (!gradient6.destroyed && gradient6.lib != null && gradient6.groupName != null && gradient6.frameData != null) {
            var frameData8: FrameData = gradient6.frameData;
            gradient6.rawTile.setPosition(frameData8.x, frameData8.y);
            gradient6.rawTile.setSize(frameData8.wid, frameData8.hei);
            var realX8: Float = frameData8.realX;
            var realY8: Float = frameData8.realY;
            var realWid8: Float = frameData8.realWid;
            var realHei8: Float = frameData8.realHei;
            var854 = new h2d.col.IPoint();
            if (!gradient6.pivot.isUndefined && !gradient6.pivot.usingFactor) {
                var854.x = -Std.int(gradient6.pivot.coordX + realX8);
                var854.y = -Std.int(gradient6.pivot.coordY + realY8);
            } else {
                if (!gradient6.pivot.isUndefined && gradient6.pivot.usingFactor) {
                    var854.x = -Std.int(realWid8 * gradient6.pivot.centerFactorX + realX8);
                    var854.y = -Std.int(realHei8 * gradient6.pivot.centerFactorY + realY8);
                }
            }
        } else {
            var rawTileWidth7: Float = gradient6.rawTile.width;
            var rawTileHeight7: Float = gradient6.rawTile.height;
            var854 = new h2d.col.IPoint();
            if (!gradient6.pivot.isUndefined && !gradient6.pivot.usingFactor) {
                var854.x = -Std.int(gradient6.pivot.coordX);
                var854.y = -Std.int(gradient6.pivot.coordY);
            } else {
                if (!gradient6.pivot.isUndefined && gradient6.pivot.usingFactor) {
                    var854.x = -Std.int(rawTileWidth7 * gradient6.pivot.centerFactorX);
                    var854.y = -Std.int(rawTileHeight7 * gradient6.pivot.centerFactorY);
                }
            }
        }
        gradient6.rawTile.dx = var854.x;
        gradient6.rawTile.dy = var854.y;
        gradient5.posChanged = true;
        gradient5.scaleY = var835 / gradient6.rawTile.height;
        if (this.occlusion != null && !this.occlusion.destroyed) {
            var occlusion2: HSprite = this.occlusion;
            occlusion2.posChanged = true;
            occlusion2.scaleY = this.hei / 24.0;
            var occlusion3: HSprite = this.occlusion;
            var sideX: Float = this.side.x;
            var sideScaleX: Float = this.side.scaleX;
            var side10: HSprite = this.side;
            if (!side10.destroyed && side10.lib != null && side10.groupName != null && side10.frameData != null) {
                frameData9 = side10.frameData;
                side10.rawTile.setPosition(frameData9.x, frameData9.y);
                side10.rawTile.setSize(frameData9.wid, frameData9.hei);
                realX9 = frameData9.realX;
                realY9 = frameData9.realY;
                realWid9 = frameData9.realWid;
                realHei9 = frameData9.realHei;
                var957 = new h2d.col.IPoint();
                if (!side10.pivot.isUndefined && !side10.pivot.usingFactor) {
                    var957.x = -Std.int(side10.pivot.coordX + realX9);
                    var957.y = -Std.int(side10.pivot.coordY + realY9);
                } else {
                    if (!side10.pivot.isUndefined && side10.pivot.usingFactor) {
                        var957.x = -Std.int(realWid9 * side10.pivot.centerFactorX + realX9);
                        var957.y = -Std.int(realHei9 * side10.pivot.centerFactorY + realY9);
                    }
                }
            } else {
                rawTileWidth8 = side10.rawTile.width;
                rawTileHeight8 = side10.rawTile.height;
                var957 = new h2d.col.IPoint();
                if (!side10.pivot.isUndefined && !side10.pivot.usingFactor) {
                    var957.x = -Std.int(side10.pivot.coordX);
                    var957.y = -Std.int(side10.pivot.coordY);
                } else {
                    if (!side10.pivot.isUndefined && side10.pivot.usingFactor) {
                        var957.x = -Std.int(rawTileWidth8 * side10.pivot.centerFactorX);
                        var957.y = -Std.int(rawTileHeight8 * side10.pivot.centerFactorY);
                    }
                }
            }
            side10.rawTile.dx = var957.x;
            side10.rawTile.dy = var957.y;
            occlusion3.posChanged = true;
            occlusion3.x = sideX + sideScaleX * side10.rawTile.width;
            var occlusion4: HSprite = this.occlusion;
            occlusion4.posChanged = true;
            occlusion4.y = this.spr.y;
            var occlusion5: HSprite = this.occlusion;
            occlusion5.posChanged = true;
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
            this.open(((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1), null, null);
        }
        if (this.locked) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function applyCollisions(): Void {
        var var8: LevelMap;
        var c: Int;
        var c1: Int;
        var var11: LevelMap;
        var var16: Bool;
        var var19: SpotFlags;
        var var71: Int;
        var var76: Bool;
        var map3: LevelMap;
        var var110: Int;
        var var113: Bool;
        var var116: SpotFlags;
        var var120: Int;
        var var159: Bool;
        var var162: SpotFlags;
        var var166: Int;
        var var171: Bool;
        var map5: LevelMap;
        var var206: Int;
        var var209: Bool;
        var var212: SpotFlags;
        var var216: Int;
        var var5: Int = Std.int(this.hei / 24.0);
        for (d in 0...var5) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            c = var8.collisions[this.cx + (this.cy - d) * var8.wid];
            c1 = c & -3;
            c1 = (this._closed ? c1 | 1 : c1 & -2);
            c1 = c1 & -5;
            c1 = c1 | 32;
            c = c1;
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var11.collisions[this.cx + (this.cy - d) * var11.wid] = c1;
        }
        if (this._closed) {
            var map2: LevelMap = this._level.map;
            var var66: Int = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map2.wid;
            if (var66 >= map2.fastSpots.length) {
                var16 = false;
            } else {
                var19 = map2.fastSpots[var66];
                if (var19 != null) {
                    if (31 < 19) {
                        var71 = var19.high;
                    } else {
                        var71 = var19.low;
                    }
                    var16 = var71 & 1 << 19 != 0;
                } else {
                    var16 = false;
                }
            }
            var76 = !var16;
        } else {
            var76 = false;
        }
        if (var76) {
            this._level.map.addSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
        } else {
            if (!this._closed) {
                map3 = this._level.map;
                var110 = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map3.wid;
                if (var110 >= map3.fastSpots.length) {
                    var113 = false;
                } else {
                    var116 = map3.fastSpots[var110];
                    if (var116 != null) {
                        if (31 < 19) {
                            var120 = var116.high;
                        } else {
                            var120 = var116.low;
                        }
                        var113 = var120 & 1 << 19 != 0;
                    } else {
                        var113 = false;
                    }
                }
            } else {
                var113 = false;
            }
            if (var113) {
                this._level.map.removeSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
            }
        }
        if (this._closed) {
            var map4: LevelMap = this._level.map;
            var var156: Int = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map4.wid;
            if (var156 >= map4.fastSpots.length) {
                var159 = false;
            } else {
                var162 = map4.fastSpots[var156];
                if (var162 != null) {
                    if (31 < 20) {
                        var166 = var162.high;
                    } else {
                        var166 = var162.low;
                    }
                    var159 = var166 & 1 << 20 != 0;
                } else {
                    var159 = false;
                }
            }
            var171 = !var159;
        } else {
            var171 = false;
        }
        if (var171) {
            this._level.map.addSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
        } else {
            if (!this._closed) {
                map5 = this._level.map;
                var206 = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map5.wid;
                if (var206 >= map5.fastSpots.length) {
                    var209 = false;
                } else {
                    var212 = map5.fastSpots[var206];
                    if (var212 != null) {
                        if (31 < 20) {
                            var216 = var212.high;
                        } else {
                            var216 = var212.low;
                        }
                        var209 = var216 & 1 << 20 != 0;
                    } else {
                        var209 = false;
                    }
                }
            } else {
                var209 = false;
            }
            if (var209) {
                this._level.map.removeSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Door.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Door.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var openFactor2: Float = this.openFactor;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), openFactor2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, openFactor2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var var32: Int = (this._breakable ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out3.b);
        var pos2: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos2 + 1;
        b2[pos2] = var32;
        var var42: Int = (this.broken ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var42;
        var lastHitDir2: Int = this.lastHitDir;
        if (lastHitDir2 >= 0 && lastHitDir2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = lastHitDir2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), lastHitDir2);
            @:privateAccess out7.pos += 4;
        }
        var var82: Int = (this.locked ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var82;
        var var92: Int = (this.autoClose ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var92;
        var var102: Int = (this._closed ? 1 : 0);
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
            (@:privateAccess out10.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out10.b);
        var pos8: Int = (@:privateAccess out10.pos);
        @:privateAccess out10.pos = pos8 + 1;
        b8[pos8] = var102;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("openFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("_breakable");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("broken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lastHitDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("locked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("autoClose");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("_closed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Door.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.darkColorsApplied = false;
        this.openFactor = 0.0;
        this.broken = false;
        this.lastHitDir = 1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.openFactor = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this._breakable = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.broken = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var26: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var28: Int = input4.get(inPos4);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastHitDir = var28;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.locked = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.autoClose = input6.get(inPos6) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this._closed = input7.get(inPos7) != 0;
    }
}
