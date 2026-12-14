// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class SkulTomb extends en.Interactive {
    public static var __eclids: Array<Int> = [14789, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.SkulTomb);

    public var isBreak: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isBreak = false;
        super(lvl, x, y);
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 19.200000000000003;
        this.baseWeight = 0.0;
        super.initLife(1.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(26, 99999.0, 0.0, null);
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(84, 99999.0, 0.0, null);
        super.setAffectS(21, 99999.0, 0.0, null);
        this.bumpResistance = 1.0;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "update26_CemeteryTombSkul_Clean", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            if (by != null) {
                return !Std.is(by, en.Bullet);
            }
            return true;
        }
        return false;
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (super.canReceiveAttack(a)) {
            return a.hasTag(18);
        }
        return false;
    }

    public override function onDie(): Void {
        var var140: Null<Int>;
        var pivot2: SpritePivot;
        var var37: LibGroup;
        var var169: LibGroup;
        var var42: FrameData;
        if (this.isBreak) {
            return;
        }
        if (this._level.game.user.itemMeta.unlockItem("Skul")) {
            this._level.game.log.blueprint("Skul", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
            this._level.fx.dust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 16777215);
            var var24: Null<Float> = 0.3;
            var var25: Null<Float> = 1.5;
            if (var25 == null) {
                var25 = 0.1;
            }
            if (var24 == null) {
                var24 = 0.35;
            }
            this._level.fx.customMask(16777215, cast(var24, Float), 0.04, cast(var25, Float), cast(var25, Float) * 1.5, null);
        }
        this._level.fx.destroySkullTomb(this, 16777215);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 19.200000000000003, 16777215, null, null);
        var fx2: Fx = this._level.fx;
        var var122: Float = this.cx + this.xr;
        var var136: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
        if (this.lastAtkData != null) {
            var140 = this.lastAtkData.dirSourceToTarget();
        } else {
            var140 = 0;
        }
        fx2.jarExplosion(var122 * 24.0, var136, 15704666, 8859423, var140);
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
        if (spr2.groupName != "update26_CemeteryTombSkul_Broken") {
            spr2.groupName = "update26_CemeteryTombSkul_Broken";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var37 = lib3.currentGroup;
            } else {
                var37 = lib3.groups.get(groupName2);
            }
            spr2.group = var37;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var169 = lib2.currentGroup;
            } else {
                var169 = lib2.groups.get(groupName3);
            }
            if (var169 == null) {
                var42 = null;
            } else {
                var42 = var169.frames[0];
            }
            spr2.frameData = var42;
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
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var55: hxd.res.Sound = switch (random2) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var55, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        this.isBreak = true;
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SkulTomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.SkulTomb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isBreak ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isBreak");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.SkulTomb.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isBreak = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isBreak = input2.get(inPos2) != 0;
    }
}
