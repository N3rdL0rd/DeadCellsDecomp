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
        super.setAffectS(25, 99999.0);
        super.setAffectS(21, 99999.0);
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
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_BACK_DECO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "breakable", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName2: String = spr2.groupName;
            var var24: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib2: SpriteLib = spr2.lib;
            var firstFrame:Int = 0;
                if (groupName2 == null || firstFrame < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName2;
            }
            var var65: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2));
            var var70: Int = (var24 == null ? Std.random : var24)(var65.frames.length);
                        spr2.set(overrideLib, groupName2, var70);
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
        var stackVal: Int;
        var cval: Int;
        var e: en.Loot;
        var var109: Float;
        var fx2: Fx = this._level.fx;
        fx2.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15704666, 8859423, (this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0));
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
                var t: Int = Std.int(var92 + 0.5);
                stackVal = (t < var92 ? t + 1 : t);
            } else {
                if (var92 < 0.0) {
                    var t2: Int = Std.int(var92 - 0.5);
                    stackVal = (t2 < var92 ? t2 + 1 : t2);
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
        this.dx = 0.0;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        if (!cd2._hasSetF(478150656, (0.4 + Math.random() * 0.6) * cd2.baseFps, false)) {
            var var16: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var map2: level.LevelMap = var16.map;
            var var19: tool.LevelAreaAffect = (cx2 >= 0 && cx2 < map2.wid && cy2 >= 0 && cy2 < map2.hei ? var16.fastAoeAccess[cx2 + cy2 * var16.map.wid] : null);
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
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.value = var8;
    }
}
