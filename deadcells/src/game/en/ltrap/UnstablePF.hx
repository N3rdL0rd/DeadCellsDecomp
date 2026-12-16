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
class UnstablePF extends en.LevelTrap {
    public static var __eclids: Array<Int> = [56619, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.UnstablePF);

    public var beforeOpenS: Float;
    public var openedDurationS: Float;
    public var ready: Bool;
    public var leftEdge: Bool;
    public var rightEdge: Bool;
    public var sprOffsetY: Float;
    public var mode: en.ltrap.UnstablePFMode;
    public var canRepop: Bool;
    public var tIdle: String;
    public var tDown: String;
    public var tUp: String;

    public function new(h: pr.Level, cx: Int, cy: Int, leftEdge: Bool, rightEdge: Bool) {
        this.canRepop = true;
        super(h, cx, cy);
        this.leftEdge = leftEdge;
        this.rightEdge = rightEdge;
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        this.beforeOpenS = (this._level.map.id == "DebugMat" ? 1.25 : 0.25);
        this.openedDurationS = 1.1;
        this.ready = true;
        this.mode = en.ltrap.UnstablePFMode.WoodenTrap;
    }

    public override function init(): Void {
        var biomeId: String = this._level.map.biome.id;
        switch (biomeId) {
            case "LighthouseBottom":
                this.mode = en.ltrap.UnstablePFMode.WoodenTrap;
                this.canRepop = true;
                this.beforeOpenS = 0.55;
            case "Throne":
                this.mode = en.ltrap.UnstablePFMode.Crystal;
            case "Tumulus":
                this.mode = en.ltrap.UnstablePFMode.Stones;
                this.canRepop = false;
                this.beforeOpenS = 0.55;
            default:
                this.mode = en.ltrap.UnstablePFMode.WoodenTrap;
                this.beforeOpenS = 0.25;
        }
        if (this._level.map.id == "DebugMat") {
            this.mode = en.ltrap.UnstablePFMode.Crystal;
            this.beforeOpenS = 1.25;
        }
        super.init();
        this.setCollisionState(true);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this._level.map.biome.id != "Astrolab") {
            this.tIdle = "unstablePlatform";
            this.tDown = "unstablePlatformDown";
            this.tUp = "unstablePlatformUp";
        } else {
            this.tIdle = "unstablePlatformAL";
            this.tDown = "unstablePlatformALDown";
            this.tUp = "unstablePlatformALUp";
        }
        var var7: Int = Type.enumIndex(this.mode);
        switch (var7) {
            case 0:
                super.initSprite(Assets.gameElements, this.tIdle, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
            case 1:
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
            case 2:
                super.initSprite(Assets.gameElements, "unstablePFTumulus", 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
        }
        this.sprOffsetY = 0.0;
    }

    public function openGfx(): Void {
        var var2: Int = Type.enumIndex(this.mode);
        switch (var2) {
            case 0:
                this.spr.get_anim().play(this.tDown, null, null);
                var audioRecv2 = this._level.lAudio;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playEventAt((cast loader2.loadCache("sfx/hero/step_trap.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            case 1:
                this._level.fx.breakGround(this.cx, this.cy, 1, 1);
                this.visible = false;
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEventAt((cast loader1.loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            case 2:
                this._level.fx.breakGround(this.cx, this.cy, 1, 1);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/inter/unstable_platform_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this._level.needReparsePlatforms(null);
        }
    }

    public function closeGfx(): Void {
        var var16: (Void -> Float);
        var var18: ((Float) -> Void);
        var var49: (Void -> Float);
        var var51: ((Float) -> Void);
        var var2: Int = Type.enumIndex(this.mode);
        switch (var2) {
            case 0:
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
            case 1:
                this.sprOffsetY = (8 + Std.random(17)) * (Std.random(2) * 2 - 1);
                var tw2: Tweenie = this.tw;
                var var15: (Void -> Dynamic) = () -> this.sprOffsetY;
                if (var15 == null) {
                    var16 = null;
                } else {
                    var16 = () -> cast(var15(), Float);
                }
                var var17: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
                var18 = var17;
                var _tween: Tween = tw2.create_(var16, var18, null, 0.0, TType.TElasticEnd, 300.0);
                var tw3: Tweenie = this.tw;
                var var48: (Void -> Dynamic) = () -> this.spr.alpha;
                if (var48 == null) {
                    var49 = null;
                } else {
                    var49 = () -> cast(var48(), Float);
                }
                var var50: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
                var51 = var50;
                _tween = Tweenie.inlineL357(tw3, var49, var51, cast 0, 1.0, 200.0);
                this.visible = true;
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/inter/crystal_trap_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            case 2:
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public function setCollisionState(closed: Bool): Void {
        var var2: LevelMap;
        var var6: LevelMap;
        var var43: LevelMap;
        var var51: LevelMap;
        var var59: LevelMap;
        var var70: LevelMap;
        var var80: LevelMap;
        var var88: LevelMap;
        var var99: LevelMap;
        var var111: LevelMap;
        var var120: LevelMap;
        var var133: LevelMap;
        var var145: LevelMap;
        var var155: LevelMap;
        var var168: LevelMap;
        var var180: LevelMap;
        var var190: LevelMap;
        var var203: LevelMap;
        var var215: LevelMap;
        var var225: LevelMap;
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
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.map;
        }
        var6.collisions[this.cx + this.cy * var6.wid] = c;
        if (this.leftEdge || this.rightEdge) {
            if (this.leftEdge) {
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                var43.addSpot(15, this.cx - 1, this.cy);
                if (closed) {
                    if (this._level == null) {
                        var51 = null;
                    } else {
                        var51 = this._level.map;
                    }
                    var51.removeSpot(21, this.cx - 1, this.cy);
                } else {
                    if (this._level == null) {
                        var59 = null;
                    } else {
                        var59 = this._level.map;
                    }
                    var59.addSpot(21, this.cx - 1, this.cy);
                }
            }
            if (this.rightEdge) {
                if (this._level == null) {
                    var70 = null;
                } else {
                    var70 = this._level.map;
                }
                var70.addSpot(14, this.cx + 1, this.cy);
                if (closed) {
                    if (this._level == null) {
                        var80 = null;
                    } else {
                        var80 = this._level.map;
                    }
                    var80.removeSpot(21, this.cx + 1, this.cy);
                } else {
                    if (this._level == null) {
                        var88 = null;
                    } else {
                        var88 = this._level.map;
                    }
                    var88.addSpot(21, this.cx + 1, this.cy);
                }
            }
            if (this.leftEdge) {
                if (this._level == null) {
                    var99 = null;
                } else {
                    var99 = this._level.map;
                }
                var99.addSpot(15, this.cx - 1, this.cy + 1);
                if (closed) {
                    if (this._level == null) {
                        var111 = null;
                    } else {
                        var111 = this._level.map;
                    }
                    var111.removeSpot(21, this.cx - 1, this.cy + 1);
                } else {
                    if (this._level == null) {
                        var120 = null;
                    } else {
                        var120 = this._level.map;
                    }
                    var120.addSpot(21, this.cx - 1, this.cy + 1);
                }
            }
            if (this.rightEdge) {
                if (this._level == null) {
                    var133 = null;
                } else {
                    var133 = this._level.map;
                }
                var133.addSpot(14, this.cx + 1, this.cy + 1);
                if (closed) {
                    if (this._level == null) {
                        var145 = null;
                    } else {
                        var145 = this._level.map;
                    }
                    var145.removeSpot(21, this.cx + 1, this.cy + 1);
                } else {
                    if (this._level == null) {
                        var155 = null;
                    } else {
                        var155 = this._level.map;
                    }
                    var155.addSpot(21, this.cx + 1, this.cy + 1);
                }
            }
            if (this.leftEdge) {
                if (this._level == null) {
                    var168 = null;
                } else {
                    var168 = this._level.map;
                }
                var168.addSpot(15, this.cx - 1, this.cy + 2);
                if (closed) {
                    if (this._level == null) {
                        var180 = null;
                    } else {
                        var180 = this._level.map;
                    }
                    var180.removeSpot(21, this.cx - 1, this.cy + 2);
                } else {
                    if (this._level == null) {
                        var190 = null;
                    } else {
                        var190 = this._level.map;
                    }
                    var190.addSpot(21, this.cx - 1, this.cy + 2);
                }
            }
            if (this.rightEdge) {
                if (this._level == null) {
                    var203 = null;
                } else {
                    var203 = this._level.map;
                }
                var203.addSpot(14, this.cx + 1, this.cy + 2);
                if (closed) {
                    if (this._level == null) {
                        var215 = null;
                    } else {
                        var215 = this._level.map;
                    }
                    var215.removeSpot(21, this.cx + 1, this.cy + 2);
                } else {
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

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        if (k == "pfOpen") {
            this.openGfx();
            this.setCollisionState(false);
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor(this.openedDurationS * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(933232640);
            if (get2 == null || !(var21 < get2.frames) || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(933232640, var21);
                        cd2.fastCheck.set(933232640, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            if (!this.canRepop) {
                super.destroy();
            }
        }
        if (k == "pfClose") {
            this.close();
        }
    }

    public function open(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.ready = false;
        if (this.mode != en.ltrap.UnstablePFMode.Stones) {
            this._level.fx.unstablePfTriggered(this, this.beforeOpenS);
        }
        var cd2: tool.Cooldown = this.cd;
        var var23: Float = Math.ffloor(this.beforeOpenS * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(935329792);
        if (get2 == null || !(var23 < get2.frames) || !false) {
            if (var23 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var23;
                } else {
                    cdInst = new tool.Cooldown.CdInst(935329792, var23);
                    cd2.fastCheck.set(935329792, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function close(): Void {
        if (this.canRepop) {
            this.closeGfx();
            this.setCollisionState(true);
            this.ready = true;
        }
    }

    public override function preUpdate(): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.preUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= 24.0 + this.sprOffsetY;
        if (this.cd.fastCheck.exists(935329792)) {
            var spr3: HSprite = this.spr;
            var var25: Float = spr3.y + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.posChanged = true;
            spr3.y = var25;
        }
    }

    public override function fixedUpdate(): Void {
        var var6: Bool;
        super.fixedUpdate();
        if (this.ready) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var6 = hero2.cx == this.cx && hero2.cy == this.cy - 1;
        } else {
            var6 = false;
        }
        if (var6 && pr.Game.ME.hero.yr >= 0.6) {
            this.open();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.UnstablePF.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.UnstablePF.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var beforeOpenS2: Float = this.beforeOpenS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), beforeOpenS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, beforeOpenS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var openedDurationS2: Float = this.openedDurationS;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), openedDurationS2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, openedDurationS2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var58: Int = (this.ready ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out4.b);
        var pos2: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos2 + 1;
        b2[pos2] = var58;
        var var68: Int = (this.leftEdge ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out5.b);
        var pos3: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos3 + 1;
        b3[pos3] = var68;
        var var78: Int = (this.rightEdge ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var78;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("beforeOpenS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("openedDurationS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ready");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("leftEdge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("rightEdge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.UnstablePF.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.canRepop = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.beforeOpenS = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.openedDurationS = float2;
        this.ready = __ctx.input.get(__ctx.inPos++) != 0;
        this.leftEdge = __ctx.input.get(__ctx.inPos++) != 0;
        this.rightEdge = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
