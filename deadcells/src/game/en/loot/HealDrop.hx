// This file has been completely decompiled.
package en.loot;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class HealDrop extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, healPct: Float): en.loot.HealDrop {
        var e: en.loot.HealDrop = new en.loot.HealDrop(lvl, x, y, healPct);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [53189, 35645, 38538];

    public var dr: Float;
    public var healPct: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, healPct: Float) {
        super(lvl, x, y);
        this.healPct = healPct;
        this.magnetDist = 3.0;
        this.tailColor = 16749082;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = false;
        this.needSightToMagnet = false;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(371195904, 0.6 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(455081984, (1.0 + Math.random()) * this.cd.baseFps, false);
        this.radius = 4.0;
        this.hei = 4.0;
        this.dy = -(0.9 + Math.random() * 0.09999999999999998);
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.HealDrop);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "redPotionSmall", 0.5, 0.5, null, null, null, null);
        super.setDepth(Const.DP_FOREGROUND);
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var17: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            var var55: LibGroup;
            if (groupName2 == null) {
                var55 = lib2.currentGroup;
            } else {
                var55 = lib2.groups.get(groupName2);
            }
            var var60: Int = (var17 == null ? Std.random : var17)(var55.frames.length);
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
                    var pivot2: SpritePivot;
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName2 != null && groupName2 != spr2.groupName) {
                spr2.groupName = groupName2;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib4: SpriteLib;
                lib4 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var var84: LibGroup;
                if (groupName3 == null) {
                    var84 = lib4.currentGroup;
                } else {
                    var84 = lib4.groups.get(groupName3);
                }
                spr2.group = var84;
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName4: String;
                groupName4 = spr2.groupName;
                var var88: LibGroup;
                if (groupName4 == null) {
                    var88 = lib3.currentGroup;
                } else {
                    var88 = lib3.groups.get(groupName4);
                }
                var var91: FrameData;
                if (var88 == null) {
                    var91 = null;
                } else {
                    var91 = var88.frames[var60];
                }
                spr2.frameData = var91;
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
        }
        var spr3: HSprite = this.spr;
        var var137: Float = Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        spr3.posChanged = true;
        spr3.rotation = var137;
        this.dr = (0.4 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
    }

    public override function onDropAsLoot(): Void {
        super.onDropAsLoot();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/drop_food.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        this.dr *= -0.3;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation *= 0.75;
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 1.0;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(459276288, 99999.0 * this.cd.baseFps, false);
        if (!this.cd._hasSetF(461373440, 99999.0 * this.cd.baseFps, false)) {
            this.dy = -(0.15 + Math.random() * 0.05000000000000002);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.fastCheck.exists(455081984) && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(455081984, (0.7 + Math.random() * 0.5) * this.cd.baseFps, false);
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
        if (!this.cd.fastCheck.exists(459276288)) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.y -= 8.0;
        } else {
            var dr2: Float = this.dr;
            var sprRotation: Float = this.spr.rotation;
            var var80: Float = 0.0;
            while (var80 < -3.141592653589793) {
                var80 += 6.283185307179586;
            }
            while (var80 > 3.141592653589793) {
                var80 -= 6.283185307179586;
            }
            var var86: Float = sprRotation;
            while (var86 < -3.141592653589793) {
                var86 += 6.283185307179586;
            }
            while (var86 > 3.141592653589793) {
                var86 -= 6.283185307179586;
            }
            var var92: Float = var80 - var86;
            while (var92 < -3.141592653589793) {
                var92 += 6.283185307179586;
            }
            while (var92 > 3.141592653589793) {
                var92 -= 6.283185307179586;
            }
            this.dr = dr2 + var92 * 0.15;
        }
        this.dr *= Math.pow(0.94, super.get_tmod());
        var spr3: HSprite = this.spr;
        var var110: Float = this.spr.rotation + this.dr * super.get_tmod();
        while (var110 < -3.141592653589793) {
            var110 += 6.283185307179586;
        }
        while (var110 > 3.141592653589793) {
            var110 -= 6.283185307179586;
        }
        spr3.posChanged = true;
        spr3.rotation = var110;
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        var var22: Float = h.maxLife * this.healPct;
        new pow.Heal(h, Const.getIdealMobTier(Std.int((var22 > 0.0 ? var22 + 0.5 : (var22 < 0.0 ? var22 - 0.5 : 0.0)))), null, null);
        this._level.fx.pickUpLeech((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.HealDrop.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.HealDrop.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var dr2: Float = this.dr;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), dr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dr2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var healPct2: Float = this.healPct;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), healPct2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, healPct2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("healPct");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.HealDrop.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.healPct = float2;
    }
}
