// This file has been completely decompiled.
package en.mob.boss.giant;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import tool.Cooldown.__ClosureCtx_14185;
import tool.Cooldown.__ClosureCtx_15468;
class ShootGridPattern implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.giant.HandBase.ShootGridPattern);

    public var grid: Array<Null<Bool>>;
    public var wid: Int;
    public var hei: Int;
    public var __uid: Int;

    public function new(grid: Array<Int>, wid: Int, hei: Int) {
        var var17: Int = hxbit.Serializer.SEQ << 24;
        var var20: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var20;
        this.__uid = var17 | var20;
        var var7: Array<Null<Bool>> = [];
        var gridLength: Int = grid.length;
        for (i in 0...gridLength) {
            var7.push(grid[i] > 0);
        }
        this.grid = var7;
        this.wid = wid;
        this.hei = hei;
    }

    public function get(x: Int, y: Int): Bool {
        if (this.wid < x || x < 0 || this.hei < y || y < 0) {
            return false;
        }
        return this.grid[y * this.wid + x];
    }

    public function getCLID(): Int {
        return en.mob.boss.giant.HandBase.ShootGridPattern.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var var52: Int;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var grid2: Array<Null<Bool>> = cast this.grid;
        if (grid2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var19: Int = grid2.length + 1;
            if (var19 >= 0 && var19 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var19;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var19);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in grid2) {
                var52 = (var10 ? 1 : 0);
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var52;
            }
        }
        var wid2: Int = this.wid;
        if (wid2 >= 0 && wid2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = wid2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out8.b);
            var pos7: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos7 + 1;
            b7[pos7] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), wid2);
            @:privateAccess out9.pos += 4;
        }
        var hei2: Int = this.hei;
        if (hei2 >= 0 && hei2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = hei2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), hei2);
            @:privateAccess out12.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("grid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("wid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.giant.HandBase.ShootGridPattern.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<Null<Bool>>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var e0: Bool;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var17: Int = input2.get(inPos2);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var17 == 0) {
            var8 = null;
        } else {
            var8 = [];
            var var28: Int = var17 - 1;
            for (var11 in 0...var28) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                __ctx.inPos = inPos3 + 1;
                e0 = input3.get(inPos3) != 0;
                var8[var11] = e0;
            }
        }
        this.grid = var8;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var37: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var39: Int = input4.get(inPos4);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wid = var39;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var49: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var51: Int = input5.get(inPos5);
        if (var51 == 128) {
            var51 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hei = var51;
    }
}

class HandBase extends en.Mob {
    public static var __eclids: Array<Int> = [44164, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.giant.HandBase);

    public var right: Bool;
    public var giant: en.mob.boss.Giant;
    public var forceClosed: Bool;
    public var shootGrid: en.mob.boss.giant.HandBase.ShootGridPattern;
    public var groundedCX: Int;
    public var idleTime: Float;
    public var curAction: en.mob.boss.giant.GHAction;
    public var landed: Bool;
    public var moveTargetX: Float;
    public var moveTargetY: Float;
    public var moveTargetTolerance: Float;
    public var moveTargetTime: Float;
    public var moveTargetReached: Bool;
    public var moveTargetSkill: String;
    public var laserViseOnlyOnNextShoot: Bool;
    public var impulseDir: Int;
    public var justGotKilled: Bool;
    public var arm: en.mob.boss.giant.Arm;
    public var vx: tool.SmoothDamp.Ref;
    public var vy: tool.SmoothDamp.Ref;
    public var vr: tool.SmoothDamp.Ref;
    public var maskShader: h3d.shader.AlphaMap;
    public var time: Float;
    public var shootGridPatterns: RandDeck;
    public var overFx: HSprite;
    public var glowFx: HSprite;

    public function new(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int) {
        this.vr = new tool.SmoothDamp.Ref(0.0);
        this.vy = new tool.SmoothDamp.Ref(0.0);
        this.vx = new tool.SmoothDamp.Ref(0.0);
        super(giant._level, giant.cx, giant.cy, "GiantHand", damageTier, lifeTier);
        this.giant = giant;
        this.right = right;
        this.radius = 48.0;
        this.hei = 120.0;
        this.hasGravity = false;
        this.moveTargetReached = true;
        this.curAction = en.mob.boss.giant.GHAction.GH_Idle;
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(133, 1.0);
    }

    public static function create(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int): en.mob.boss.giant.HandBase {
        var e: en.mob.boss.giant.HandBase = new en.mob.boss.giant.HandBase(giant, right, damageTier, lifeTier);
        e.init();
        return e;
    }

    public function get_idleX(): Float {
        return -1.0;
    }

    public function get_idleY(): Float {
        return -1.0;
    }

    public function getShootY(): Float {
        return (this.giant.combatZoneCYMax - 1 + 1) * 24;
    }

