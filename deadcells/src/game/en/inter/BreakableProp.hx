// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class BreakableProp extends en.Interactive {
    public static var __eclids: Array<Int> = [38950, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableProp);

    public var value: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, v: Int) {
        this.value = v;
        super(lvl, x, y);
        this.hasEntityTouchChecks = false;
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 19.200000000000003;
        this.baseWeight = 0.0;
        super.initLife(1.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(21, 99999.0, 0.0, null);
        this.onScreenPadding = 50;
        this.bumpResistance = 1.0;
        this.permanentAffects = true;
    }

    public override function isInQuadTree(): Bool {
        return true;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var var65: LibGroup;
        var pivot2: SpritePivot;
        var lib4: SpriteLib;
        var groupName3: String;
        var var94: LibGroup;
        var lib3: SpriteLib;
        var groupName4: String;
        var var98: LibGroup;
        var var101: FrameData;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_BACK_DECO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "breakable", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var24: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            if (groupName2 == null) {
                var65 = lib2.currentGroup;
            } else {
                var65 = lib2.groups.get(groupName2);
            }
            var var70: Int = (var24 == null ? Std.random : var24)(var65.frames.length);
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
                lib4 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var94 = lib4.currentGroup;
                } else {
                    var94 = lib4.groups.get(groupName3);
                }
                spr2.group = var94;
                lib3 = spr2.lib;
                groupName4 = spr2.groupName;
                if (groupName4 == null) {
                    var98 = lib3.currentGroup;
                } else {
                    var98 = lib3.groups.get(groupName4);
                }
                if (var98 == null) {
                    var101 = null;
                } else {
                    var101 = var98.frames[var70];
                }
                spr2.frameData = var101;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var70)';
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
                spr2.setFrame(var70);
            } else {
                spr2.setEmptyTexture();
            }
        }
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

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (floors >= 0.3) {
            tool.atk.AttackUtils.createFromHeroAndHit(null, 500, -1, this);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16708028, cast 1, 0.25);
    }

    public override function onDie(): Void {
        var var11: Null<Int>;
        var var96: Int;
        var stackVal: Int;
        var var101: Int;
        var cval: Int;
        var e: en.Loot;
        var var109: Float;
        var fx2: Fx = this._level.fx;
        var var32: Float = this.cx + this.xr;
        var var43: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
        if (this.lastAtkData != null) {
            var11 = this.lastAtkData.dirSourceToTarget();
        } else {
            var11 = 0;
        }
        fx2.jarExplosion(var32 * 24.0, var43, 15704666, 8859423, var11);
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var19: hxd.res.Sound = switch (random2) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var19, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        if (this.value > 0) {
            var n: Int = 18 + Std.random(8);
            var var92: Float = this.value / n;
            if (var92 > 0.0) {
                var96 = Std.int(var92 + 0.5);
                stackVal = (var96 < var92 ? var96 + 1 : var96);
            } else {
                if (var92 < 0.0) {
                    var101 = Std.int(var92 - 0.5);
                    stackVal = (var101 < var92 ? var101 + 1 : var101);
                } else {
                    stackVal = 0;
                }
            }
            var remain: Int = this.value;
            var i: Int = 0;
            while (remain > 0) {
                if (remain >= stackVal) {
                    cval = stackVal;
                } else {
                    cval = remain;
                }
                e = en.Loot.create(LootType.MoneyGold(cval), this._level, this.cx, this.cy);
                var109 = i;
                e.lockFor(0.05 * var109 + Math.random() * 0.15 * (Std.random(2) * 2 - 1));
                if (this.lastAtkData != null && this.lastAtkData.source != null && Std.is(this.lastAtkData.source, en.Hero)) {
                    e.allocateTo(this.lastAtkData.source);
                }
                remain -= cval;
                i++;
            }
        }
        super.onDie();
    }

    public override function fixedUpdate(): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var19: tool.LevelAreaAffect;
        this.dx = 0.0;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = (0.4 + Math.random() * 0.6) * this.cd.baseFps;
        if (cd2.fastCheck.exists(478150656)) {
            var10 = true;
        } else {
            var var33: Float = Math.ffloor(var29 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(478150656);
            if (get2 == null || var33 >= get2.frames || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(478150656, var33);
                        cd2.fastCheck.set(478150656, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var var16: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (cx2 >= 0 && cx2 < var16.map.wid && cy2 >= 0 && cy2 < var16.map.hei) {
                var19 = var16.fastAoeAccess[cx2 + cy2 * var16.map.wid];
            } else {
                var19 = null;
            }
            if (var19 != null && var19.a == 88) {
                super.kill();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableProp.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BreakableProp.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var value2: Int = this.value;
        if (value2 >= 0 && value2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = value2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), value2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("value");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableProp.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.value = var8;
    }
}
