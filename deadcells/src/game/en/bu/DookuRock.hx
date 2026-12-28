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
        super.init();
        this.tw.create_(
            function(): Dynamic { return this.sprAlpha; },
            function(value: Dynamic): Void { this.set_sprAlpha(cast(value, Float)); },
            cast 0, 1.0, null, 250.0
        );
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "towerProjectile", 0.5, 0.5, Const.DP_FOREGROUND_FX, null, null, null);
        var spr2: HSprite = this.spr;
        var rtLib:SpriteLib = null;
        var rtRandom = Std.random;
        var lib2: SpriteLib = spr2.lib;
        var rtFrame = 0;
        if (rtFrame < 0 || !lib2.groups.exists("towerProjectile") || (lib2.groups.get("towerProjectile") : LibGroup).frames.length <= rtFrame) {
            throw "Unknown group " + "towerProjectile";
        }
        var var60: Int = (rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("towerProjectile") : LibGroup).frames.length);
                spr2.set(rtLib, "towerProjectile", var60);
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
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var26: Float = spr2.rotation + this.rotationSpeed * super.get_tmod();
        spr2.posChanged = true;
        spr2.rotation = var26;
        if (!this.cd._hasSetF(1648361472, 0.03 * this.cd.baseFps, false)) {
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
