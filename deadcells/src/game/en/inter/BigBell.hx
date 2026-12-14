// This file has been completely decompiled.
package en.inter;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class BigBell extends en.Interactive {
    public static var MAX_BALL_ANG: Float = 0.34;
    public static var __eclids: Array<Int> = [55333, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BigBell);

    public var bellId: Int;
    public var bellActive: Bool;
    public var ball: HSprite;
    public var dr: Float;
    public var bdr: Float;
    public var bAng: Float;
    public var fxRadius: Float;
    public var fxSpeed: Float;
    public var lastHitSide: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, bid: Int) {
        this.lastHitSide = 0;
        super(lvl, x, y);
        this.bellId = bid;
        this.bellActive = false;
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 96.0;
        this.radius = 31.200000000000003;
        this.baseWeight = 0.0;
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        super.initLife(Const.scaleMobLifeToTier(1000, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)), null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(21, 99999.0, 0.0, null);
        super.setAffectS(22, 99999.0, 0.0, null);
        this.onScreenPadding = 200;
        this.bumpResistance = 1.0;
        this.hasGravity = false;
        this.dr = 0.0;
        this.bdr = 0.0;
        this.bAng = 0.0;
    }

    public override function init(): Void {
        super.init();
        var bellId2: Int = this.bellId;
        switch (bellId2) {
            case 0:
                this.fxRadius = 70.0;
                this.fxSpeed = 0.16;
            case 1:
                this.fxRadius = 62.0;
                this.fxSpeed = 0.11;
            case 2:
                this.fxRadius = 55.0;
                this.fxSpeed = 0.07;
            case 3:
                this.fxRadius = 48.0;
                this.fxSpeed = 0.05;
            default:
                this.fxRadius = 80.0;
                this.fxSpeed = 0.25;
        }
    }

    public function ring(fromHit: Bool, volume: Null<Float> = 1.0): Void {
        var eBellId: Int;
        var var90: Int;
        var cd2: tool.Cooldown;
        var var100: Float;
        var var31: Bool;
        var var108: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var125: Bool;
        var bellId2: Int = this.bellId;
        var snd: hxd.res.Sound = switch (bellId2) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/inter/clock_bell8.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/inter/clock_bell6.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/inter/clock_bell2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 3: (cast hxd.Res.get_loader().loadCache("sfx/inter/clock_bell3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/inter/clock_bell8.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        this._level.lAudio.playEventAt(snd, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, volume, cast 1, null);
        this._level.fx.bellSoundWave((this.cx + 0.5) * 24.0, (this.cy + 0.5) * 24.0, this.fxRadius, this.fxSpeed);
        if (fromHit) {
            var nextBellId: Int = 99;
            var bells: Array<en.inter.BigBell> = pr.Level.inlineL41(this._level.entitiesByClass, 55333);
            var e: en.inter.BigBell = null;
            for (e_it in bells) {
                e = e_it;
                if (!e.bellActive) {
                    eBellId = e.bellId;
                    if (nextBellId < eBellId) {
                        var90 = nextBellId;
                    } else {
                        var90 = eBellId;
                    }
                    nextBellId = var90;
                }
            }
            if (this.bellId != nextBellId && this.bellId != nextBellId - 1) {
                for (e in bells) {
                    e.bellActive = false;
                }
            } else {
                this.bellActive = true;
                if (this.bellId == 3) {
                    cd2 = this.cd;
                    var100 = 99999.0 * this.cd.baseFps;
                    if (cd2.fastCheck.exists(1184890880)) {
                        var31 = true;
                    } else {
                        var108 = Math.ffloor(var100 * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(1184890880);
                        if (get2 == null || var108 >= get2.frames || !false) {
                            if (var108 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var108;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1184890880, var108);
                                    cd2.fastCheck.set(1184890880, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var31 = false;
                    }
                    var125 = !var31;
                } else {
                    var125 = false;
                }
                if (var125) {
                    (new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("TowerSecretKey", null), true, false)).init();
                }
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var var92: LibGroup;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName3: String;
        var var121: LibGroup;
        var lib3: SpriteLib;
        var groupName4: String;
        var var125: LibGroup;
        var var128: FrameData;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "trackBall", var3, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.ball = hSprite;
        this._level.scroller.addChildAt(this.ball, Const.DP_ROOM_BACK);
        this.ball.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.ball, "MainBackProps");
        super.initSprite(this._level.slib, "bigBell", 0.5, cast 0, Const.DP_ROOM_BACK, true, 0.76, this._level.norm);
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var32: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            if (groupName2 == null) {
                var92 = lib2.currentGroup;
            } else {
                var92 = lib2.groups.get(groupName2);
            }
            var var97: Int = (var32 == null ? Std.random : var32)(var92.frames.length);
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName2 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot3 = spr2.pivot;
                    pivot3.centerFactorX = spr2.lib.defaultCenterX;
                    pivot3.centerFactorY = spr2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (groupName2 != null && groupName2 != spr2.groupName) {
                spr2.groupName = groupName2;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib4 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var121 = lib4.currentGroup;
                } else {
                    var121 = lib4.groups.get(groupName3);
                }
                spr2.group = var121;
                lib3 = spr2.lib;
                groupName4 = spr2.groupName;
                if (groupName4 == null) {
                    var125 = lib3.currentGroup;
                } else {
                    var125 = lib3.groups.get(groupName4);
                }
                if (var125 == null) {
                    var128 = null;
                } else {
                    var128 = var125.frames[var97];
                }
                spr2.frameData = var128;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var97)';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(var97);
            } else {
                spr2.setEmptyTexture();
            }
        }
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps");
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.ball != null) {
            this.ball.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var ball2: HSprite = this.ball;
        if (ball2 != null && ball2.parent != null) {
            ball2.parent.removeChild(ball2);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var spr2: HSprite = this.spr;
        var var11: Float = spr2.rotation + a.dirSourceToTarget() * -0.1;
        spr2.posChanged = true;
        spr2.rotation = var11;
        this.dr += a.dirSourceToTarget() * -0.06;
        this.bdr += a.dirSourceToTarget() * -0.08;
        this.lastHitSide = 0;
        this.ring(true, null);
    }

    public override function postUpdate(): Void {
        var var121: Float;
        var bdr2: Float;
        var var128: Float;
        var var170: Float;
        var bdr3: Float;
        var var178: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei;
        if (this.spr.rotation > 0.0) {
            this.dr += -this.spr.rotation * 0.009 * super.get_tmod();
        } else {
            if (this.spr.rotation < 0.0) {
                this.dr += -this.spr.rotation * 0.009 * super.get_tmod();
            }
        }
        this.dr *= Math.pow(0.99, super.get_tmod());
        var spr3: HSprite = this.spr;
        var var57: Float = spr3.rotation + this.dr * super.get_tmod();
        spr3.posChanged = true;
        spr3.rotation = var57;
        if (this.bAng > 0.0) {
            this.bdr += -this.bAng * 0.005 * super.get_tmod();
        } else {
            if (this.bAng < 0.0) {
                this.bdr += -this.bAng * 0.005 * super.get_tmod();
            }
        }
        this.bdr *= Math.pow(0.995, super.get_tmod());
        var var88: Float = this.bAng + this.bdr * super.get_tmod();
        this.bAng = var88;
        var sprRotation: Float = this.spr.rotation;
        var var91: Float = var88;
        while (var91 < -3.141592653589793) {
            var91 += 6.283185307179586;
        }
        while (var91 > 3.141592653589793) {
            var91 -= 6.283185307179586;
        }
        var var97: Float = sprRotation;
        while (var97 < -3.141592653589793) {
            var97 += 6.283185307179586;
        }
        while (var97 > 3.141592653589793) {
            var97 -= 6.283185307179586;
        }
        var var103: Float = var91 - var97;
        while (var103 < -3.141592653589793) {
            var103 += 6.283185307179586;
        }
        while (var103 > 3.141592653589793) {
            var103 -= 6.283185307179586;
        }
        if (var103 >= en.inter.BigBell.MAX_BALL_ANG) {
            this.bAng = this.spr.rotation + en.inter.BigBell.MAX_BALL_ANG;
            if (this.lastHitSide != 1) {
                this.lastHitSide = 1;
                var121 = Math.abs(this.dr - this.bdr) * 20.0;
                this.ring(false, (var121 < 0.1 ? 0.1 : (var121 > 1.0 ? 1.0 : var121)));
                bdr2 = this.bdr;
                var128 = (bdr2 < 0.0 ? -bdr2 : bdr2) * 0.7;
                this.bdr = -(var128 < 0.005 ? 0.005 : var128);
            }
        } else {
            var sprRotation2: Float = this.spr.rotation;
            var var135: Float = this.bAng;
            while (var135 < -3.141592653589793) {
                var135 += 6.283185307179586;
            }
            while (var135 > 3.141592653589793) {
                var135 -= 6.283185307179586;
            }
            var var142: Float = sprRotation2;
            while (var142 < -3.141592653589793) {
                var142 += 6.283185307179586;
            }
            while (var142 > 3.141592653589793) {
                var142 -= 6.283185307179586;
            }
            var var148: Float = var135 - var142;
            while (var148 < -3.141592653589793) {
                var148 += 6.283185307179586;
            }
            while (var148 > 3.141592653589793) {
                var148 -= 6.283185307179586;
            }
            if (var148 < -en.inter.BigBell.MAX_BALL_ANG) {
                this.bAng = this.spr.rotation - en.inter.BigBell.MAX_BALL_ANG;
                if (this.lastHitSide != -1) {
                    this.lastHitSide = -1;
                    var170 = Math.abs(this.dr - this.bdr) * 20.0;
                    this.ring(false, (var170 < 0.1 ? 0.1 : (var170 > 1.0 ? 1.0 : var170)));
                    bdr3 = this.bdr;
                    var178 = (bdr3 < 0.0 ? -bdr3 : bdr3) * 0.7;
                    this.bdr = (var178 < 0.005 ? 0.005 : var178);
                }
            }
        }
        var ball2: HSprite = this.ball;
        var var191: Float = this.spr.x + Math.cos(this.bAng + 1.57) * (this.hei + 21.0);
        var sprY: Float = this.spr.y;
        var var197: Float = Math.sin(this.bAng + 1.57);
        ball2.posChanged = true;
        ball2.x = var191;
        ball2.posChanged = true;
        ball2.y = sprY + var197 * (this.hei + 21.0);
        var ball3: HSprite = this.ball;
        ball3.posChanged = true;
        ball3.rotation = this.bAng;
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BigBell.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BigBell.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var bellId2: Int = this.bellId;
        if (bellId2 >= 0 && bellId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = bellId2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), bellId2);
            @:privateAccess out4.pos += 4;
        }
        var var39: Int = (this.bellActive ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var39;
        var dr2: Float = this.dr;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), dr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dr2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var bdr2: Float = this.bdr;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), bdr2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, bdr2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var bAng2: Float = this.bAng;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), bAng2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, bAng2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bellId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bellActive");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bdr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BigBell.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastHitSide = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bellId = var12;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.bellActive = input3.get(inPos3) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bdr = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bAng = float3;
    }
}
