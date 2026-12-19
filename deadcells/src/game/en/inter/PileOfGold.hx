// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class PileOfGold extends en.Interactive {
    public static var __eclids: Array<Int> = [43511, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.PileOfGold);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 19.200000000000003;
        this.baseWeight = 0.0;
        super.initLife(4.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        super.setAffectS(26, 99999.0);
        super.setAffectS(21, 99999.0);
        this.bumpResistance = 1.0;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "guillainThiefPileofGold", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var24: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            var var60: LibGroup;
            if (groupName2 == null) {
                var60 = lib2.currentGroup;
            } else {
                var60 = lib2.groups.get(groupName2);
            }
            var var65: Int = (var24 == null ? Std.random : var24)(var60.frames.length);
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
                var var89: LibGroup;
                if (groupName3 == null) {
                    var89 = lib4.currentGroup;
                } else {
                    var89 = lib4.groups.get(groupName3);
                }
                spr2.group = var89;
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName4: String;
                groupName4 = spr2.groupName;
                var var93: LibGroup;
                if (groupName4 == null) {
                    var93 = lib3.currentGroup;
                } else {
                    var93 = lib3.groups.get(groupName4);
                }
                var var96: FrameData;
                if (var93 == null) {
                    var96 = null;
                } else {
                    var96 = var93.frames[var65];
                }
                spr2.frameData = var96;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var65)';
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
                spr2.setFrame(var65);
            } else {
                spr2.setEmptyTexture();
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16767334, cast 1, 0.25);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            var life2: Int = this.life;
            var lAudio2: LevelAudio;
            var random2: Int;
            var var27: hxd.res.Sound;
            switch (life2) {
                case 1, 2, 3:
                    this.dropLoot(90, 10);
                    this._level.fx.hitLooseGold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a.source.dir, 15, 25);
                    lAudio2 = this._level.lAudio;
                    random2 = Std.random(2);
                    var27 = switch (random2) {
                        case 0: (cast hxd.Res.get_loader().loadCache("sfx/inter/bank_goldpile_hit1.wav", hxd.res.Sound) : hxd.res.Sound);
                        case 1: (cast hxd.Res.get_loader().loadCache("sfx/inter/bank_goldpile_hit2.wav", hxd.res.Sound) : hxd.res.Sound);
                        default: (cast hxd.Res.get_loader().loadCache("sfx/inter/bank_goldpile_hit1.wav", hxd.res.Sound) : hxd.res.Sound);
                    }
                    lAudio2.playEventAt(var27, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
                default:
                    this.dropLoot(230, 30);
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEventAt((cast loader.loadCache("sfx/inter/bank_goldpile_hit3.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
                    this._level.fx.hitLooseGold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a.source.dir, null, null);
            }
        }
    }

    public override function onDie(): Void {
        var var11: Null<Int>;
        var fx2: Fx = this._level.fx;
        var var23: Float = this.cx + this.xr;
        var var34: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
        if (this.lastAtkData != null) {
            var11 = this.lastAtkData.dirSourceToTarget();
        } else {
            var11 = 0;
        }
        fx2.jarExplosion(var23 * 24.0, var34, 15704666, 8859423, var11);
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var19: hxd.res.Sound = switch (random2) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var19, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        super.onDie();
    }

    public function drop(amount: Int, speed: Float): Void {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this._level, this.cx, this.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
    }

    public function dropLoot(goldAmount: Int, dropNumber: Int, speed: Float = 0.6): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var var8: Int = dropNumber - 1;
        while (i < var8) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, speed);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, speed);
        }
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PileOfGold.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.PileOfGold.__clid;
    }
}
