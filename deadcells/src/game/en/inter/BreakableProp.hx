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

    @:s public var value: Int;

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
        var dpRoomBackDeco: Int = Const.DP_ROOM_BACK_DECO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "breakable", 0.5, cast 1, dpRoomBackDeco, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName: String = spr.groupName;
            var chooseFrame2: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib: SpriteLib = spr.lib;
            var firstFrame:Int = 0;
                if (groupName == null || firstFrame < 0 || !lib.groups.exists(groupName) || (lib.groups.get(groupName) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName;
            }
            var currentGroup: LibGroup = (groupName == null ? lib.currentGroup : lib.groups.get(groupName));
            var n: Int = (chooseFrame2 == null ? Std.random : chooseFrame2)(currentGroup.frames.length);
                        spr.set(overrideLib, groupName, n);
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
        var value: Float;
        var fx2: Fx = this._level.fx;
        fx2.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15704666, 8859423, (this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0));
        var lAudio: LevelAudio = this._level.lAudio;
        var random: Int = Std.random(4);
        var itemBreak: hxd.res.Sound = switch (random) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio.playEventAt(itemBreak, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        if (this.value > 0) {
            var n: Int = 18 + Std.random(8);
            var value2: Float = this.value / n;
            if (value2 > 0.0) {
                var t: Int = Std.int(value2 + 0.5);
                stackVal = (t < value2 ? t + 1 : t);
            } else {
                if (value2 < 0.0) {
                    var t2: Int = Std.int(value2 - 0.5);
                    stackVal = (t2 < value2 ? t2 + 1 : t2);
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
                value = i;
                e.lockFor(0.05 * value + Math.random() * 0.15 * (Std.random(2) * 2 - 1));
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
            var level2: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var map: level.LevelMap = level2.map;
            var fastAoeAcces: tool.LevelAreaAffect = (cx2 >= 0 && cx2 < map.wid && cy2 >= 0 && cy2 < map.hei ? level2.fastAoeAccess[cx2 + cy2 * level2.map.wid] : null);
            if (fastAoeAcces != null && fastAoeAcces.a == 88) {
                super.kill();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableProp.__eclids;
    }
}
