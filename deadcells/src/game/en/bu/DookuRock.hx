// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class DookuRock extends en.Bullet {
    public static var __eclids: Array<Int> = [57876, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.DookuRock);

    public var rotationSpeed: Float;

    public function new(from: Entity, atk: tool.atk.AttackData) {
        this.rotationSpeed = 0.0;
        super(from, atk, Math.PI * 0.5, 0.8, null);
        this.noCounterBullet = true;
        this.noParry = true;
        this.pierceCount += 999;
        this.radius = 6.0;
        this.maxDist = 1680.0;
        this.ignoreWalls = false;
        super.set_easeSpritePos(true);
        this.isAlwaysUpdated = true;
        this.hasGravity = true;
        this.frict = 1.0;
        this.switchToMagicOnPierce = false;
        this.rotationSpeed = (0.07 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
    }

    public override function init(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        super.init();
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 0, 1.0, 250.0);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var86: LibGroup;
        var var90: LibGroup;
        var var33: FrameData;
        super.initGfx();
        super.initSprite(this._level.slib, "towerProjectile", 0.5, 0.5, Const.DP_FOREGROUND_FX, null, null, null);
        var spr2: HSprite = this.spr;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("towerProjectile") || (lib2.groups.get("towerProjectile") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "towerProjectile";
        }
        var var60: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("towerProjectile") : LibGroup).frames.length);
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
        if (spr2.groupName != "towerProjectile") {
            spr2.groupName = "towerProjectile";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var86 = lib4.currentGroup;
            } else {
                var86 = lib4.groups.get(groupName2);
            }
            spr2.group = var86;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var90 = lib3.currentGroup;
            } else {
                var90 = lib3.groups.get(groupName3);
            }
            if (var90 == null) {
                var33 = null;
            } else {
                var33 = var90.frames[var60];
            }
            spr2.frameData = var33;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var60)';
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
            spr2.setFrame(var60);
        } else {
            spr2.setEmptyTexture();
        }
        var var129: Null<Float> = 0.5;
        if (var129 == null) {
            var129 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(9237234, 1.2 * cast(var129, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 8, 23:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function setSpriteTransform(): Void {
    }

    public override function onHitWall(): Void {
    }

    public override function blockOnCollision(): Void {
        for (pf in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<en.inter.DookuBreakableFloor>)) {
            if (this.cx >= pf.get_leftX() - 1 && this.cx <= pf.get_rightX() + 1) {
                this.onTouchDookuBreakableFloor(pf);
            }
        }
        super.destroy();
    }

    public function onTouchDookuBreakableFloor(pf: en.inter.DookuBreakableFloor): Void {
        pf.addForce(0.2);
        this._level.fx.wallFragmentExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 1.0, 1997013);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 7.199999999999999, 1997013, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/enm/purpleDLC_dookuBeast_wallRocks_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var26: Float = spr2.rotation + this.rotationSpeed * super.get_tmod();
        spr2.posChanged = true;
        spr2.rotation = var26;
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1648361472)) {
            var11 = true;
        } else {
            var var5: Float = Math.ffloor(var28 * 1000.0);
            var5 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1648361472);
            if (get2 == null || !(var5 < get2.frames) || !false) {
                if (var5 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var5;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1648361472, var5);
                        cd2.fastCheck.set(1648361472, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var os: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16737860, 0.3, 0.3);
            os.posChanged = true;
            os.rotation = this.spr.rotation;
            os.onKill = function() {
        os.posChanged = true;
        os.rotation = 0.0;
    };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuRock.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.DookuRock.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rotationSpeed2: Float = this.rotationSpeed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), rotationSpeed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, rotationSpeed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rotationSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.DookuRock.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.rotationSpeed = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rotationSpeed = float;
    }
}