    public override function init(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.shootGridPatterns = new RandDeck(null);
        this.initGridPatterns();
        this.shootGridPatterns.shuffle();
        this.disableDeathSplatter = true;
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(188743680);
        if (get2 == null || var22 >= get2.frames || !false) {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    cdInst = new tool.Cooldown.CdInst(188743680, var22);
                    cd2.fastCheck.set(188743680, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function initGridPatterns(): Void {
        this.shootGridPatterns.push(new en.mob.boss.giant.HandBase.ShootGridPattern([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], 13, 5));
        this.shootGridPatterns.push(new en.mob.boss.giant.HandBase.ShootGridPattern([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0], 13, 5));
        this.shootGridPatterns.push(new en.mob.boss.giant.HandBase.ShootGridPattern([0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0], 14, 5));
    }

    public override function canApplyColorSwap(): Bool {
        if (this._level.game != null && this._level.game.isBossRush()) {
            return this._level.game.bossRush.get_isActualBossModified();
        }
        return false;
    }

    public function setGlowAlpha(v: Float, dir: Null<Int>): Void {
        if (this.glowFx == null) {
            return;
        }
        this.glowFx.alpha = v;
        if (this.arm != null) {
            this.arm.setGlowAlpha(v, cast(dir, Int));
        }
    }

    public override function initGfx(): Void {
        var var53: h2d.col.IPoint;
        super.initGfx();
        this.time = 0.0;
        super.initSprite(Assets.lib.get("atlas/giant.atlas"), (this.right ? "rightHandClosed" : "leftHandClosed"), 0.5, 0.5, null, null, null, null);
        if (this.right) {
            this.sprScaleX = -1.0;
        }
        var get3: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var80: Null<Float> = 0.5;
        var var82: Null<Float> = 0.5;
        if (var82 == null) {
            var82 = 0.0;
        }
        if (var80 == null) {
            var80 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get3, (this.right ? "rightHandSpellFront" : "leftHandSpellFront"), 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var80, Float);
        pivot2.centerFactorY = cast(var82, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.overFx = hSprite;
        var var25: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var25[0] = cast { inner: 15554833, outer: 15026451 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var25);
        var glowShader: GlowKey = new GlowKey(colorsData);
        var get2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var99: Null<Float> = 0.5;
        var var31: Null<Float> = 0.5;
        if (var31 == null) {
            var31 = 0.0;
        }
        if (var99 == null) {
            var99 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(get2, (this.right ? "rightHandGlow" : "leftHandGlow"), 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var99, Float);
        pivot3.centerFactorY = cast(var31, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.glowFx = hSprite2;
        (cast this.glowFx.addShader(glowShader) : GlowKey);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("textures/impulseH.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        this.maskShader = new h3d.shader.AlphaMap(t);
        var maskShaderUvScale__: h3d.Vector = this.maskShader.uvScale__;
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var53 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var53.x = -Std.int(spr2.pivot.coordX + realX2);
                var53.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var53.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var53.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var53 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var53.x = -Std.int(spr2.pivot.coordX);
                var53.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var53.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var53.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var53.x;
        spr2.rawTile.dy = var53.y;
        maskShaderUvScale__.x = spr2.rawTile.width / t.width * 2.0;
        maskShaderUvScale__.y = 1.0;
        maskShaderUvScale__.z = 0.0;
        maskShaderUvScale__.w = 1.0;
        (cast this.glowFx.addShader(this.maskShader) : h3d.shader.AlphaMap);
        var var204: String = (this.right ? "rightHandOpened" : "leftHandOpened");
        this.spr.get_anim().registerStateAnim(var204, 0, null, null, true, null);
        var var60: String = (this.right ? "rightHandSpell" : "leftHandSpell");
        this.spr.get_anim().registerStateAnim(var60, 1, null, () -> this.curAction == en.mob.boss.giant.GHAction.GH_ShootGrid, true, null);
        var var64: String = (this.right ? "rightHandClosed" : "leftHandClosed");
        this.spr.get_anim().registerStateAnim(var64, 2, null, function(): Bool {
        if (this.curAction != en.mob.boss.giant.GHAction.GH_Stomp && this.curAction != en.mob.boss.giant.GHAction.GH_Grounded && this.curAction != en.mob.boss.giant.GHAction.GH_DoubleStomp && this.curAction != en.mob.boss.giant.GHAction.GH_StompHell && !this.cd.fastCheck.exists(1075838976) && !this.isChargingSkill("swipe") && !this.isChargingSkill("chargeSuper") && !this.cd.fastCheck.exists(20971520) && this.moveTargetSkill != "bulletHell" && this.moveTargetSkill != "stompHell" && !this.isChargingSkill("bulletHell")) {
            return this.forceClosed;
        }
        return true;
    }, true, null);
        if (this.right) {
            this.spr.get_anim().registerTransition("rightHandSpell", "rightHandClosed", "rightSpellClose", 0.5, null, null);
            this.spr.get_anim().registerTransition("rightHandOpened", "rightHandClosed", "rightOpenToClose", 0.5, null, null);
            this.spr.get_anim().registerTransition("rightHandClosed", "rightHandSpell", "rightSpellClose", 0.5, true, null);
            this.spr.get_anim().registerTransition("rightHandClosed", "rightHandOpened", "rightSpellClose", 0.5, true, null);
        } else {
            this.spr.get_anim().registerTransition("leftHandSpell", "leftHandClosed", "leftSpellClose", 0.5, null, null);
            this.spr.get_anim().registerTransition("leftHandOpened", "leftHandClosed", "leftOpenToClose", 0.5, null, null);
            this.spr.get_anim().registerTransition("leftHandClosed", "leftHandSpell", "leftSpellClose", 0.5, true, null);
            this.spr.get_anim().registerTransition("leftHandClosed", "leftHandOpened", "leftSpellClose", 0.5, true, null);
        }
        this.arm = new en.mob.boss.giant.Arm(this.giant, this);
        this.setGlowAlpha(0.0, 1);
        super.set_easeSpritePos(true);
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return super.getMobSprites().concat([this.overFx, this.arm.upper, this.arm.lower, this.arm.bracelet]);
    }

    public function moveTo(targetX: Float, targetY: Float, time: Float, skill: String, tolerance: Float = 2.0): Void {
        this.moveTargetX = targetX;
        this.moveTargetY = targetY;
        this.moveTargetTolerance = tolerance;
        this.moveTargetTime = time;
        this.moveTargetSkill = skill;
        this.moveTargetReached = false;
        this.collisionMode = CollisionMode.None;
    }

    public function moveToStep(): Void {
        var moveTargetSkill2: String;
        var oldSkill: OldSkill;
        var dt: Float = 0.03333333333333333;
        if (this.moveTargetReached) {
            this.collisionMode = CollisionMode.Normal;
            return;
        }
        var var25: Float = (this.cx + this.xr) * 24.0;
        var var30: Float = (this.cy + this.yr) * 24.0;
        var moveTargetX2: Float = this.moveTargetX;
        if (Math.sqrt((var25 - moveTargetX2) * (var25 - moveTargetX2) + (var30 - this.moveTargetY) * (var30 - this.moveTargetY)) < this.moveTargetTolerance) {
            this.moveTargetReached = true;
            this.collisionMode = CollisionMode.Normal;
            if (this.moveTargetSkill != null) {
                moveTargetSkill2 = this.moveTargetSkill;
                oldSkill = super.getOldSkill(moveTargetSkill2);
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + moveTargetSkill2;
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this.moveTargetSkill = null;
            }
        } else {
            tool.SmoothDamp.update((this.cx + this.xr) * 24.0 / 24.0, this.moveTargetX / 24.0, this.vx, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
            tool.SmoothDamp.update((this.cy + this.yr) * 24.0 / 24.0, this.moveTargetY / 24.0, this.vy, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
            this.dx = this.vx.value / 30.0;
            this.dy = this.vy.value / 30.0;
            return;
        }
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        if (Std.downcast(e, en.mob.boss.giant.Hand) == null) {
            if (Std.downcast(e, en.mob.boss.Giant) == null) {
                if (Std.downcast(e, en.Hero) == null) {
                    return super.canHaveRepellingWith(e);
                }
            }
        }
        return false;
    }

    public function setAction(newAction: en.mob.boss.giant.GHAction): Void {
        if (this.curAction == en.mob.boss.giant.GHAction.GH_Idle) {
            this.idleTime = 0.0;
        }
        this.curAction = newAction;
        this.startAction(newAction);
    }

    public function resetAction(): Void {
        var wasGrounded: Bool = this.curAction == en.mob.boss.giant.GHAction.GH_Grounded;
        this.stopMove();
        this.interruptSkills();
        super.removeAllAffects(5);
        if (wasGrounded) {
            this.onRecover();
        }
    }

    public function onRecover(): Void {
    }

    public override function onReload(): Void {
        super.onReload();
        this.resetAction();
        super.setPosPixel(this.get_idleX(), this.get_idleY());
    }

    public override function interruptSkills(): Void {
        super.interruptSkills();
        this.delayer.cancelById("shootBall");
        this.delayer.cancelById("resetAction");
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1075838976);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(144703488);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1080033280);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        var cd5: tool.Cooldown = this.cd;
        var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(1082130432);
        if (get5 != null) {
            cd5.cdList.remove(get5);
            get5.frames = 0.0;
            cd5.fastCheck.remove(get5.k);
        }
        var cd6: tool.Cooldown = this.cd;
        var get6: tool.Cooldown.CdInst = cd6.fastCheck.get(142606336);
        if (get6 != null) {
            cd6.cdList.remove(get6);
            get6.frames = 0.0;
            cd6.fastCheck.remove(get6.k);
        }
        if (!this.justGotKilled) {
            this.setAction(en.mob.boss.giant.GHAction.GH_Idle);
        }
    }

    public function stopMove(): Void {
        this.vx.value = 0.0;
        this.vy.value = 0.0;
        this.moveTargetReached = true;
        super.cancelVelocities();
    }

    public function getIdleMinTime(): Float {
        var var2: Float;
        if (this.giant.bossRushModifiers.enabled) {
            var2 = this.giant.bossRushModifiers.idleTimeMultiplier;
        } else {
            var2 = 1.0;
        }
        return 1.5 * var2;
    }

    public function canChoose(): Bool {
        if (this.curAction == en.mob.boss.giant.GHAction.GH_Idle) {
            return this.curAction == en.mob.boss.giant.GHAction.GH_Idle && this.idleTime >= this.getIdleMinTime();
        }
        return false;
    }

    public function canChooseAction(newAction: en.mob.boss.giant.GHAction): Bool {
        if (newAction != en.mob.boss.giant.GHAction.GH_Stomp && newAction != en.mob.boss.giant.GHAction.GH_StompHell || !this.giant.cd.fastCheck.exists(1077936128) && !this.giant.isChargingSkill("laserVise")) {
            return true;
        }
        return false;
    }

    public function chooseAction(): en.mob.boss.giant.GHAction {
        return en.mob.boss.giant.GHAction.GH_Idle;
    }

    public function shockWaveHit(x: Float, y: Float, power: Dynamic): Void {
        var e: tool.Team.TeamIterator;
        var var38: Float;
        var var46: Float;
        var var25: Bool;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var77: Bool;
        this._level.fx.behemothAttack(x, y);
        if (this._team == null) {
            e = null;
        } else {
            var var33: tool.Team = this._team;
            e = var33.opponentsIterator.reset(var33);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var38 = (e1.cx + e1.xr) * 24.0;
            var46 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((var38 - x) * (var38 - x) + (var46 - y) * (var46 - y) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var56: Int = 2084569088 | (this.__uid & 2097151);
                var var59: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var56)) {
                    var25 = true;
                } else {
                    var64 = Math.ffloor(var59 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var56);
                    if (get2 == null || var64 >= get2.frames || !false) {
                        if (var64 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var64;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var56, var64);
                                e1Cd.fastCheck.set(var56, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var25 = false;
                }
                var77 = !var25;
            } else {
                var77 = false;
            }
            if (var77) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public override function initSkills(): Void {
        var shootAng: Float;
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stomp");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynOnChargeStart = () -> {
        this.moveTo((this.cx + this.xr) * 24.0, (this.giant.combatZoneCYMax - 1 - 8) * 24, 0.15, null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.stopMove();
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(144703488);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(144703488, var28);
                    cd2.fastCheck.set(144703488, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnInterrupt = (_arg) -> this.resetAction();
        inf = super.getOldSkillInfos("doubleStomp");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk1.dynOnChargeStart = () -> {
        this.moveTo((this.cx + this.xr) * 24.0, (this.giant.combatZoneCYMax - 1 - 8) * 24, 0.25, null);
        if (this.right) {
            atk1.playChargeSfx(null, null, false, 0.0, null);
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1084227584);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        return;
    };
        atk1.dynOnExecute = (atk) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.stopMove();
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1080033280);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1080033280, var28);
                    cd2.fastCheck.set(1080033280, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.right) {
            atk1.playReleaseSfx(null, null, false, 0.0, null);
        }
        return;
    };
        atk1.dynOnInterrupt = (_arg) -> this.resetAction();
        inf = super.getOldSkillInfos("swipe");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk2.dynOnChargeStart = () -> {
        var target: Int;
        if (this.right) {
            target = (this.giant.combatZoneCXMax + 2) * 24;
        } else {
            target = (this.giant.combatZoneCXMin - 2) * 24;
        }
        this.moveTo(target, (this.giant.combatZoneCYMax - 1 + 1) * 24, 0.25, null);
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnExecute = (atk) -> {
        var cdInst: tool.Cooldown.CdInst;
        var var48: Int;
        this.stopMove();
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1075838976);
        if (get2 == null || var34 >= get2.frames || !false) {
            if (var34 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var34;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1075838976, var34);
                    cd2.fastCheck.set(1075838976, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.right) {
            var48 = this.giant.combatZoneCXMin + 1;
        } else {
            var48 = this.giant.combatZoneCXMax - 1;
        }
        var targetX: Int = var48 * 24;
        this.moveTo(targetX, this.giant.combatZoneCYMax * 24, 0.2, null);
        this._level.viewport.shakeS(2.0, 2.0, 0.8);
        atk2.playReleaseSfx(1.0, this.isSwiping, true, 0.2, null);
        return;
    };
        atk2.dynOnInterrupt = (_arg) -> this.resetAction();
        var dir: Int = (this.right ? -1 : 1);
        if (this.right) {
            shootAng = Math.PI;
        } else {
            shootAng = 0.0;
        }
        inf = super.getOldSkillInfos("shootGrid");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk3.dynOnChargeStart = () -> atk3.playChargeSfx(null, null, false, 0.0, null);
        atk3.dynOnExecute = (__anon_30260).bind(__ClosureCtx_15468.Ctx(this, dir, shootAng, inf, atk3), _);
        atk3.dynOnInterrupt = function(_arg: Float) {
        this.delayer.cancelById("shootBall");
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1082130432);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
        this.resetAction();
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("chargeSuper");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk4.dynOnChargeStart = () -> atk4.playChargeSfx(null, atk4.isCharging, true, 0.2, null);
        atk4.dynOnExecute = (this_) -> this.doSuperCharge(inf1, atk4);
        atk4.dynOnInterrupt = (_arg) -> this.resetAction();
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bulletHell");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk5.dynOnChargeStart = () -> atk5.playChargeSfx(null, null, false, 0.0, null);
        atk5.dynOnExecute = (this_) -> this.doBulletHell(inf2, atk5);
        atk5.dynOnInterrupt = (_arg) -> this.resetAction();
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stompHell");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk6.dynOnChargeStart = () -> {
        this.moveTo((this.cx + this.xr) * 24.0, (this.giant.combatZoneCYMax - 1 - 8) * 24, 0.15, null);
        atk6.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk6.dynOnExecute = (this_) -> this.doStompHell(inf3, atk6);
        atk6.dynOnInterrupt = (_arg) -> this.resetAction();
    }

    public function doSuperCharge(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
    }

    public function doBulletHell(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var27: Float = Math.ffloor(inf.lockAiAfter * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1086324736);
        if (get2 == null || var27 >= get2.frames || !false) {
            if (var27 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var27;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1086324736, var27);
                    cd2.fastCheck.set(1086324736, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var nbullets: Int = 12;
        var offset: Float = Math.PI * 2.0 * 0.5 / nbullets;
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (0 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.0);
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (1 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.33);
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (2 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.66);
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (3 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.99);
        this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
    }

    public function doStompHell(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
    }

    public function bulletHellWave(nbullets: Int, offset: Float, speed: Float, a: tool.atk.AttackData): Void {
        var shootAng: Float;
        var b: en.bu.MagicBall;
        var fx2: Fx;
        var bCx: Int;
        var bCx2: Float;
        var bXr: Float;
        var var62: Float;
        var bCy: Int;
        var bCy2: Float;
        var bYr: Float;
        var var68: Float;
        var bHei: Float;
        var bSpr: HSprite;
        var oldSkill: OldSkill = super.getOldSkill("shootGrid");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shootGrid";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null, false, 0.0, null);
        for (i in 0...nbullets) {
            shootAng = Math.PI * 2.0 * i / nbullets + offset;
            b = new en.bu.MagicBall(this, a, shootAng, speed / 30.0, 16737860);
            b.init();
            b.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
            fx2 = this._level.fx;
            bCx = b.cx;
            bCx2 = b.cx;
            bXr = b.xr;
            var62 = bCx2 + b.xr;
            bCy = b.cy;
            bCy2 = b.cy;
            bYr = b.yr;
            var68 = bCy2 + b.yr;
            bHei = b.hei;
            fx2.playAnimOld("shot", var62 * 24.0, var68 * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.maxDist = 480.0;
            b.tail = en.BulletTail.Line(7819992, 1.0, null);
            bSpr = b.spr;
            bSpr.posChanged = true;
            bSpr.scaleX = 1.0;
            bSpr.posChanged = true;
            bSpr.scaleY = 1.0;
            b.ignoreWalls = true;
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget == null) {
            super.setNemesisTarget(this._level.game.hero);
        }
    }

    public function cineStomp(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.stopMove();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1067450368);
        if (get2 == null || var19 >= get2.frames || !false) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1067450368, var19);
                    cd2.fastCheck.set(1067450368, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.collisionMode = CollisionMode.Normal;
    }

    public override function onTouch(e: Entity): Void {
        var var6: Int;
        super.onTouch(e);
        if (Std.is(e, en.inter.door.EtheralDoor)) {
            var var5: en.inter.door.EtheralDoor = (cast e : en.inter.door.EtheralDoor);
            if (e == null) {
                var6 = this.dir;
            } else {
                var6 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var5.lastHitDir = -var6;
            (cast e : en.inter.door.EtheralDoor).onDie();
        }
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.set_targetable(this.giant.isReady());
        this.moveToStep();
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1067450368)) {
            this.dy += 2.0;
            if ((this.cy + this.yr) * 24.0 >= (this.giant.combatZoneCYMax - 1 + 1) * 24) {
                this._level.viewport.shakeS(0.0, 3.0, 2.0);
                this._level.viewport.bumpAng(1.57, 6.0);
                super.cancelVelocities();
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(1067450368);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_giant_stomp_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
        }
        if (this._level.game.hasCinematic() || !this.giant.isReady()) {
            return;
        }
        this.updateAction();
        if (this.justGotKilled) {
            en.loot.Ammo.dropFromEntity(this, null, null);
            this.justGotKilled = false;
        }
    }

    public function doIdle(): Void {
        this.hasGravity = false;
        this.moveTo(this.get_idleX(), this.get_idleY(), 0.25, null);
    }

    public function isSwiping(): Bool {
        return this.cd.fastCheck.exists(1075838976);
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (ignoreResist == null) {
            false;
        }
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return this.giant.isReady() && !this._level.game.hasCinematic() && this.curAction != en.mob.boss.giant.GHAction.GH_Grounded;
    }

    public override function onLeaveMap(): Void {
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.landed = false;
        this.life = this.maxLife;
        this.interruptSkills();
        super.cleanDOT();
        super.setAffectS(5, 99999.0, 0.0, null);
        this._level.fx.khBombExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 14700575);
        this.bump(0.0, -0.2, true);
        this.justGotKilled = true;
        this.stopMove();
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_giant_fist_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        return false;
    }

    public override function onStep(): Void {
        super.onStep();
        var var2: Int = Type.enumIndex(this.curAction);
        switch (var2) {
            case 2:
                if (this.cd.fastCheck.exists(144703488)) {
                    this.checkStompDamages("stomp");
                }
            case 3:
                if (this.cd.fastCheck.exists(1080033280)) {
                    this.checkStompDamages("doubleStomp");
                }
            case 4:
                if (this.cd.fastCheck.exists(1075838976)) {
                    this.checkSwipeDamages();
                }
        }
    }

    public function checkSwipeDamages(): Void {
        var e: tool.Team.TeamIterator;
        var var9: Float;
        var var49: Float;
        var var57: Float;
        var var63: Float;
        var var71: Float;
        var var17: Bool;
        var var22: Bool;
        var var92: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var105: Bool;
        if (this._team == null) {
            e = null;
        } else {
            var var40: tool.Team = this._team;
            e = var40.opponentsIterator.reset(var40);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                if (e1 == null) {
                    var9 = 99999.0;
                } else {
                    var49 = (this.cx + this.xr) * 24.0;
                    var57 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var63 = (e1.cx + e1.xr) * 24.0;
                    var71 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var9 = Math.sqrt((var49 - var63) * (var49 - var63) + (var57 - var71) * (var57 - var71));
                }
                var17 = var9 <= this.radius + e1.radius;
            } else {
                var17 = false;
            }
            if (var17) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var85: Int = -1614807040 | (this.__uid & 2097151);
                var cdBaseFps: Float = e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var85)) {
                    var22 = true;
                } else {
                    var92 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var85);
                    if (get2 == null || var92 >= get2.frames || !false) {
                        if (var92 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var92;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var85, var92);
                                e1Cd.fastCheck.set(var85, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var22 = false;
                }
                var105 = !var22;
            } else {
                var105 = false;
            }
            if (var105) {
                var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swipe");
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    e1.setAffectS(8, cast(inf.props.duration, Float), 0.0, null);
                    e1.bump(this.dir * 1.2, 0.0, null);
                } else {
                    if (a.hitResult == HitResult.Block) {
                        super.cancelVelocities();
                        e1.bump(this.dir * 0.6, 0.3, null);
                        this.bump(-this.dir * 0.3, 0.0, null);
                        if (this.curAction == en.mob.boss.giant.GHAction.GH_Swipe) {
                            this.resetAction();
                        }
                    } else {
                        e1.bump(this.dir * 0.4, 0.0, null);
                    }
                }
            }
        }
    }

    public function checkStompDamages(skillInfo: String): Void {
        var e: tool.Team.TeamIterator;
        var var10: Float;
        var var41: Float;
        var var49: Float;
        var var55: Float;
        var var63: Float;
        var var18: Bool;
        var var23: Bool;
        var var84: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var97: Bool;
        if (this._team == null) {
            e = null;
        } else {
            var var32: tool.Team = this._team;
            e = var32.opponentsIterator.reset(var32);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                if (e1 == null) {
                    var10 = 99999.0;
                } else {
                    var41 = (this.cx + this.xr) * 24.0;
                    var49 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var55 = (e1.cx + e1.xr) * 24.0;
                    var63 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var10 = Math.sqrt((var41 - var55) * (var41 - var55) + (var49 - var63) * (var49 - var63));
                }
                var18 = var10 <= this.radius + e1.radius;
            } else {
                var18 = false;
            }
            if (var18) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var77: Int = -1612709888 | (this.__uid & 2097151);
                var cdBaseFps: Float = e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var77)) {
                    var23 = true;
                } else {
                    var84 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var77);
                    if (get2 == null || var84 >= get2.frames || !false) {
                        if (var84 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var84;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var77, var84);
                                e1Cd.fastCheck.set(var77, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var23 = false;
                }
                var97 = !var23;
            } else {
                var97 = false;
            }
            if (var97) {
                var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(skillInfo);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var var112: Float;
        var var18: Bool;
        var var6: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var spr5: HSprite;
        var x2: Float;
        var cd3: tool.Cooldown;
        var var138: Float;
        var var27: Bool;
        var var19: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var167: Float;
        var var171: Bool;
        var var24: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var195: Float;
        var var199: Bool;
        var var36: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var229: Float;
        var rotationTarget: Float;
        var r: Float;
        var var42: Float;
        var var39: Float;
        var var244: Bool;
        var var249: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var spr6: HSprite;
        var spr7: HSprite;
        var var319: Float;
        var v: Float;
        var v1: Float;
        var curAnim: String;
        var var367: Bool;
        var get7: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var chargingOldSkill2: OldSkill;
        var var410: Float;
        var cd8: tool.Cooldown;
        var var443: Float;
        var var447: Bool;
        var var452: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var spr8: HSprite;
        var var487: Float;
        var cd9: tool.Cooldown;
        var var493: Float;
        var var497: Bool;
        var var502: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
        var var559: String;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        this.time += super.get_tmod();
        var maskShaderUvDelta__: h3d.Vector = this.maskShader.uvDelta__;
        maskShaderUvDelta__.x = this.time * 0.015 * (this.right ? -1 : 1);
        maskShaderUvDelta__.y = 0.0;
        maskShaderUvDelta__.z = 0.0;
        maskShaderUvDelta__.w = 1.0;
        var maskShaderUvScale__: h3d.Vector = this.maskShader.uvScale__;
        maskShaderUvScale__.x = this.impulseDir;
        maskShaderUvScale__.y = 1.0;
        maskShaderUvScale__.z = 0.0;
        maskShaderUvScale__.w = 1.0;
        if (this.curAction == en.mob.boss.giant.GHAction.GH_Idle && !this.forceClosed) {
            var spr3: HSprite = this.spr;
            var var88: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.06 + this.__uid) * 2.0;
            spr3.posChanged = true;
            spr3.x = var88;
            var spr4: HSprite = this.spr;
            var y2: Float = spr4.y;
            var var98: Float = Math.sin(pr.Game.ME.ftime * 0.04 + this.__uid);
            spr4.posChanged = true;
            spr4.y = y2 + var98 * 4.0;
            if (!super.aiLocked()) {
                this.idleTime += super.get_tmod() / 60.0;
            }
        }
        if (this.curAction == en.mob.boss.giant.GHAction.GH_Swipe) {
            if (super.isChargingSkill("swipe")) {
                cd2 = this.cd;
                var112 = 0.015 * this.cd.baseFps;
                if (cd2.fastCheck.exists(-1610612736)) {
                    var18 = true;
                } else {
                    var6 = Math.ffloor(var112 * 1000.0);
                    var6 /= 1000.0;
                    get2 = cd2.fastCheck.get(-1610612736);
                    if (get2 == null || var6 >= get2.frames || !false) {
                        if (var6 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var6;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1610612736, var6);
                                cd2.fastCheck.set(-1610612736, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var18 = false;
                }
                if (!var18) {
                    spr5 = this.spr;
                    x2 = spr5.x;
                    var6 = 2.0 + Math.random() * 2.0;
                    var6 *= Std.random(2) * 2 - 1;
                    spr5.posChanged = true;
                    spr5.x = x2 + var6;
                }
                cd3 = this.cd;
                var138 = 0.03 * this.cd.baseFps;
                if (cd3.fastCheck.exists(-1608515584)) {
                    var27 = true;
                } else {
                    var19 = Math.ffloor(var138 * 1000.0);
                    var19 /= 1000.0;
                    get3 = cd3.fastCheck.get(-1608515584);
                    if (get3 == null || var19 >= get3.frames || !false) {
                        if (var19 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var19;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(-1608515584, var19);
                                cd3.fastCheck.set(-1608515584, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var27 = false;
                }
                if (!var27) {
                    tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
                }
            }
            if (this.cd.fastCheck.exists(1075838976)) {
                cd4 = this.cd;
                var167 = 0.03 * this.cd.baseFps;
                if (cd4.fastCheck.exists(-1606418432)) {
                    var171 = true;
                } else {
                    var24 = Math.ffloor(var167 * 1000.0);
                    var24 /= 1000.0;
                    get4 = cd4.fastCheck.get(-1606418432);
                    if (get4 == null || var24 >= get4.frames || !false) {
                        if (var24 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var24;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(-1606418432, var24);
                                cd4.fastCheck.set(-1606418432, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var171 = false;
                }
                if (!var171) {
                    this._level.fx.ghFrontShield(this, 52.800000000000004, 16737860);
                    this._level.fx.giantSparkTrail(this);
                }
                cd5 = this.cd;
                var195 = 0.03 * this.cd.baseFps;
                if (cd5.fastCheck.exists(-1608515584)) {
                    var199 = true;
                } else {
                    var36 = Math.ffloor(var195 * 1000.0);
                    var36 /= 1000.0;
                    get5 = cd5.fastCheck.get(-1608515584);
                    if (get5 == null || var36 >= get5.frames || !false) {
                        if (var36 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var36;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(-1608515584, var36);
                                cd5.fastCheck.set(-1608515584, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                    var199 = false;
                }
                if (!var199) {
                    tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
                }
            }
        }
        if (super.isChargingSkill("chargeSuper")) {
            if (this.right) {
                var229 = Math.PI * 0.25;
            } else {
                var229 = -Math.PI * 0.25;
            }
            rotationTarget = var229;
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var42 = chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                var39 = 1.0 - var42;
                var42 = (1.0 - var42 < 0.0 ? 0.0 : (var39 > 1.0 ? 1.0 : var39));
                r = var42;
            }
            this.setGlowAlpha(r, 1);
            var cd6: tool.Cooldown = this.cd;
            var39 = 0.03 * this.cd.baseFps;
            if (cd6.fastCheck.exists(-1604321280)) {
                var244 = true;
            } else {
                var249 = Math.ffloor(var39 * 1000.0) / 1000.0;
                get6 = cd6.fastCheck.get(-1604321280);
                if (get6 == null || var249 >= get6.frames || !false) {
                    if (var249 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var249;
                        } else {
                            cdInst5 = new tool.Cooldown.CdInst(-1604321280, var249);
                            cd6.fastCheck.set(-1604321280, cdInst5);
                            cd6.cdList.push(cdInst5);
                        }
                    }
                }
                var244 = false;
            }
            if (!var244) {
                spr6 = this.spr;
                var42 = spr6.x + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
                spr6.posChanged = true;
                spr6.x = var42;
                spr7 = this.spr;
                var42 = spr7.y + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
                spr7.posChanged = true;
                spr7.y = var42;
            }
        } else {
            if (!super.isChargingSkill("bulletHell") && !super.isChargingSkill("stompHell") && this.moveTargetSkill != "bulletHell" && this.moveTargetSkill != "stompHell") {
                if (this.cd.fastCheck.exists(20971520)) {
                    if (this.right) {
                        var319 = Math.PI * 0.25;
                    } else {
                        var319 = -Math.PI * 0.25;
                    }
                    rotationTarget = var319;
                } else {
                    rotationTarget = 0.0;
                    if (this.glowFx.alpha > 0.0) {
                        v = this.glowFx.alpha;
                        v1 = v - super.get_tmod() * 0.045;
                        if (v1 < 0.0) {
                            v1 = 0.0;
                        }
                        this.setGlowAlpha(v1, null);
                    }
                }
            } else {
                rotationTarget = 0.0;
                if (this.glowFx.alpha < 1.0) {
                    v = this.glowFx.alpha;
                    v1 = v + super.get_tmod() * 0.04;
                    if (v1 > 1.0) {
                        v1 = 1.0;
                    }
                    this.setGlowAlpha(v1, -1);
                }
            }
        }
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            curAnim = anim.stack[0].group;
        } else {
            curAnim = null;
        }
        this.glowFx.set_visible(curAnim == "leftHandClosed" || curAnim == "rightHandClosed");
        if ((this.curAction == en.mob.boss.giant.GHAction.GH_Stomp || this.curAction == en.mob.boss.giant.GHAction.GH_StompHell || this.curAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) && (this.cd.fastCheck.exists(144703488) || super.isChargingSkill("stomp") || this.cd.fastCheck.exists(1080033280) || super.isChargingSkill("doubleStomp"))) {
            var cd7: tool.Cooldown = this.cd;
            var var363: Float = 0.03 * this.cd.baseFps;
            if (cd7.fastCheck.exists(-1608515584)) {
                var367 = true;
            } else {
                var42 = Math.ffloor(var363 * 1000.0);
                var42 /= 1000.0;
                get7 = cd7.fastCheck.get(-1608515584);
                if (get7 == null || var42 >= get7.frames || !false) {
                    if (var42 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd7.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd7.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var42;
                        } else {
                            cdInst6 = new tool.Cooldown.CdInst(-1608515584, var42);
                            cd7.fastCheck.set(-1608515584, cdInst6);
                            cd7.cdList.push(cdInst6);
                        }
                    }
                }
                var367 = false;
            }
            if (!var367) {
                tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
            }
        }
        if (this.curAction == en.mob.boss.giant.GHAction.GH_ShootGrid) {
            if (super.isChargingSkill("shootGrid")) {
                chargingOldSkill2 = super.getChargingOldSkill();
                if (chargingOldSkill2.chargeF <= 0.01) {
                    r = 1.0;
                } else {
                    var410 = 1.0 - chargingOldSkill2.chargeF / (chargingOldSkill2.chargeMaxF * chargingOldSkill2.chargeMul);
                    r = (var410 < 0.0 ? 0.0 : (var410 > 1.0 ? 1.0 : var410));
                }
                this.giant.fxChargeBulletGrid(this.__uid, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 128.0, r, 16737860);
            }
            if (super.isChargingSkill("shootGrid") || this.cd.fastCheck.exists(1082130432)) {
                cd8 = this.cd;
                var443 = 0.03 * this.cd.baseFps;
                if (cd8.fastCheck.exists(-1602224128)) {
                    var447 = true;
                } else {
                    var452 = Math.ffloor(var443 * 1000.0) / 1000.0;
                    get8 = cd8.fastCheck.get(-1602224128);
                    if (get8 == null || var452 >= get8.frames || !false) {
                        if (var452 <= 0.0 && get8 != null) {
                            if (get8 != null) {
                                cd8.cdList.remove(get8);
                                get8.frames = 0.0;
                                cd8.fastCheck.remove(get8.k);
                            }
                        } else {
                            if (get8 != null) {
                                get8.frames = var452;
                            } else {
                                cdInst7 = new tool.Cooldown.CdInst(-1602224128, var452);
                                cd8.fastCheck.set(-1602224128, cdInst7);
                                cd8.cdList.push(cdInst7);
                            }
                        }
                    }
                    var447 = false;
                }
                if (!var447) {
                    spr8 = this.spr;
                    var487 = spr8.x + (1.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
                    spr8.posChanged = true;
                    spr8.x = var487;
                }
                cd9 = this.cd;
                var493 = 0.06 * this.cd.baseFps;
                if (cd9.fastCheck.exists(897581056)) {
                    var497 = true;
                } else {
                    var502 = Math.ffloor(var493 * 1000.0) / 1000.0;
                    get9 = cd9.fastCheck.get(897581056);
                    if (get9 == null || var502 >= get9.frames || !false) {
                        if (var502 <= 0.0 && get9 != null) {
                            if (get9 != null) {
                                cd9.cdList.remove(get9);
                                get9.frames = 0.0;
                                cd9.fastCheck.remove(get9.k);
                            }
                        } else {
                            if (get9 != null) {
                                get9.frames = var502;
                            } else {
                                cdInst8 = new tool.Cooldown.CdInst(897581056, var502);
                                cd9.fastCheck.set(897581056, cdInst8);
                                cd9.cdList.push(cdInst8);
                            }
                        }
                    }
                    var497 = false;
                }
                if (!var497) {
                    this.giant.fxBulletPortal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 64.0, (this.right ? -1 : 1), 16737860);
                }
            }
        }
        var var545: Int = ((this.right ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var545) {
            this.onDirChange(var545);
        }
        this.dir = var545;
        var anim2: AnimManager = this.spr.get_anim();
        if (!anim2.destroyed && anim2.stack.length > 0) {
            var559 = anim2.stack[0].group;
        } else {
            var559 = null;
        }
        if (var559 == (this.right ? "rightHandSpell" : "leftHandSpell")) {
            var overFx2: HSprite = this.overFx;
            overFx2.posChanged = true;
            overFx2.x = this.spr.x;
            overFx2.posChanged = true;
            overFx2.y = this.spr.y;
            var overFx3: HSprite = this.overFx;
            overFx3.posChanged = true;
            overFx3.rotation = this.spr.rotation;
            this.overFx.set_visible(true);
        } else {
            this.overFx.set_visible(false);
        }
        var glowFx2: HSprite = this.glowFx;
        glowFx2.posChanged = true;
        glowFx2.x = this.spr.x;
        glowFx2.posChanged = true;
        glowFx2.y = this.spr.y;
        var glowFx3: HSprite = this.glowFx;
        glowFx3.posChanged = true;
        glowFx3.rotation = this.spr.rotation;
        var spr9: HSprite = this.spr;
        spr9.posChanged = true;
        spr9.rotation = rotationTarget;
        this.arm.postUpdate(super.get_tmod());
    }

    public override function behaviourAi(): Void {
        if (this.aTarget == null) {
            return;
        }
        if (this.canChoose()) {
            var action: en.mob.boss.giant.GHAction = this.chooseAction();
            this.setAction(action);
        }
    }

    public function startAction(action: en.mob.boss.giant.GHAction): Void {
        var targetX: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var87: Int;
        var var118: Int;
        this.move.stop();
        switch (action) {
            case GH_Idle, GH_Stomp:
            case GH_Grounded:
                this.groundedCX = this.cx + (this.xr > 0.5 ? 1 : 0);
                if (this.groundedCX < this.giant.combatZoneCXMin + 2) {
                    this.groundedCX = this.giant.combatZoneCXMin + 2;
                }
                if (this.giant.combatZoneCXMax - 3 < this.groundedCX) {
                    this.groundedCX = this.giant.combatZoneCXMax - 3;
                }
                this.cx = this.groundedCX;
                this.xr = 0.0;
            case GH_DoubleStomp:
                targetX = (this.giant.combatZoneCXMid + (this.right ? 2 : -2)) * 24;
                this.moveTo(targetX, (this.giant.combatZoneCYMax - 1 - 5) * 24, 0.25, null);
                var cd2: tool.Cooldown = this.cd;
                var var66: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1084227584);
                if (get2 == null || var66 >= get2.frames || !false) {
                    if (var66 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var66;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1084227584, var66);
                            cd2.fastCheck.set(1084227584, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            case GH_Swipe:
                if (this.right) {
                    var87 = (this.giant.combatZoneCXMax - 1) * 24;
                } else {
                    var87 = (this.giant.combatZoneCXMin + 1) * 24;
                }
                this.moveTo(var87, (this.giant.combatZoneCYMax - 1 + 1) * 24, 0.25, "swipe");
            case GH_ShootGrid:
                if (this.laserViseOnlyOnNextShoot) {
                    if (!this.giant.bossRushModifiers.enabled) {
                        this.giant.laserVise();
                    }
                    super.lockAiS(3.0);
                    this.laserViseOnlyOnNextShoot = false;
                    this.resetAction();
                } else {
                    if (this.right) {
                        var118 = (this.giant.combatZoneCXMax - 1) * 24;
                    } else {
                        var118 = (this.giant.combatZoneCXMin + 1) * 24;
                    }
                    this.shootGrid = this.shootGridPatterns.pop();
                    if (this.giant.hasLaserVise()) {
                        this.giant.laserVise();
                    }
                    this.moveTo(var118, this.getShootY(), 0.25, "shootGrid");
                }
            case GH_ChargeSuper:
                this.moveTo(this.get_idleX(), this.get_idleY(), 0.25, "chargeSuper");
            case GH_BulletHell:
                this.moveTo(this.get_idleX(), (this.giant.combatZoneCYMax - 1 - 5) * 24, 0.25, "bulletHell");
            case GH_StompHell:
                if (this.right) {
                    targetX = (this.giant.combatZoneCXMax - 2) * 24;
                } else {
                    targetX = (this.giant.combatZoneCXMin + 2) * 24;
                }
                this.moveTo(targetX, (this.giant.combatZoneCYMax - 1 - 5) * 24, 0.25, "stompHell");
        }
    }

    public function onStompTrackReach(): Void {
    }

    public function updateStomp(): Void {
        var keepLeft: Bool;
        var keepRight: Bool;
        var giantCombatZoneCWid: Int;
        var cxL: Int;
        var cxR: Int;
        var var30: LevelMap;
        var var163: Int;
        var var32: Bool;
        var var177: LevelMap;
        var var182: Int;
        var var199: Bool;
        var var40: (Void -> Void);
        var var221: LevelMap;
        var var228: Int;
        var var43: Bool;
        var var246: LevelMap;
        var var251: Int;
        var var268: Bool;
        var var287: (Void -> Void);
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var oldSkill: OldSkill;
        this.hasGravity = false;
        if (this.cd.fastCheck.exists(1088421888)) {
            var gameHero: en.Hero = this._level.game.hero;
            var trackX: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var min: Int = (this.giant.combatZoneCXMin + 2) * 24;
            var max: Int = (this.giant.combatZoneCXMax - 2) * 24;
            if (max < trackX) {
                trackX = max;
            }
            if (trackX < min) {
                trackX = min;
            }
            var a: Float = Math.atan2((this.giant.combatZoneCYMax - 1 - 5) * 24 - (this.cy + this.yr) * 24.0, trackX - (this.cx + this.xr) * 24.0);
            var s: Float = 0.04 * cast(super.getOldSkillInfos("stomp").props.move, Float) * super.getMoveSpeedMul();
            var var99: Float = (this.cx + this.xr) * 24.0;
            var var104: Float = (this.cy + this.yr) * 24.0;
            var var113: Float = (this.giant.combatZoneCYMax - 1 - 5) * 24;
            if ((var99 - trackX) * (var99 - trackX) + (var104 - var113) * (var104 - var113) >= 576.0) {
                this.dx += s * Math.cos(a);
                this.dy += s * Math.sin(a);
            } else {
                this.onStompTrackReach();
            }
        }
        if (this.cd.fastCheck.exists(144703488)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stomp");
            this.dy += cast(inf.props.speed, Float);
            if ((this.cy + this.yr) * 24.0 >= (this.giant.combatZoneCYMax - 1 + 1) * 24) {
                keepLeft = true;
                keepRight = true;
                giantCombatZoneCWid = this.giant.combatZoneCWid;
                for (d in 0...giantCombatZoneCWid) {
                    cxL = this.cx + d * -1;
                    cxR = this.cx + d;
                    if (keepLeft) {
                        if (this._level == null) {
                            var30 = null;
                        } else {
                            var30 = this._level.map;
                        }
                        var163 = this.giant.combatZoneCYMax - 1 + 1;
                        var32 = cxL < 0 || cxL >= var30.wid || var163 < 0 || var163 >= var30.hei || var30.collisions[cxL + var163 * var30.wid] & 1 != 0;
                    } else {
                        var32 = false;
                    }
                    if (var32) {
                        if (this._level == null) {
                            var177 = null;
                        } else {
                            var177 = this._level.map;
                        }
                        var182 = this.giant.combatZoneCYMax - 1;
                        var199 = !(cxL < 0 || cxL >= var177.wid || var182 < 0 || var182 >= var177.hei || var177.collisions[cxL + var182 * var177.wid] & 1 != 0);
                    } else {
                        var199 = false;
                    }
                    if (var199) {
                        var40 = (__anon_30277).bind(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cxL + 0.5) * 24.0, (this.giant.combatZoneCYMax - 1 + 1) * 24, inf.props.power2));
                        this.delayer.addS(null, var40, d * 0.05);
                    } else {
                        keepLeft = false;
                    }
                    if (keepRight) {
                        if (this._level == null) {
                            var221 = null;
                        } else {
                            var221 = this._level.map;
                        }
                        var228 = this.giant.combatZoneCYMax - 1 + 1;
                        var43 = cxR < 0 || cxR >= var221.wid || var228 < 0 || var228 >= var221.hei || var221.collisions[cxR + var228 * var221.wid] & 1 != 0;
                    } else {
                        var43 = false;
                    }
                    if (var43) {
                        if (this._level == null) {
                            var246 = null;
                        } else {
                            var246 = this._level.map;
                        }
                        var251 = this.giant.combatZoneCYMax - 1;
                        var268 = !(cxR < 0 || cxR >= var246.wid || var251 < 0 || var251 >= var246.hei || var246.collisions[cxR + var251 * var246.wid] & 1 != 0);
                    } else {
                        var268 = false;
                    }
                    if (var268) {
                        var287 = (__anon_30278).bind(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cxR + 0.5) * 24.0, (this.giant.combatZoneCYMax - 1 + 1) * 24, inf.props.power2));
                        this.delayer.addS(null, var287, d * 0.05);
                    } else {
                        keepRight = true;
                    }
                }
                this._level.viewport.shakeS(0.0, 2.0, 1.5);
                this._level.viewport.bumpAng(1.57, 4.0);
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(144703488);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                super.lockAiS(inf.lockAiAfter);
                super.cancelVelocities();
                this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
                oldSkill = super.getOldSkill("stomp");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "stomp";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).playHitSfx(null, null, false, 0.0, null);
            }
        }
    }

    public function updateSwipe(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        this.hasGravity = false;
        if (this.cd.fastCheck.exists(1075838976)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("swipe");
            var dir: Int = (this.right ? -1 : 1);
            if (dir > 0 && (this.cx + this.xr) * 24.0 >= (this.giant.combatZoneCXMax - 2) * 24 || dir < 0 && (this.giant.combatZoneCXMin + 2) * 24 >= (this.cx + this.xr) * 24.0) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(1075838976);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                super.lockAiS(inf.lockAiAfter);
                super.cancelVelocities();
                this.stopMove();
                this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
            }
        }
    }

    public function updateGrounded(): Void {
    }

    public function updateDoubleStomp(): Void {
    }

    public function updateStompHell(): Void {
    }

    public function updateAction(): Void {
        var var2: Int = Type.enumIndex(this.curAction);
        switch (var2) {
            case 0:
                this.doIdle();
            case 1:
                this.updateGrounded();
            case 2:
                this.updateStomp();
            case 3:
                this.updateDoubleStomp();
            case 4:
                this.updateSwipe();
            case 8:
                this.updateStompHell();
        }
    }

    public function addToBody(body: h2d.Layers): Void {
        this.arm.addToBody(body);
        body.addChildAt(this.spr, 25);
        body.addChildAt(this.overFx, 28);
        body.addChildAt(this.glowFx, 28);
    }

    public function getArmAttachPoint(): h2d.col.Point {
        if (this.right) {
            return this.giant.rightShoulderPoint;
        }
        return this.giant.leftShoulderPoint;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.HandBase.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.giant.HandBase.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out15: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out16: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out17: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.right ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.giant);
        var var26: Int = (this.forceClosed ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var26;
        __ctx.addKnownRef(this.shootGrid);
        var groundedCX2: Int = this.groundedCX;
        if (groundedCX2 >= 0 && groundedCX2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = groundedCX2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), groundedCX2);
            @:privateAccess out6.pos += 4;
        }
        var idleTime2: Float = this.idleTime;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), idleTime2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, idleTime2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        hxbit.enumSer.Macros.En_mob_boss_giant_GHAction.doSerialize(__ctx, this.curAction);
        var var90: Int = (this.landed ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var90;
        var moveTargetX2: Float = this.moveTargetX;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), moveTargetX2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, moveTargetX2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var moveTargetY2: Float = this.moveTargetY;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), moveTargetY2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, moveTargetY2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var moveTargetTolerance2: Float = this.moveTargetTolerance;
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
            (@:privateAccess out11.__expand(0));
        }
        if ((@:privateAccess out11.pos) & 3 == 0) {
            (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), moveTargetTolerance2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, moveTargetTolerance2);
            ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out11.pos += 4;
        var moveTargetTime2: Float = this.moveTargetTime;
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
            (@:privateAccess out12.__expand(0));
        }
        if ((@:privateAccess out12.pos) & 3 == 0) {
            (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), moveTargetTime2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, moveTargetTime2);
            ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out12.pos += 4;
        var var208: Int = (this.moveTargetReached ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out13.b);
        var pos7: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos7 + 1;
        b7[pos7] = var208;
        var moveTargetSkill2: String = this.moveTargetSkill;
        if (moveTargetSkill2 == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out14.b);
            var pos8: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos8 + 1;
            b8[pos8] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(moveTargetSkill2, null);
            var var228: Int = ofString2.length + 1;
            if (var228 >= 0 && var228 < 128) {
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b9 = (@:privateAccess out15.b);
                pos9 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos9 + 1;
                b9[pos9] = var228;
            } else {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b10 = (@:privateAccess out16.b);
                pos10 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos10 + 1;
                b10[pos10] = 128;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var228);
                @:privateAccess out17.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var var264: Int = (this.laserViseOnlyOnNextShoot ? 1 : 0);
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
            (@:privateAccess out18.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out18.b);
        var pos11: Int = (@:privateAccess out18.pos);
        @:privateAccess out18.pos = pos11 + 1;
        b11[pos11] = var264;
        var impulseDir2: Int = this.impulseDir;
        if (impulseDir2 >= 0 && impulseDir2 < 128) {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out19.b);
            var pos12: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos12 + 1;
            b12[pos12] = impulseDir2;
        } else {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out20.b);
            var pos13: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos13 + 1;
            b13[pos13] = 128;
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                (@:privateAccess out21.__expand(0));
            }
            (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), impulseDir2);
            @:privateAccess out21.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("right");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("giant");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.Giant"));
        schema.fieldsNames.push("forceClosed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shootGrid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.giant.ShootGridPattern"));
        schema.fieldsNames.push("groundedCX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("idleTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curAction");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.giant.GHAction"));
        schema.fieldsNames.push("landed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("moveTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetTolerance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetReached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("moveTargetSkill");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("laserViseOnlyOnNextShoot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("impulseDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.giant.HandBase.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.vx = new tool.SmoothDamp.Ref(0.0);
        this.vy = new tool.SmoothDamp.Ref(0.0);
        this.vr = new tool.SmoothDamp.Ref(0.0);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var23: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.right = input2.get(inPos2) != 0;
        this.giant = (cast __ctx.getRef(en.mob.boss.Giant, en.mob.boss.Giant.__clid) : en.mob.boss.Giant);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.forceClosed = input3.get(inPos3) != 0;
        this.shootGrid = (cast __ctx.getRef(en.mob.boss.giant.HandBase.ShootGridPattern, en.mob.boss.giant.HandBase.ShootGridPattern.__clid) : en.mob.boss.giant.HandBase.ShootGridPattern);
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var41: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var43: Int = input4.get(inPos4);
        if (var43 == 128) {
            var43 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.groundedCX = var43;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.idleTime = float;
        var __e: en.mob.boss.giant.GHAction = hxbit.enumSer.Macros.En_mob_boss_giant_GHAction.doUnserialize(__ctx);
        this.curAction = __e;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.landed = input5.get(inPos5) != 0;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetX = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetY = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetTolerance = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetTime = float5;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.moveTargetReached = input6.get(inPos6) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var91: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var93: Int = input7.get(inPos7);
        if (var93 == 128) {
            var93 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var93 == 0) {
            var23 = null;
        } else {
            var23 = __ctx.input.getString(__ctx.inPos, var93 - 1, null);
            __ctx.inPos += var93 - 1;
        }
        this.moveTargetSkill = var23;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.laserViseOnlyOnNextShoot = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var115: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var117: Int = input9.get(inPos9);
        if (var117 == 128) {
            var117 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.impulseDir = var117;
    }

    public static function __anon_30260(arg0: __ClosureCtx_15468, dir: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var anyBullet: Bool;
        var var55: en.mob.boss.giant.HandBase;
        var shootGrid2: en.mob.boss.giant.HandBase.ShootGridPattern;
        var shootGridHei2: Int;
        var var57: en.mob.boss.giant.HandBase;
        var shootGrid3: en.mob.boss.giant.HandBase.ShootGridPattern;
        var var60: en.mob.boss.giant.HandBase;
        var shootGrid4: en.mob.boss.giant.HandBase.ShootGridPattern;
        var delay: Float;
        var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).cd;
        var var38: Float = Math.ffloor(Math.POSITIVE_INFINITY * (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1082130432);
        if (get3 == null || var38 >= get3.frames || !false) {
            if (var38 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var38;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1082130432, var38);
                    cd3.fastCheck.set(1082130432, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        var speed: Null<Float> = (switch (arg0) { case __ClosureCtx_15468.Ctx(_, _, _, __param, _): __param; }).props.speed;
        var delayQ: Float = 1.0 / cast(speed, Float);
        var maxDelay: Float = 0.0;
        var shootGridWid: Int = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).shootGrid.wid;
        for (sx in 0...shootGridWid) {
            anyBullet = false;
            var55 = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; });
            shootGrid2 = var55.shootGrid;
            shootGridHei2 = var55.shootGrid.hei;
            for (sy in 0...shootGridHei2) {
                var57 = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; });
                shootGrid3 = var57.shootGrid;
                if (var57.shootGrid.get(sx, sy)) {
                    anyBullet = true;
                    break;
                }
            }
            if (!anyBullet) {
                continue;
            }
            var60 = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; });
            shootGrid4 = var60.shootGrid;
            delay = (var60.shootGrid.wid - 1 - sx) * delayQ;
            if (maxDelay < delay) {
                maxDelay = delay;
            }
            (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).delayer.addS("shootBall", () -> {
        var a: tool.atk.AttackData;
        var b: en.bu.MagicBall;
        var bSpr: HSprite;
        (switch (arg0) { case __ClosureCtx_15468.Ctx(_, _, _, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var shootGridHei: Int = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).shootGrid.hei;
        for (sy in 0...shootGridHei) {
            if ((switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).shootGrid.get(sx, sy)) {
                a = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15468.Ctx(_, _, _, __param, _): __param; }).power, null);
                b = new en.bu.MagicBall((switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }), a, (switch (arg0) { case __ClosureCtx_15468.Ctx(_, _, __param, _, _): __param; }), cast(speed, Float), 16737860);
                b.init();
                b.dx = (switch (arg0) { case __ClosureCtx_15468.Ctx(_, __param, _, _, _): __param; }) * (cast(speed, Float) / 30.0);
                b.dy = 0.0;
                b.initOrigin(((switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).cy - (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).shootGrid.hei + sy + 1.3) * 24.0);
                (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; })._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, (switch (arg0) { case __ClosureCtx_15468.Ctx(_, __param, _, _, _): __param; }), null, null, null);
                b.maxDist = 384.0;
                b.tail = en.BulletTail.Line(16737860, 1.0, null);
                bSpr = b.spr;
                bSpr.posChanged = true;
                bSpr.scaleX = 1.0;
                bSpr.posChanged = true;
                bSpr.scaleY = 1.0;
                b.ignoreWalls = true;
            }
        }
        return;
    }, delay);
        }
        (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).delayer.addS("shootBall", function() {
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1082130432);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_15468.Ctx(_, _, _, __param, _): __param; }).lockAiAfter);
        (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).delayer.addS("resetAction", (switch (arg0) { case __ClosureCtx_15468.Ctx(__param, _, _, _, _): __param; }).resetAction, (switch (arg0) { case __ClosureCtx_15468.Ctx(_, _, _, __param, _): __param; }).lockAiAfter);
    }, maxDelay);
    }

    public static function __anon_30277(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_30278(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }
}
