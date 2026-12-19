// This file has been completely decompiled.
package en;

import level.LevelDisp;
import level.LevelTypes.Marker;
import level.Room;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
import shader.Reflected;

class LoreDeco {
    public var sprite: HSprite;
    public var layer: Int;
    public var spriteName: String;
    public var offset: String;
    public var cx: Int;
    public var cy: Int;
    public var room: Room;
    public var customAtlas: String;
    public var lDisp: LevelDisp;
    public var m: Marker;
    public var atlas: SpriteLib;

    public function new(lDisp: LevelDisp, m: Marker, casePosX: Int, casePosY: Int, xr: Float, yr: Float, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool>, dir: Null<Int>, ratio: Float = 0.5, reload: Bool = true) {
        if (_templateFlip == null) {
            false;
        }
        if (dir == null) {
            dir = 1;
        }
        this.lDisp = lDisp;
        this.m = m;
        this.room = lDisp.level.map.getRoomAt(casePosX, casePosY);
        this.offset = m.offset;
        if (this.offset == null || this.offset == "") {
            this.offset = "TopLeft";
        }
        var customIdElements: Array<String> = m.customId.split("/");
        if (customIdElements.length >= 2) {
            this.customAtlas = customIdElements[0];
            this.spriteName = customIdElements[1];
        } else {
            this.customAtlas = null;
            this.spriteName = m.customId;
        }
        this.atlas = this.getAtlas();
        if (this.atlas == null) {
            return;
        }
        var noBloodSpriteName: String = "" + this.spriteName + "_noblood";
        var shouldUseNoBlood: Bool = !(Main.ME != null && Main.ME.options.noBlood == false);
        var mPlayMode: String = m.playMode;
        var randFrame: Int;
        var var44: Bool;
        var var54: Float;
        if (mPlayMode == null) {
            var atlas3: SpriteLib = this.atlas;
            var spriteName2: String = this.spriteName;
            if (spriteName2 == null || 0 < 0 || !atlas3.groups.exists(spriteName2) || (atlas3.groups.get(spriteName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + spriteName2;
            }
            var var126: LibGroup;
            if (spriteName2 == null) {
                var126 = atlas3.currentGroup;
            } else {
                var126 = atlas3.groups.get(spriteName2);
            }
            randFrame = (null == null ? Std.random : null)(var126.frames.length);
            if (shouldUseNoBlood) {
                var atlas2: SpriteLib;
                atlas2 = this.atlas;
                if (noBloodSpriteName != null && randFrame >= 0 && atlas2.groups.exists(noBloodSpriteName)) {
                    var get2: LibGroup;
                    get2 = atlas2.groups.get(noBloodSpriteName);
                    var44 = randFrame < get2.frames.length && get2.frames[randFrame] != null;
                } else {
                    var44 = false;
                }
            } else {
                var44 = false;
            }
            if (var44) {
                var var46: Null<Int>;
                var46 = randFrame;
                if (var46 == null) {
                    var46 = 0;
                }
                var hSprite: HSprite;
                hSprite = new HSprite(this.atlas, noBloodSpriteName, var46, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                var pivot2: SpritePivot;
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                this.sprite = hSprite;
            } else {
                var var139: Null<Int>;
                var139 = randFrame;
                if (var139 == null) {
                    var139 = 0;
                }
                var hSprite2: HSprite;
                hSprite2 = new HSprite(this.atlas, this.spriteName, var139, null);
                if (null != null) {
                    null.addChild(hSprite2);
                }
                var pivot3: SpritePivot;
                pivot3 = hSprite2.pivot;
                pivot3.centerFactorX = 0.0;
                pivot3.centerFactorY = 0.0;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (null != null) {
                    hSprite2.smooth = null;
                }
                this.sprite = hSprite2;
            }
        } else {
            var atlas4: SpriteLib;
            var spriteName3: String;
            var var164: LibGroup;
            var doParse2: Dynamic;
            var frame: Int;
            var var271: Bool;
            var atlas8: SpriteLib;
            var spriteName5: String;
            var var509: LibGroup;
            switch (mPlayMode) {
                case "frame":
                    doParse2 = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(m.playSpeed)).doParse());
                    if (doParse2 == null) {
                        var54 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(doParse2);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var54 = cast(doParse2, Float);
                            case TBool:
                                var54 = (cast(doParse2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var67):
                                if (var67 != hl.types.ArrayBase) {
                                    if (var67 != String) {
                                        var54 = 0.0;
                                    } else {
                                        var var263: String;
                                        if (doParse2 == null) {
                                            var263 = null;
                                        } else {
                                            var263 = Std.string(doParse2);
                                        }
                                        var54 = cast(Std.parseInt("0x" + var263.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var70: Array<Float>;
                                    var70 = doParse2;
                                    var length2: Int;
                                    length2 = var70.length;
                                    if (length2 == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var208: Float;
                                            var208 = var70[0];
                                            var var72: Float;
                                            if (null == null) {
                                                var72 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var216: Float;
                                                var216 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var216;
                                                var72 = 0.9 + ((Std.int(var216) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var223: Float;
                                            var223 = var208 * var72;
                                            var var231: Float;
                                            if (Type.typeof(var70[0]) == Type.ValueType.TInt) {
                                                var231 = Std.int((var223 > 0.0 ? var223 + 0.5 : (var223 < 0.0 ? var223 - 0.5 : 0.0)));
                                            } else {
                                                var231 = var223;
                                            }
                                            var54 = var231;
                                        } else {
                                            var54 = var70[0];
                                        }
                                    } else {
                                        if (false) {
                                            var54 = (var70[0] + var70[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var239: Float;
                                                var239 = var70[0];
                                                var54 = var239 + Math.random() * (var70[1] - var239);
                                            } else {
                                                var var247: Float;
                                                var247 = var70[0];
                                                var var253: Float;
                                                var253 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var253;
                                                var54 = var247 + ((Std.int(var253) & 1073741823) : Int) % 10007 / 10007.0 * (var70[1] - var247);
                                            }
                                        }
                                    }
                                }
                            default:
                                var54 = 0.0;
                        }
                    }
                    frame = Std.int(var54);
                    if (shouldUseNoBlood) {
                        var atlas6: SpriteLib;
                        atlas6 = this.atlas;
                        if (noBloodSpriteName != null && frame >= 0 && atlas6.groups.exists(noBloodSpriteName)) {
                            var get4: LibGroup;
                            get4 = atlas6.groups.get(noBloodSpriteName);
                            var271 = frame < get4.frames.length && get4.frames[frame] != null;
                        } else {
                            var271 = false;
                        }
                    } else {
                        var271 = false;
                    }
                    if (var271) {
                        var var280: Null<Int>;
                        var280 = frame;
                        if (var280 == null) {
                            var280 = 0;
                        }
                        var hSprite5: HSprite;
                        hSprite5 = new HSprite(this.atlas, noBloodSpriteName, var280, null);
                        if (null != null) {
                            null.addChild(hSprite5);
                        }
                        var pivot6: SpritePivot;
                        pivot6 = hSprite5.pivot;
                        pivot6.centerFactorX = 0.0;
                        pivot6.centerFactorY = 0.0;
                        pivot6.usingFactor = true;
                        pivot6.isUndefined = false;
                        if (null != null) {
                            hSprite5.smooth = null;
                        }
                        this.sprite = hSprite5;
                    } else {
                        var var293: Null<Int>;
                        var293 = frame;
                        if (var293 == null) {
                            var293 = 0;
                        }
                        var hSprite6: HSprite;
                        hSprite6 = new HSprite(this.atlas, this.spriteName, var293, null);
                        if (null != null) {
                            null.addChild(hSprite6);
                        }
                        var pivot7: SpritePivot;
                        pivot7 = hSprite6.pivot;
                        pivot7.centerFactorX = 0.0;
                        pivot7.centerFactorY = 0.0;
                        pivot7.usingFactor = true;
                        pivot7.isUndefined = false;
                        if (null != null) {
                            hSprite6.smooth = null;
                        }
                        this.sprite = hSprite6;
                    }
                case "loop":
                    if (shouldUseNoBlood) {
                        var atlas7: SpriteLib;
                        atlas7 = this.atlas;
                        if (noBloodSpriteName != null && atlas7.groups.exists(noBloodSpriteName)) {
                            var get5: LibGroup;
                            get5 = atlas7.groups.get(noBloodSpriteName);
                            var44 = get5.frames.length > 0 && get5.frames[0] != null;
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                    if (var44) {
                        var hSprite7: HSprite;
                        hSprite7 = new HSprite(this.atlas, noBloodSpriteName, 0, null);
                        if (null != null) {
                            null.addChild(hSprite7);
                        }
                        var pivot8: SpritePivot;
                        pivot8 = hSprite7.pivot;
                        pivot8.centerFactorX = 0.0;
                        pivot8.centerFactorY = 0.0;
                        pivot8.usingFactor = true;
                        pivot8.isUndefined = false;
                        if (null != null) {
                            hSprite7.smooth = null;
                        }
                        hSprite7.get_anim().play(noBloodSpriteName, 99999, null);
                        this.sprite = hSprite7;
                    } else {
                        var spriteName4: String;
                        spriteName4 = this.spriteName;
                        var hSprite8: HSprite;
                        hSprite8 = new HSprite(this.atlas, spriteName4, 0, null);
                        if (null != null) {
                            null.addChild(hSprite8);
                        }
                        var pivot9: SpritePivot;
                        pivot9 = hSprite8.pivot;
                        pivot9.centerFactorX = 0.0;
                        pivot9.centerFactorY = 0.0;
                        pivot9.usingFactor = true;
                        pivot9.isUndefined = false;
                        if (null != null) {
                            hSprite8.smooth = null;
                        }
                        hSprite8.get_anim().play(spriteName4, 99999, null);
                        this.sprite = hSprite8;
                    }
                    if (m.playSpeed != null && m.playSpeed.length > 0) {
                        var anim: AnimManager;
                        anim = this.sprite.get_anim();
                        var doParse3: Dynamic;
                        doParse3 = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(m.playSpeed)).doParse());
                        if (doParse3 == null) {
                            var54 = 0.0;
                        } else {
                            var typeof3: Type.ValueType;
                            typeof3 = Type.typeof(doParse3);
                            switch (typeof3) {
                                case TInt, TFloat:
                                    var54 = cast(doParse3, Float);
                                case TBool:
                                    var54 = (cast(doParse3, Bool) == true ? 1.0 : 0.0);
                                case TClass(var355):
                                    if (var355 != hl.types.ArrayBase) {
                                        if (var355 != String) {
                                            var54 = 0.0;
                                        } else {
                                            var var476: String;
                                            if (doParse3 == null) {
                                                var476 = null;
                                            } else {
                                                var476 = Std.string(doParse3);
                                            }
                                            var54 = cast(Std.parseInt("0x" + var476.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var var359: Array<Float>;
                                        var359 = doParse3;
                                        if (var359.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var var372: Float;
                                                var372 = var359[0];
                                                var var381: Float;
                                                if (null == null) {
                                                    var381 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var var386: Float;
                                                    var386 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var386;
                                                    var381 = 0.9 + ((Std.int(var386) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var var399: Float;
                                                var399 = var372 * var381;
                                                var var415: Float;
                                                if (Type.typeof(var359[0]) == Type.ValueType.TInt) {
                                                    var415 = Std.int((var399 > 0.0 ? var399 + 0.5 : (var399 < 0.0 ? var399 - 0.5 : 0.0)));
                                                } else {
                                                    var415 = var399;
                                                }
                                                var54 = var415;
                                            } else {
                                                var54 = var359[0];
                                            }
                                        } else {
                                            if (false) {
                                                var54 = (var359[0] + var359[1]) * 0.5;
                                            } else {
                                                if (null == null) {
                                                    var var433: Float;
                                                    var433 = var359[0];
                                                    var54 = var433 + Math.random() * (var359[1] - var433);
                                                } else {
                                                    var var449: Float;
                                                    var449 = var359[0];
                                                    var var457: Float;
                                                    var457 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var457;
                                                    var54 = var449 + ((Std.int(var457) & 1073741823) : Int) % 10007 / 10007.0 * (var359[1] - var449);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var54 = 0.0;
                            }
                        }
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = var54;
                        }
                    }
                case "reflected":
                    atlas8 = this.atlas;
                    spriteName5 = this.spriteName;
                    if (spriteName5 == null || 0 < 0 || !atlas8.groups.exists(spriteName5) || (atlas8.groups.get(spriteName5) : LibGroup).frames.length <= 0) {
                        throw "Unknown group " + spriteName5;
                    }
                    if (spriteName5 == null) {
                        var509 = atlas8.currentGroup;
                    } else {
                        var509 = atlas8.groups.get(spriteName5);
                    }
                    randFrame = (null == null ? Std.random : null)(var509.frames.length);
                    if (shouldUseNoBlood) {
                        var atlas9: SpriteLib;
                        atlas9 = this.atlas;
                        if (noBloodSpriteName != null && randFrame >= 0 && atlas9.groups.exists(noBloodSpriteName)) {
                            var get6: LibGroup;
                            get6 = atlas9.groups.get(noBloodSpriteName);
                            var44 = randFrame < get6.frames.length && get6.frames[randFrame] != null;
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                    if (var44) {
                        var var526: Null<Int>;
                        var526 = randFrame;
                        if (var526 == null) {
                            var526 = 0;
                        }
                        var hSprite9: HSprite;
                        hSprite9 = new HSprite(this.atlas, noBloodSpriteName, var526, null);
                        if (null != null) {
                            null.addChild(hSprite9);
                        }
                        var pivot10: SpritePivot;
                        pivot10 = hSprite9.pivot;
                        pivot10.centerFactorX = 0.0;
                        pivot10.centerFactorY = 0.0;
                        pivot10.usingFactor = true;
                        pivot10.isUndefined = false;
                        if (null != null) {
                            hSprite9.smooth = null;
                        }
                        this.sprite = hSprite9;
                    } else {
                        var var535: Null<Int>;
                        var535 = randFrame;
                        if (var535 == null) {
                            var535 = 0;
                        }
                        var hSprite10: HSprite;
                        hSprite10 = new HSprite(this.atlas, this.spriteName, var535, null);
                        if (null != null) {
                            null.addChild(hSprite10);
                        }
                        var pivot11: SpritePivot;
                        pivot11 = hSprite10.pivot;
                        pivot11.centerFactorX = 0.0;
                        pivot11.centerFactorY = 0.0;
                        pivot11.usingFactor = true;
                        pivot11.isUndefined = false;
                        if (null != null) {
                            hSprite10.smooth = null;
                        }
                        this.sprite = hSprite10;
                    }
                    (cast this.sprite.addShader(new Reflected((casePosY + 1) * 24)) : Reflected);
                default:
                    atlas4 = this.atlas;
                    spriteName3 = this.spriteName;
                    if (spriteName3 == null || 0 < 0 || !atlas4.groups.exists(spriteName3) || (atlas4.groups.get(spriteName3) : LibGroup).frames.length <= 0) {
                        throw "Unknown group " + spriteName3;
                    }
                    if (spriteName3 == null) {
                        var164 = atlas4.currentGroup;
                    } else {
                        var164 = atlas4.groups.get(spriteName3);
                    }
                    randFrame = (null == null ? Std.random : null)(var164.frames.length);
                    if (shouldUseNoBlood) {
                        var atlas5: SpriteLib;
                        atlas5 = this.atlas;
                        if (noBloodSpriteName != null && randFrame >= 0 && atlas5.groups.exists(noBloodSpriteName)) {
                            var get3: LibGroup;
                            get3 = atlas5.groups.get(noBloodSpriteName);
                            var44 = randFrame < get3.frames.length && get3.frames[randFrame] != null;
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                    if (var44) {
                        var var180: Null<Int>;
                        var180 = randFrame;
                        if (var180 == null) {
                            var180 = 0;
                        }
                        var hSprite3: HSprite;
                        hSprite3 = new HSprite(this.atlas, noBloodSpriteName, var180, null);
                        if (null != null) {
                            null.addChild(hSprite3);
                        }
                        var pivot4: SpritePivot;
                        pivot4 = hSprite3.pivot;
                        pivot4.centerFactorX = 0.0;
                        pivot4.centerFactorY = 0.0;
                        pivot4.usingFactor = true;
                        pivot4.isUndefined = false;
                        if (null != null) {
                            hSprite3.smooth = null;
                        }
                        this.sprite = hSprite3;
                    } else {
                        var var189: Null<Int>;
                        var189 = randFrame;
                        if (var189 == null) {
                            var189 = 0;
                        }
                        var hSprite4: HSprite;
                        hSprite4 = new HSprite(this.atlas, this.spriteName, var189, null);
                        if (null != null) {
                            null.addChild(hSprite4);
                        }
                        var pivot5: SpritePivot;
                        pivot5 = hSprite4.pivot;
                        pivot5.centerFactorX = 0.0;
                        pivot5.centerFactorY = 0.0;
                        pivot5.usingFactor = true;
                        pivot5.isUndefined = false;
                        if (null != null) {
                            hSprite4.smooth = null;
                        }
                        this.sprite = hSprite4;
                    }
            }
        }
        var mLayerId: String = m.layerId;
        var var550: Int;
        if (mLayerId == null) {
            var550 = Const.DP_ROOM_MAIN_BACK;
        } else {
            var550 = switch (mLayerId) {
                case "BackgroundFar": Const.DP_BACKGROUND;
                case "BackgroundNear": Const.DP_BACKGROUND;
                case "MainAction": Const.DP_ROOM_MAIN_BACK;
                case "MainBack": Const.DP_ROOM_BACK;
                case "MainBackProps": Const.DP_ROOM_BACK_DECO;
                case "MainBackWalls": Const.DP_ROOM_WALLS;
                case "MainFrontWalls": Const.DP_FOREGROUND;
                case "MainFrontWallsFX": Const.DP_FOREGROUND_FX;
                case "MainProps": Const.DP_ROOM_MAIN_BACK;
                default: Const.DP_ROOM_MAIN_BACK;
            }
        }
        this.layer = var550;
        lDisp.level.scroller.addChildAt(this.sprite, this.layer);
        var sprite2: HSprite = this.sprite;
        sprite2.posChanged = true;
        sprite2.scaleX = cast(dir, Int);
        if (this.room.flags.value & 4 != 0) {
            var offset2: String = this.offset;
            var var651: String = switch (offset2) {
                case "BottomLeft": "BottomRight";
                case "BottomRight": "BottomLeft";
                case "TopLeft": "TopRight";
                case "TopRight": "TopLeft";
                default: this.offset;
            }
            this.offset = var651;
        }
        this.cx = casePosX;
        this.cy = casePosY;
        var54 = casePosX + m.xr;
        this.updatePosition(var54, casePosY + m.yr);
        var allowAlpha: Bool = false;
        if (m.blendMode != null) {
            var createEnum2: h2d.BlendMode = Type.createEnum(h2d.BlendMode, m.blendMode, null);
            this.sprite.blendMode = createEnum2;
            if (this.sprite.blendMode != h2d.BlendMode.None) {
                allowAlpha = true;
            }
        }
        if (m.color != null) {
            this.colorizeSprite();
        }
        if (m.rotation != null && m.rotation.length > 0) {
            var doParse4: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(m.rotation)).doParse());
            var ang: Float;
            if (doParse4 == null) {
                ang = 0.0;
            } else {
                var typeof4: Type.ValueType;
                typeof4 = Type.typeof(doParse4);
                switch (typeof4) {
                    case TInt, TFloat:
                        ang = cast(doParse4, Float);
                    case TBool:
                        ang = (cast(doParse4, Bool) == true ? 1.0 : 0.0);
                    case TClass(var678):
                        if (var678 != hl.types.ArrayBase) {
                            if (var678 != String) {
                                ang = 0.0;
                            } else {
                                var var799: String;
                                if (doParse4 == null) {
                                    var799 = null;
                                } else {
                                    var799 = Std.string(doParse4);
                                }
                                ang = cast(Std.parseInt("0x" + var799.substr(1, 999)), Int);
                            }
                        } else {
                            var var682: Array<Float>;
                            var682 = doParse4;
                            if (var682.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var695: Float;
                                    var695 = var682[0];
                                    var var704: Float;
                                    if (null == null) {
                                        var704 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var709: Float;
                                        var709 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var709;
                                        var704 = 0.9 + ((Std.int(var709) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var722: Float;
                                    var722 = var695 * var704;
                                    var var738: Float;
                                    if (Type.typeof(var682[0]) == Type.ValueType.TInt) {
                                        var738 = Std.int((var722 > 0.0 ? var722 + 0.5 : (var722 < 0.0 ? var722 - 0.5 : 0.0)));
                                    } else {
                                        var738 = var722;
                                    }
                                    ang = var738;
                                } else {
                                    ang = var682[0];
                                }
                            } else {
                                if (false) {
                                    ang = (var682[0] + var682[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var756: Float;
                                        var756 = var682[0];
                                        ang = var756 + Math.random() * (var682[1] - var756);
                                    } else {
                                        var var772: Float;
                                        var772 = var682[0];
                                        var var780: Float;
                                        var780 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var780;
                                        ang = var772 + ((Std.int(var780) & 1073741823) : Int) % 10007 / 10007.0 * (var682[1] - var772);
                                    }
                                }
                            }
                        }
                    default:
                        ang = 0.0;
                }
            }
            var sprite3: HSprite = this.sprite;
            sprite3.posChanged = true;
            sprite3.rotation = ang * 0.017453292519943295;
        }
        if (this.sprite.lib.pages.length > 1) {
            this.sprite.onPageChange = this.onSprPageChange;
        }
        lDisp.applyLayerConf(this.sprite, m.layerId, allowAlpha, ratio);
        this.addNormalMap();
    }

    public function onSprPageChange(): Void {
        if (this.sprite != null && this.sprite.frameData != null && this.sprite.lib != null) {
            var curPage: Int = this.sprite.frameData.page;
            var normalMapShader: NormalMap = (cast this.sprite.getShader(NormalMap) : NormalMap);
            if (normalMapShader == null) {
                normalMapShader.texture__ = this.sprite.lib.getNormalMapFromSprite(this.sprite);
            }
        }
    }

    public function getAtlas(): SpriteLib {
        var atlas: SpriteLib;
        if (this.customAtlas != null) {
            atlas = Assets.lib.get("atlas/" + this.customAtlas + ".atlas");
        } else {
            atlas = this.lDisp.level.slib;
        }
        if (this.spriteName != null && 0 >= 0 && atlas.groups.exists(this.spriteName) && (atlas.groups.get(this.spriteName) : LibGroup).frames.length > 0) {
            return atlas;
        }
        atlas = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        var var34: Bool;
        if (atlas != null) {
            var spriteName2: String = this.spriteName;
            var34 = spriteName2 != null && 0 >= 0 && atlas.groups.exists(spriteName2) && (atlas.groups.get(spriteName2) : LibGroup).frames.length > 0;
        } else {
            var34 = false;
        }
        return (var34 ? atlas : null);
    }

    public function colorizeSprite(): Void {
        var sprite2: HSprite = this.sprite;
        var parseInt2: Int = cast(Std.parseInt("0x" + this.m.color.substr(1, 999)), Int);
        var color2: h3d.Vector = sprite2.color;
        var var11: Null<Float> = 1.0;
        if (var11 == null) {
            var11 = 1.0;
        }
        var var25: Int = Std.int(cast(var11, Float) * 255.0) << 24 | parseInt2;
        color2.x = (var25 >> 16 & 255) / 255.0;
        color2.y = (var25 >> 8 & 255) / 255.0;
        color2.z = (var25 & 255) / 255.0;
        color2.w = (var25 >>> 24) / 255.0;
    }

    public function addNormalMap(): Void {
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this.lDisp.level.lDisp.getLayerConf(this.m.layerId);
        if (cfg == null || cfg.lightType == 0) {
            return;
        }
        var normalMapTexture: h3d.mat.Texture = this.atlas.getNormalMapFromSprite(this.sprite);
        if (normalMapTexture != null) {
            this.sprite.addOrUpdateNormalMapTexture(normalMapTexture);
        }
    }

    public function dispose(): Void {
        if (this.sprite != null) {
            var sprite2: HSprite = this.sprite;
            if (sprite2 != null && sprite2.parent != null) {
                sprite2.parent.removeChild(sprite2);
            }
        }
    }

    public function updatePosition(x: Float, y: Float): Void {
        var pixelPosX: Float = x * 24.0;
        var pixelPosY: Float = y * 24.0;
        var mPixelHei: Int = this.m.height * 24;
        var mPixelWid: Int = this.m.width * 24;
        var sprPixelWid: Int = this.sprite.frameData.realWid;
        var sprPixelHei: Int = this.sprite.frameData.realHei;
        var spritePivot: SpritePivot = this.sprite.pivot;
        spritePivot.centerFactorX = 0.5;
        spritePivot.centerFactorY = 0.5;
        spritePivot.usingFactor = true;
        spritePivot.isUndefined = false;
        var offset2: String = this.offset;
        switch (offset2) {
            case "Bottom":
                pixelPosX += Std.int(mPixelWid / 2);
                pixelPosY += mPixelHei - Std.int(sprPixelHei / 2);
            case "BottomLeft":
                pixelPosX += Std.int(sprPixelWid / 2);
                pixelPosY += mPixelHei - Std.int(sprPixelHei / 2);
            case "BottomRight":
                pixelPosX += mPixelWid - Std.int(sprPixelWid / 2);
                pixelPosY += mPixelHei - Std.int(sprPixelHei / 2);
            case "Center":
                pixelPosX += Std.int(mPixelWid / 2);
                pixelPosY += Std.int(mPixelHei / 2);
            case "Top":
                pixelPosX += Std.int(mPixelWid / 2);
                pixelPosY += Std.int(sprPixelHei / 2);
            case "TopLeft":
                pixelPosX += Std.int(sprPixelWid / 2);
                pixelPosY += Std.int(sprPixelHei / 2);
            case "TopRight":
                pixelPosX += mPixelWid - Std.int(sprPixelWid / 2);
                pixelPosY += Std.int(sprPixelHei / 2);
        }
        var sprite2: HSprite = this.sprite;
        sprite2.posChanged = true;
        sprite2.x = pixelPosX;
        var sprite3: HSprite = this.sprite;
        sprite3.posChanged = true;
        sprite3.y = pixelPosY;
    }
}
