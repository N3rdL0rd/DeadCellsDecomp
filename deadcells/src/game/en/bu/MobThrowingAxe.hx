// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MobThrowingAxe extends en.Bullet {
    public static var __eclids: Array<Int> = [55674, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.MobThrowingAxe);

    public var rot: Float;
    public var rotDir: Int;
    public var accel: Float;
    public var comingBack: Bool;
    public var retinas: Array<HSprite>;

    public function new(from: en.Mob, atk: tool.atk.AttackData, throwDir: Int, dCase: Float) {
        super(from, atk, (throwDir == 1 ? 0.0 : 3.14), 0.5, null);
        this.comingBack = false;
        this.pierceCount += 999;
        this.radius = 19.200000000000003;
        this.maxDist = dCase * 24.0;
        this.accel = 0.05;
        this.frict = 0.94;
        this.hitFrequency = 0.1;
        this.autoSetDir = false;
        var var26: Int = (throwDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var26) {
            this.onDirChange(var26);
        }
        this.dir = var26;
        this.rotDir = throwDir;
        this.switchToMagicOnPierce = false;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function init(): Void {
        super.init();
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var28: LibGroup;
        var var88: LibGroup;
        var var33: FrameData;
        var var148: Null<Int>;
        var var150: Null<Float>;
        var var152: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "axe") {
            spr2.groupName = "axe";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var28 = lib3.currentGroup;
            } else {
                var28 = lib3.groups.get(groupName2);
            }
            spr2.group = var28;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var88 = lib2.currentGroup;
            } else {
                var88 = lib2.groups.get(groupName3);
            }
            if (var88 == null) {
                var33 = null;
            } else {
                var33 = var88.frames[0];
            }
            spr2.frameData = var33;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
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
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        this.rot = this.spr.rotation;
        var m: en.Mob = (cast this.parent : en.Mob);
        if (m._infos == null) {
            m._infos = Data.mob.byId.get(m.type);
        }
        var glowInnerColor2: Null<Int> = m._infos.glowInnerColor;
        if (m._infos == null) {
            m._infos = Data.mob.byId.get(m.type);
        }
        super.setGlowColor(cast(glowInnerColor2, Int), m._infos.glowOuterColor, null, null);
        var var142: Array<HSprite> = ([] : Array<HSprite>);
        var142[2] = cast null;
        this.retinas = var142;
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var148 = 0;
            var150 = 0.5;
            var152 = 0.5;
            if (var152 == null) {
                var152 = 0.0;
            }
            if (var150 == null) {
                var150 = 0.0;
            }
            if (var148 == null) {
                var148 = 0;
            }
            e = new HSprite(Assets.gameElements, "axe", var148, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var150, Float);
            ePivot.centerFactorY = cast(var152, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
            this.retinas[i] = e;
            e.posChanged = true;
            e.scaleX = this.rotDir;
            e.alpha = 0.2 + 0.35 * (1.0 - i / (this.retinas.length - 1));
            e.blendMode = h2d.BlendMode.Add;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function onHitWall(): Void {
        var var30: Float;
        var var37: Float;
        var var20: LevelMap;
        if (this.comingBack && !this.cd.fastCheck.exists(-2078277632)) {
            super.block(false);
            return;
        }
        this.comeBack();
        this.dx = 0.0;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/hit_blade.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var30 = this.spr.x;
        } else {
            var30 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var37 = this.spr.y;
        } else {
            var37 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var30, var37, 0.5, null, null);
        while (true) {
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(cx2 < 0 || cx2 >= var20.wid || cy2 < 0 || cy2 >= var20.hei || var20.collisions[cx2 + cy2 * var20.wid] & 1 != 0)) {
                break;
            }
            this.xr = (this.dir == -1 ? 0.9 : 0.1);
            this.cx += this.dir;
        }
    }

    public function comeBack(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.comingBack) {
            return;
        }
        var var18: Int = (this.dir * -1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var18) {
            this.onDirChange(var18);
        }
        this.dir = var18;
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2078277632);
        if (get2 == null || var25 >= get2.frames || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2078277632, var25);
                    cd2.fastCheck.set(-2078277632, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.comingBack = true;
    }

    public override function reachMaxDist(): Void {
        this.comeBack();
    }

    public override function postUpdate(): Void {
        var var25: HSprite;
        var var28: Float;
        var var36: Float;
        var var44: HSprite;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX = this.rotDir;
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var25 = this.retinas[i];
            var25.posChanged = true;
            if (this.spr != null) {
                var28 = this.spr.x;
            } else {
                var28 = (this.cx + this.xr) * 24.0;
            }
            var25.x = var28;
            var25.posChanged = true;
            if (this.spr != null) {
                var36 = this.spr.y;
            } else {
                var36 = (this.cy + this.yr) * 24.0;
            }
            var25.y = var36;
            var44 = this.retinas[i];
            var44.posChanged = true;
            var44.rotation = this.rot - 3 * (i + 1) / this.retinas.length * this.rotDir;
        }
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        var var23: Bool;
        var var27: Float;
        var var29: Float;
        var var36: Float;
        var var49: Float;
        var var14: Bool;
        super.fixedUpdate();
        this.dx += this.dir * this.accel;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var23 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var23 = false;
        }
        if (var23 && this.comingBack) {
            var parent3: Entity = this.parent;
            if (parent3 == null) {
                var27 = 99999.0;
            } else {
                if (parent3 == null) {
                    var29 = 99999.0;
                } else {
                    var36 = this.cx + this.xr - (parent3.cx + parent3.xr);
                    var49 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent3.cy + parent3.yr - 0.020833333333333332 * parent3.hei);
                    var29 = var36 * var36 + var49 * var49;
                }
                var27 = Math.sqrt(var29);
            }
            var14 = var27 <= 1.3;
        } else {
            var14 = false;
        }
        if (var14 && !this.parent.isUnconscious()) {
            if (this.parent.affects[23].length <= 0) {
                (cast this.parent : en.mob.AxeThrower).onCatch(this);
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MobThrowingAxe.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.MobThrowingAxe.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rotDir2: Int = this.rotDir;
        if (rotDir2 >= 0 && rotDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rotDir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rotDir2);
            @:privateAccess out4.pos += 4;
        }
        var accel2: Float = this.accel;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), accel2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, accel2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var var62: Int = (this.comingBack ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var62;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rotDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("accel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("comingBack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.MobThrowingAxe.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rotDir = var10;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.accel = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.comingBack = input3.get(inPos3) != 0;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
