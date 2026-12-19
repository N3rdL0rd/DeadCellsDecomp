// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class TriggeredPF extends en.LevelTrap {
    public static var __eclids: Array<Int> = [4391, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.TriggeredPF);

    public var triggerTime: Float;
    public var isOpen: Bool;
    public var leftEdge: Bool;
    public var rightEdge: Bool;
    public var triggerId: String;
    public var sprOffsetY: Float;
    public var tIdle: String;
    public var tDown: String;
    public var tUp: String;

    public function new(h: pr.Level, cx: Int, cy: Int, leftEdge: Bool, rightEdge: Bool, isOpen: Null<Bool> = false) {
        super(h, cx, cy);
        this.isOpen = cast(isOpen, Bool);
        this.leftEdge = leftEdge;
        this.rightEdge = rightEdge;
        this.triggerId = null;
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        this.triggerTime = 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var doColorize: Bool;
        if (this._level.map.biome.id == "PurpleGarden") {
            this.tIdle = "DLCPurple/unstablePlatformSmallPurpleUp";
            this.tDown = "DLCPurple/unstablePlatformSmallPurpleDown";
            this.tUp = "DLCPurple/unstablePlatformSmallPurpleUp";
            doColorize = false;
        } else {
            this.tIdle = "unstablePlatform";
            this.tDown = "unstablePlatformDown";
            this.tUp = "unstablePlatformUp";
            doColorize = true;
        }
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            super.initSprite(Assets.gameElements, this.tIdle, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
            if (doColorize) {
                var sprColor: h3d.Vector;
                sprColor = this.spr.color;
                var var45: Null<Float>;
                var45 = 1.0;
                if (var45 == null) {
                    var45 = 1.0;
                }
                var var53: Int;
                var53 = Std.int(cast(var45, Float) * 255.0) << 24 | 14712863;
                sprColor.x = (var53 >> 16 & 255) / 255.0;
                sprColor.y = (var53 >> 8 & 255) / 255.0;
                sprColor.z = (var53 & 255) / 255.0;
                sprColor.w = (var53 >>> 24) / 255.0;
            }
        } else {
            var tname: String = "unstablePlatformAlt";
            if (this.leftEdge && this.rightEdge) {
                tname = tname + "Solo";
            } else {
                if (this.leftEdge) {
                    tname = tname + "_L";
                } else {
                    if (this.rightEdge) {
                        tname = tname + "_R";
                    }
                }
            }
            super.initSprite(Assets.gameElements, tname, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
        }
        this.sprOffsetY = 0.0;
        if (this.isOpen) {
            this.openGfx();
        }
    }

    public function openGfx(): Void {
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            this.spr.get_anim().play(this.tDown, null, null);
        } else {
            this.visible = false;
            this._level.fx.breakGround(this.cx, this.cy, 1, 1);
        }
    }

    public function closeGfx(): Void {
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            this.spr.get_anim().play(this.tUp, null, null).onEnd(function() {
        var pivot2: SpritePivot;
        var var49: LibGroup;
        var var51: LibGroup;
        var var54: FrameData;
        var arg0Spr: HSprite = this.spr;
        var arg0TIdle: String = this.tIdle;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (arg0TIdle == null) {
                arg0Spr.groupName = null;
                arg0Spr.group = null;
                arg0Spr.frameData = null;
            }
            if (arg0Spr.allocated && arg0Spr.lib != null) {
                arg0Spr.lib.removeChild(arg0Spr);
            }
            arg0Spr.lib = null;
            if (arg0Spr.allocated) {
                arg0Spr.lib.addChild(arg0Spr);
            }
            if (arg0Spr.pivot.isUndefined) {
                pivot2 = arg0Spr.pivot;
                pivot2.centerFactorX = arg0Spr.lib.defaultCenterX;
                pivot2.centerFactorY = arg0Spr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (arg0TIdle != null && arg0TIdle != arg0Spr.groupName) {
            arg0Spr.groupName = arg0TIdle;
        }
        if (!arg0Spr.destroyed && arg0Spr.lib != null && arg0Spr.groupName != null) {
            var lib3: SpriteLib = arg0Spr.lib;
            var groupName2: String = arg0Spr.groupName;
            if (groupName2 == null) {
                var49 = lib3.currentGroup;
            } else {
                var49 = lib3.groups.get(groupName2);
            }
            arg0Spr.group = var49;
            var lib2: SpriteLib = arg0Spr.lib;
            var groupName3: String = arg0Spr.groupName;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            if (var51 == null) {
                var54 = null;
            } else {
                var54 = var51.frames[0];
            }
            arg0Spr.frameData = var54;
            if (arg0Spr.frameData == null) {
                throw 'Unknown frame: ${arg0Spr.groupName}(${0})';
            }
            if (arg0Spr.rawTile == null) {
                arg0Spr.rawTile = arg0Spr.lib.pages[arg0Spr.frameData.page].clone();
            } else {
                arg0Spr.rawTile.setTexture(arg0Spr.lib.pages[arg0Spr.frameData.page].innerTex);
            }
            if (arg0Spr.lastPage != arg0Spr.frameData.page && arg0Spr.onPageChange != null) {
                arg0Spr.onPageChange();
            }
            arg0Spr.lastPage = arg0Spr.frameData.page;
            arg0Spr.setFrame(0);
        } else {
            arg0Spr.setEmptyTexture();
        }
    });
        } else {
            this.sprOffsetY = (6 + Std.random(7)) * (Std.random(2) * 2 - 1);
            var tw2: Tweenie = this.tw;
            var var18: (Void -> Dynamic) = () -> this.sprOffsetY;
            var var19: (Void -> Float);
            if (var18 == null) {
                var19 = null;
            } else {
                var19 = () -> cast(var18(), Float);
            }
            var var20: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
            var var21: ((Float) -> Void);
            var21 = var20;
            var _tween: Tween = tw2.create_(var19, var21, null, 0.0, TType.TElasticEnd, 250.0);
            var tw3: Tweenie = this.tw;
            var var47: (Void -> Dynamic) = () -> this.spr.alpha;
            var var48: (Void -> Float);
            if (var47 == null) {
                var48 = null;
            } else {
                var48 = () -> cast(var47(), Float);
            }
            var var49: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
            var var50: ((Float) -> Void);
            var50 = var49;
            _tween = Tweenie.inlineL357(tw3, var48, var50, cast 0, 1.0, 200.0);
            this.visible = true;
        }
    }

    public override function init(): Void {
        super.init();
        this.setCollisionState(!this.isOpen);
    }

    public function setCollisionState(closed: Bool): Void {
        var var2: LevelMap;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var c: Int = var2.collisions[this.cx + this.cy * var2.wid];
        c = c | 4;
        c = c | 32;
        c = c | 8;
        c = (closed ? c | 2 : c & -3);
        c = (closed ? c | 1 : c & -2);
        var var6: LevelMap;
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.map;
        }
        var6.collisions[this.cx + this.cy * var6.wid] = c;
        if (this.leftEdge || this.rightEdge) {
            if (this.leftEdge) {
                var var43: LevelMap;
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                var43.addSpot(15, this.cx - 1, this.cy);
                if (closed) {
                    var var51: LevelMap;
                    if (this._level == null) {
                        var51 = null;
                    } else {
                        var51 = this._level.map;
                    }
                    var51.removeSpot(21, this.cx - 1, this.cy);
                } else {
                    var var59: LevelMap;
                    if (this._level == null) {
                        var59 = null;
                    } else {
                        var59 = this._level.map;
                    }
                    var59.addSpot(21, this.cx - 1, this.cy);
                }
            }
            if (this.rightEdge) {
                var var70: LevelMap;
                if (this._level == null) {
                    var70 = null;
                } else {
                    var70 = this._level.map;
                }
                var70.addSpot(14, this.cx + 1, this.cy);
                if (closed) {
                    var var80: LevelMap;
                    if (this._level == null) {
                        var80 = null;
                    } else {
                        var80 = this._level.map;
                    }
                    var80.removeSpot(21, this.cx + 1, this.cy);
                } else {
                    var var88: LevelMap;
                    if (this._level == null) {
                        var88 = null;
                    } else {
                        var88 = this._level.map;
                    }
                    var88.addSpot(21, this.cx + 1, this.cy);
                }
            }
            if (this.leftEdge) {
                var var99: LevelMap;
                if (this._level == null) {
                    var99 = null;
                } else {
                    var99 = this._level.map;
                }
                var99.addSpot(15, this.cx - 1, this.cy + 1);
                if (closed) {
                    var var111: LevelMap;
                    if (this._level == null) {
                        var111 = null;
                    } else {
                        var111 = this._level.map;
                    }
                    var111.removeSpot(21, this.cx - 1, this.cy + 1);
                } else {
                    var var120: LevelMap;
                    if (this._level == null) {
                        var120 = null;
                    } else {
                        var120 = this._level.map;
                    }
                    var120.addSpot(21, this.cx - 1, this.cy + 1);
                }
            }
            if (this.rightEdge) {
                var var133: LevelMap;
                if (this._level == null) {
                    var133 = null;
                } else {
                    var133 = this._level.map;
                }
                var133.addSpot(14, this.cx + 1, this.cy + 1);
                if (closed) {
                    var var145: LevelMap;
                    if (this._level == null) {
                        var145 = null;
                    } else {
                        var145 = this._level.map;
                    }
                    var145.removeSpot(21, this.cx + 1, this.cy + 1);
                } else {
                    var var155: LevelMap;
                    if (this._level == null) {
                        var155 = null;
                    } else {
                        var155 = this._level.map;
                    }
                    var155.addSpot(21, this.cx + 1, this.cy + 1);
                }
            }
            if (this.leftEdge) {
                var var168: LevelMap;
                if (this._level == null) {
                    var168 = null;
                } else {
                    var168 = this._level.map;
                }
                var168.addSpot(15, this.cx - 1, this.cy + 2);
                if (closed) {
                    var var180: LevelMap;
                    if (this._level == null) {
                        var180 = null;
                    } else {
                        var180 = this._level.map;
                    }
                    var180.removeSpot(21, this.cx - 1, this.cy + 2);
                } else {
                    var var190: LevelMap;
                    if (this._level == null) {
                        var190 = null;
                    } else {
                        var190 = this._level.map;
                    }
                    var190.addSpot(21, this.cx - 1, this.cy + 2);
                }
            }
            if (this.rightEdge) {
                var var203: LevelMap;
                if (this._level == null) {
                    var203 = null;
                } else {
                    var203 = this._level.map;
                }
                var203.addSpot(14, this.cx + 1, this.cy + 2);
                if (closed) {
                    var var215: LevelMap;
                    if (this._level == null) {
                        var215 = null;
                    } else {
                        var215 = this._level.map;
                    }
                    var215.removeSpot(21, this.cx + 1, this.cy + 2);
                } else {
                    var var225: LevelMap;
                    if (this._level == null) {
                        var225 = null;
                    } else {
                        var225 = this._level.map;
                    }
                    var225.addSpot(21, this.cx + 1, this.cy + 2);
                }
            }
        }
    }

    public function open(): Void {
        if (this.isOpen) {
            return;
        }
        this.isOpen = true;
        this.openGfx();
        this.setCollisionState(false);
        var var4: Null<Int> = -1;
        if (var4 == null) {
            var4 = 0;
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy + cast(var4, Int)));
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventAt((cast loader.loadCache("sfx/hero/step_trap.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.3, null, null);
        } else {
            var la2: level.LevelAudio = this._level.lAudio;
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            la2.playEventAt((cast loader2.loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        }
    }

    public function close(): Void {
        if (!this.isOpen) {
            return;
        }
        this.isOpen = false;
        this.closeGfx();
        this.setCollisionState(true);
        var var4: Null<Int> = -1;
        if (var4 == null) {
            var4 = 0;
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy + cast(var4, Int)));
    }

    public function toggle(): Bool {
        if (this.isOpen) {
            this.close();
        } else {
            this.open();
        }
        return this.isOpen;
    }

    public function setState(wantOpen: Bool): Void {
        if (wantOpen && !this.isOpen) {
            this.open();
        } else {
            if (!wantOpen && this.isOpen) {
                this.close();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= 24.0 + this.sprOffsetY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggeredPF.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.TriggeredPF.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var triggerTime2: Float = this.triggerTime;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), triggerTime2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, triggerTime2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var var35: Int = (this.isOpen ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out3.b);
        var pos2: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos2 + 1;
        b2[pos2] = var35;
        var var45: Int = (this.leftEdge ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var45;
        var var55: Int = (this.rightEdge ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var55;
        var triggerId2: String = this.triggerId;
        if (triggerId2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(triggerId2, null);
            var var75: Int = ofString2.length + 1;
            if (var75 >= 0 && var75 < 128) {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var75;
            } else {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out8.b);
                var pos7: Int;
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var75);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("triggerTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("leftEdge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("rightEdge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("triggerId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.TriggeredPF.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.triggerTime = float;
        this.isOpen = __ctx.input.get(__ctx.inPos++) != 0;
        this.leftEdge = __ctx.input.get(__ctx.inPos++) != 0;
        this.rightEdge = __ctx.input.get(__ctx.inPos++) != 0;
        var var38: Int = __ctx.input.get(__ctx.inPos++);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var10: String;
        if (var38 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var38 - 1, null);
            __ctx.inPos += var38 - 1;
        }
        this.triggerId = var10;
    }
}
