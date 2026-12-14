// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class DookuBatBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [12271, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.DookuBatBullet);

    public var theta: Float;
    public var splatters: Bool;
    public var amplitude: Float;
    public var waveFrequency: Float;
    public var cleanDx: Float;
    public var cleanDy: Float;
    public var sprite: HSpriteBE;
    public var baseAng: Float;
    public var alphaTween: Tween;
    public var parentBatch: HSpriteBatch;
    public var activated: Bool;

    public function new(batch: HSpriteBatch, manager: en.DookuBatManager) {
        this.activated = false;
        this.baseAng = 0.0;
        this.splatters = true;
        this.theta = 0.0;
        super(manager, null, 0.0, cast 0, null);
        this.noCounterBullet = true;
        this.noParry = true;
        this.frict = 1.0;
        this.isAlwaysUpdated = false;
        this.parentBatch = batch;
        this.pierceCount += 99999;
        this.ignoreWalls = true;
        this.maxDist = 600.0;
        this.radius = 7.199999999999999;
        this.hitSound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_zmb_dmg.wav", hxd.res.Sound) : hxd.res.Sound);
        this.colLayer = 16;
    }

    public override function init(): Void {
        super.init();
        if (!this.activated) {
            this.deactivate();
        }
    }

    public function initOnPool(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int, amp: Float = 0.15, frequency: Float = 0.09, splatters: Bool = true): Void {
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var var31: Float;
        super.initOrigin(from.get_shootX(), from.get_shootY());
        atk.addTag(7);
        this.atk = atk;
        atk.carrier = this;
        this.maxDist = 600.0;
        var var46: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var46) {
            this.onDirChange(var46);
        }
        this.dir = var46;
        this.splatters = splatters;
        this.amplitude = amp;
        this.waveFrequency = frequency;
        this.isAlwaysUpdated = true;
        this.baseAng = ang;
        var var57: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(var57);
        super.setSurvivalTier(var57);
        super.setTacticTier(var57);
        this.parent = from;
        super.set_team(from._team);
        var var61: Float = Math.cos(ang) * 0.9;
        this.cleanDx = this.dx = var61 * spd;
        var var65: Float = Math.sin(ang) * 0.9;
        this.cleanDy = this.dy = var65 * spd;
        this.sprite.visible = true;
        this.activated = true;
        var tw2: Tweenie = this.tw;
        var var24: (Void -> Dynamic) = () -> this.sprite.a;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = () -> cast(var24(), Float);
        }
        var var26: ((Dynamic) -> Void) = (_setV) -> this.sprite.a = cast(_setV, Float);
        var27 = var26;
        var var28: Null<Float> = cast 0;
        if (null == null) {
            var31 = Math.random();
        } else {
            var31 = (null : () -> Dynamic)();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var25, var27, var28, 1.0, (0.25 + 0.09999999999999998 * var31) * 1000.0);
        this.alphaTween = _tween;
        this.detectsWater = false;
        var sprite2: HSpriteBE = this.sprite;
        if (sprite2._animManager == null) {
            sprite2._animManager = new AnimManager(sprite2);
            if (sprite2.batch != null) {
                sprite2.batch.hasUpdate = true;
            }
            if (sprite2.onAnimManAlloc != null) {
                sprite2.onAnimManAlloc(sprite2._animManager);
            }
        }
        var loop2: AnimManager = sprite2._animManager.play("DLCPurple/batDooku", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.3;
        }
    }

    public function deactivate(): Void {
        this.activated = false;
        this.isAlwaysUpdated = false;
        this.tail = en.BulletTail.None;
        super.removeAllLights(true);
        this.theta = 0.0;
        this.baseAng = 0.0;
        this.dx = 0.0;
        this.dy = 0.0;
        this.atk = null;
        this.sprite.visible = false;
        this.maxDist = 600.0;
        var sprite2: HSpriteBE = this.sprite;
        if (sprite2._animManager == null) {
            sprite2._animManager = new AnimManager(sprite2);
            if (sprite2.batch != null) {
                sprite2.batch.hasUpdate = true;
            }
            if (sprite2.onAnimManAlloc != null) {
                sprite2.onAnimManAlloc(sprite2._animManager);
            }
        }
        sprite2._animManager.stopWithoutStateAnims(null, null);
        if (this.alphaTween != null) {
            this.alphaTween.endWithoutCallbacks();
        }
    }

    public override function initBulletSprite(): Void {
        var assetsFx: SpriteLib = Assets.fx;
        var parentBatch2: HSpriteBatch = this.parentBatch;
        if (0 < 0 || !assetsFx.groups.exists("DLCPurple/batDooku") || (assetsFx.groups.get("DLCPurple/batDooku") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "DLCPurple/batDooku";
        }
        var var17: Null<Int> = (null == null ? Std.random : null)((assetsFx.groups.get("DLCPurple/batDooku") : LibGroup).frames.length);
        if (var17 == null) {
            var17 = 0;
        }
        if (parentBatch2.tile.isDisposed() && assetsFx.pages.length == 1) {
            parentBatch2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(parentBatch2, assetsFx, "DLCPurple/batDooku", var17);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.sprite = hSpriteBE;
    }

    public override function _isOnScreen(): Bool {
        return this.activated;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.sprScaleX = this.sprScaleY = 1.0;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        if (!this.activated) {
            return;
        }
        var eCd: tool.Cooldown = e.cd;
        var var24: Float = 0.05 * e.cd.baseFps;
        if (eCd.fastCheck.exists(1663041536)) {
            var11 = true;
        } else {
            var var28: Float = Math.ffloor(var24 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(1663041536);
            if (get2 == null || var28 >= get2.frames || !false) {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1663041536, var28);
                        eCd.fastCheck.set(1663041536, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (var11) {
            return;
        }
        super.onTouchValidTarget(e);
        if (this.atk.isSuccess()) {
            var var18: Null<Float> = 1.0;
            if (var18 == null) {
                var18 = 1.0;
            }
            super.removeAllLights(true);
            super.createLight(8388608, 1.2 * cast(var18, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        }
    }

    public override function postUpdate(): Void {
        if (!this.activated) {
            return;
        }
        var sprite2: HSpriteBE = this.sprite;
        sprite2.x = (this.cx + this.xr) * 24.0;
        sprite2.y = (this.cy + this.yr) * 24.0;
        var point: h2d.col.Point = new h2d.col.Point(this.cleanDx, this.cleanDy);
        point.normalize();
        var wave: Float = -1.0 * Math.sin(this.theta * this.waveFrequency) * this.amplitude;
        this.dx = this.cleanDx + wave * Math.abs(point.y);
        this.dy = this.cleanDy + wave * Math.abs(point.x);
        this.theta += super.get_tmod();
        var r: Float = this._level.accu * 0.5;
        var lastSprX2: Float = this.lastSprX;
        var var44: Float = (super.get_targetSprPosX() - lastSprX2) * r + lastSprX2;
        this.sprite.x = var44;
        var lastSprY2: Float = this.lastSprY;
        var var48: Float = (super.get_targetSprPosY() - lastSprY2) * r + lastSprY2;
        this.sprite.y = var48;
    }

    public override function fixedUpdate(): Void {
        if (!this.activated) {
            return;
        }
        super.fixedUpdate();
    }

    public override function destroy(): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.destroy();
        if (this.alphaTween != null) {
            this.alphaTween.endWithoutCallbacks();
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        this.deactivate();
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function block(byEntity: Bool): Void {
    }

    public override function setSpriteTransform(): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function reachMaxDist(): Void {
        this.deactivate();
    }

    public override function blockOnCollision(): Void {
        super.blockOnCollision();
        if (this.splatters) {
            Splatter.singleHeavy(this);
        }
    }

    public override function onPierce(): Void {
    }

    public override function getTailColor(): Int {
        return 16711680;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "kill") {
            this.deactivate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuBatBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.DookuBatBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.splatters ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var amplitude2: Float = this.amplitude;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), amplitude2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, amplitude2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var waveFrequency2: Float = this.waveFrequency;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), waveFrequency2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, waveFrequency2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var cleanDx2: Float = this.cleanDx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), cleanDx2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, cleanDx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var cleanDy2: Float = this.cleanDy;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), cleanDy2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, cleanDy2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("splatters");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("amplitude");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("waveFrequency");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("cleanDx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("cleanDy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.DookuBatBullet.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.theta = 0.0;
        this.splatters = true;
        this.baseAng = 0.0;
        this.activated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.splatters = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.amplitude = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.waveFrequency = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.cleanDx = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.cleanDy = float4;
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
    }
}
