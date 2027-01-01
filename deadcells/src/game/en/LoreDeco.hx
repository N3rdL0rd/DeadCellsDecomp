// This file has been completely decompiled.
package en;

import level.LevelDisp;
import level.LevelTypes.Marker;
import level.Room;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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

    public function new(lDisp: LevelDisp, m: Marker, casePosX: Int, casePosY: Int, xr: Float, yr: Float, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = true) {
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
        if (mPlayMode == null) {
            var atlas3: SpriteLib = this.atlas;
            var spriteName2: String = this.spriteName;
            var randomFrame:Int -> Int = null;
            var firstFrame = 0;
            if (spriteName2 == null || firstFrame < 0 || !atlas3.groups.exists(spriteName2) || (atlas3.groups.get(spriteName2) : LibGroup) .frames.length <= firstFrame) {
                throw "Unknown group " + spriteName2;
            }
            var currentGroup: LibGroup = (spriteName2 == null ? atlas3.currentGroup : atlas3.groups.get(spriteName2));
            var randFrame = (randomFrame == null ? Std.random : randomFrame)(currentGroup.frames.length);
            var flag:Bool;
            if (shouldUseNoBlood) {
                var atlas2: SpriteLib = this.atlas;
                if (noBloodSpriteName == null || randFrame < 0 || !atlas2.groups.exists(noBloodSpriteName)) {
                    flag = false;
                } else {
                    var group: LibGroup = atlas2.groups.get(noBloodSpriteName);
                    var numFrames = group.frames.length;
                    flag = randFrame < numFrames && group.frames[randFrame] != null;
                }
            } else {
                flag = false;
            }
            if (flag) {
                var hSprite: HSprite = this.atlas.h_get(noBloodSpriteName, randFrame);
                this.sprite = hSprite;
            } else {
                var hSprite2: HSprite = this.atlas.h_get(this.spriteName, randFrame);
                this.sprite = hSprite2;
            }
        } else {
            switch (mPlayMode) {
                case "frame":
                    var doParse2: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(m.playSpeed)).doParse());
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    var doParse:Float;
                    if (doParse2 == null) {
                        doParse = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(doParse2);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                doParse = cast(doParse2, Float);
                            case TBool:
                                doParse = (cast(doParse2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float> = doParse2;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        doParse = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        doParse = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        doParse = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            doParse = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            doParse = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                doParse = cast(Std.parseInt("0x" + (doParse2 == null ? null : Std.string(doParse2)).substr(1, 999)), Int);
                            default:
                                doParse = 0.0;
                        }
                    }
                    var frame = Std.int(doParse);
                    var flag2: Bool;
                    if (shouldUseNoBlood) {
                        var atlas6: SpriteLib = this.atlas;
                        if (noBloodSpriteName == null || frame < 0 || !atlas6.groups.exists(noBloodSpriteName)) {
                            flag2 = false;
                        } else {
                            var group: LibGroup = atlas6.groups.get(noBloodSpriteName);
                            var numFrames = group.frames.length;
                            flag2 = frame < numFrames && group.frames[frame] != null;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var hSprite5: HSprite = this.atlas.h_get(noBloodSpriteName, frame);
                        this.sprite = hSprite5;
                    } else {
                        var hSprite6: HSprite = this.atlas.h_get(this.spriteName, frame);
                        this.sprite = hSprite6;
                    }
                case "loop":
                    var flag:Bool;
                    if (shouldUseNoBlood) {
                        var atlas7: SpriteLib = this.atlas;
                        if (noBloodSpriteName == null || !atlas7.groups.exists(noBloodSpriteName)) {
                            flag = false;
                        } else {
                            var group: LibGroup = atlas7.groups.get(noBloodSpriteName);
                            flag = group.frames.length > 0 && group.frames[0] != null;
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var hSprite7: HSprite = this.atlas.h_get(noBloodSpriteName);
                        hSprite7.get_anim().play(noBloodSpriteName, 99999, null);
                        this.sprite = hSprite7;
                    } else {
                        var spriteName4: String = this.spriteName;
                        var hSprite8: HSprite = this.atlas.h_get(spriteName4);
                        hSprite8.get_anim().play(spriteName4, 99999, null);
                        this.sprite = hSprite8;
                    }
                    if (m.playSpeed != null && m.playSpeed.length > 0) {
                        var anim: AnimManager = this.sprite.get_anim();
                        var doParse3: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(m.playSpeed)).doParse());
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        var doParse:Float;
                        if (doParse3 == null) {
                            doParse = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(doParse3);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    doParse = cast(doParse3, Float);
                                case TBool:
                                    doParse = (cast(doParse3, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float> = doParse3;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            doParse = trR1_var15[0];
                                        } else {
                                            var trR1_var41: Float = trR1_var15[0];
                                            var trR1_var19: Float;
                                            if (trR1_var2 == null) {
                                                trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var51;
                                                trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var trR1_var63: Float = trR1_var41 * trR1_var19;
                                            doParse = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            doParse = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                doParse = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                doParse = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    doParse = cast(Std.parseInt("0x" + (doParse3 == null ? null : Std.string(doParse3)).substr(1, 999)), Int);
                                default:
                                    doParse = 0.0;
                            }
                        }
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = doParse;
                        }
                    }
                case "reflected":
                    var atlas8: SpriteLib = this.atlas;
                    var spriteName5: String = this.spriteName;
                    var randomFrame:Int -> Int = null;
                    var firstFrame = 0;
                    if (spriteName5 == null || firstFrame < 0 || !atlas8.groups.exists(spriteName5) || (atlas8.groups.get(spriteName5) : LibGroup) .frames.length <= firstFrame) {
                        throw "Unknown group " + spriteName5;
                    }
                    var currentGroup2: LibGroup;
                    if (spriteName5 == null) {
                        currentGroup2 = atlas8.currentGroup;
                    } else {
                        currentGroup2 = atlas8.groups.get(spriteName5);
                    }
                    var randFrame = (randomFrame == null ? Std.random : randomFrame)(currentGroup2.frames.length);
                    var flag:Bool;
                    if (shouldUseNoBlood) {
                        var atlas9: SpriteLib = this.atlas;
                        if (noBloodSpriteName == null || randFrame < 0 || !atlas9.groups.exists(noBloodSpriteName)) {
                            flag = false;
                        } else {
                            var group: LibGroup = atlas9.groups.get(noBloodSpriteName);
                            var numFrames = group.frames.length;
                            flag = randFrame < numFrames && group.frames[randFrame] != null;
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var hSprite9: HSprite = this.atlas.h_get(noBloodSpriteName, randFrame);
                        this.sprite = hSprite9;
                    } else {
                        var hSprite10: HSprite = this.atlas.h_get(this.spriteName, randFrame);
                        this.sprite = hSprite10;
                    }
                    (cast this.sprite.addShader(new Reflected((casePosY + 1) * 24)) : Reflected);
                default:
                    var atlas4: SpriteLib = this.atlas;
                    var spriteName3: String = this.spriteName;
                    var randomFrame:Int -> Int = null;
                    var firstFrame = 0;
                    if (spriteName3 == null || firstFrame < 0 || !atlas4.groups.exists(spriteName3) || (atlas4.groups.get(spriteName3) : LibGroup) .frames.length <= firstFrame) {
                        throw "Unknown group " + spriteName3;
                    }
                    var currentGroup3: LibGroup;
                    if (spriteName3 == null) {
                        currentGroup3 = atlas4.currentGroup;
                    } else {
                        currentGroup3 = atlas4.groups.get(spriteName3);
                    }
                    var randFrame = (randomFrame == null ? Std.random : randomFrame)(currentGroup3.frames.length);
                    var flag:Bool;
                    if (shouldUseNoBlood) {
                        var atlas5: SpriteLib = this.atlas;
                        if (noBloodSpriteName == null || randFrame < 0 || !atlas5.groups.exists(noBloodSpriteName)) {
                            flag = false;
                        } else {
                            var group: LibGroup = atlas5.groups.get(noBloodSpriteName);
                            var numFrames = group.frames.length;
                            flag = randFrame < numFrames && group.frames[randFrame] != null;
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var hSprite3: HSprite = this.atlas.h_get(noBloodSpriteName, randFrame);
                        this.sprite = hSprite3;
                    } else {
                        var hSprite4: HSprite = this.atlas.h_get(this.spriteName, randFrame);
                        this.sprite = hSprite4;
                    }
            }
        }
        var mLayerId: String = m.layerId;
        var dpRoomMainBack: Int;
        if (mLayerId == null) {
            dpRoomMainBack = Const.DP_ROOM_MAIN_BACK;
        } else {
            dpRoomMainBack = switch (mLayerId) {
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
        this.layer = dpRoomMainBack;
        lDisp.level.scroller.addChildAt(this.sprite, this.layer);
        var sprite2: HSprite = this.sprite;
        sprite2.scaleX = cast(dir, Int);
        if (this.room.flags.toInt() & 4 != 0) {
            var offset: String = this.offset;
            var offset3: String = switch (offset) {
                case "BottomLeft": "BottomRight";
                case "BottomRight": "BottomLeft";
                case "TopLeft": "TopRight";
                case "TopRight": "TopLeft";
                default: this.offset;
            }
            this.offset = offset3;
        }
        this.cx = casePosX;
        this.cy = casePosY;
        this.updatePosition(casePosX + m.xr, casePosY + m.yr);
        var allowAlpha: Bool = false;
        if (m.blendMode != null) {
            var createEnum: h2d.BlendMode = Type.createEnum(h2d.BlendMode, m.blendMode, null);
            this.sprite.blendMode = createEnum;
            if (this.sprite.blendMode != h2d.BlendMode.None) {
                allowAlpha = true;
            }
        }
        if (m.color != null) {
            this.colorizeSprite();
        }
        if (m.rotation != null && m.rotation.length > 0) {
            var doParse4: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(m.rotation)).doParse());
            var trR2_var2: libs.Rand = null;
            var trR2_var3: Bool = false;
            var ang: Float;
            if (doParse4 == null) {
                ang = 0.0;
            } else {
                var trR2_typeof2: Type.ValueType = Type.typeof(doParse4);
                switch (trR2_typeof2) {
                    case TInt, TFloat:
                        ang = cast(doParse4, Float);
                    case TBool:
                        ang = (cast(doParse4, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var trR2_var15: Array<Float> = doParse4;
                        if (trR2_var15.length == 1) {
                            if (trR2_var3 || Cdb.NO_RANDOM) {
                                ang = trR2_var15[0];
                            } else {
                                var trR2_var41: Float = trR2_var15[0];
                                var trR2_var19: Float;
                                if (trR2_var2 == null) {
                                    trR2_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var trR2_var51: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                    trR2_var2.seed = trR2_var51;
                                    trR2_var19 = 0.9 + ((Std.int(trR2_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var trR2_var63: Float = trR2_var41 * trR2_var19;
                                ang = (Type.typeof(trR2_var15[0]) == Type.ValueType.TInt ? Std.int((trR2_var63 > 0.0 ? trR2_var63 + 0.5 : (trR2_var63 < 0.0 ? trR2_var63 - 0.5 : 0.0))) : trR2_var63);
                            }
                        } else {
                            if (trR2_var3) {
                                ang = (trR2_var15[0] + trR2_var15[1]) * 0.5;
                            } else {
                                if (trR2_var2 == null) {
                                    var trR2_var94: Float = trR2_var15[0];
                                    var trR2_var100: Float = trR2_var15[1];
                                    ang = trR2_var94 + Math.random() * (trR2_var100 - trR2_var94);
                                } else {
                                    var trR2_var110: Float = trR2_var15[0];
                                    var trR2_var118: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                    trR2_var2.seed = trR2_var118;
                                    ang = trR2_var110 + ((Std.int(trR2_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR2_var15[1] - trR2_var110);
                                }
                            }
                        }
                    case TClass(String):
                        ang = cast(Std.parseInt("0x" + (doParse4 == null ? null : Std.string(doParse4)).substr(1, 999)), Int);
                    default:
                        ang = 0.0;
                }
            }
            var sprite3: HSprite = this.sprite;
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
                normalMapShader.texture = this.sprite.lib.getNormalMapFromSprite(this.sprite);
            }
        }
    }

    public function getAtlas(): SpriteLib {
        var atlas: SpriteLib = (this.customAtlas != null ? Assets.lib.get("atlas/" + this.customAtlas + ".atlas") : this.lDisp.level.slib);
        var spriteName2: String = this.spriteName;
        var zero: Int = 0;
        if (spriteName2 != null && zero >= 0 && atlas.groups.exists(spriteName2) && (atlas.groups.get(spriteName2) : LibGroup).frames.length > zero) {
            return atlas;
        }
        atlas = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        var flag: Bool;
        if (atlas != null) {
            var spriteName3: String = this.spriteName;
            flag = spriteName3 != null && zero >= 0 && atlas.groups.exists(spriteName3) && (atlas.groups.get(spriteName3) : LibGroup).frames.length > zero;
        } else {
            flag = false;
        }
        return (flag ? atlas : null);
    }

    public function colorizeSprite(): Void {
        var sprite: HSprite = this.sprite;
        var parseInt: Int = cast(Std.parseInt("0x" + this.m.color.substr(1, 999)), Int);
        var color: h3d.Vector = sprite.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color2: Int = Std.int(cast(value, Float) * 255.0) << 24 | parseInt;
        color.x = (color2 >> 16 & 255) / 255.0;
        color.y = (color2 >> 8 & 255) / 255.0;
        color.z = (color2 & 255) / 255.0;
        color.w = (color2 >>> 24) / 255.0;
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
            var sprite: HSprite = this.sprite;
            if (sprite != null && sprite.parent != null) {
                sprite.parent.removeChild(sprite);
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
        var offset: String = this.offset;
        switch (offset) {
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
        sprite2.x = pixelPosX;
        var sprite3: HSprite = this.sprite;
        sprite3.y = pixelPosY;
    }
}
