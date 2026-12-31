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
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "guillainThiefPileofGold", 0.5, cast 1, dpRoomMain, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16767334, cast 1, 0.25);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            var life: Int = this.life;
            var lAudio: LevelAudio;
            var random: Int;
            var bankGoldpileHit: hxd.res.Sound;
            switch (life) {
                case 1, 2, 3:
                    this.dropLoot(90, 10);
                    this._level.fx.hitLooseGold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a.source.dir, 15, 25);
                    lAudio = this._level.lAudio;
                    random = Std.random(2);
                    bankGoldpileHit = switch (random) {
                        case 0: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_goldpile_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound);
                        case 1: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_goldpile_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound);
                        default: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_goldpile_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    }
                    lAudio.playEventAt(bankGoldpileHit, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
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
        this._level.fx.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15704666, 8859423, this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0);
        var lAudio: LevelAudio = this._level.lAudio;
        var random: Int = Std.random(4);
        var itemBreak: hxd.res.Sound = switch (random) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio.playEventAt(itemBreak, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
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
        var n: Int = dropNumber - 1;
        while (i < n) {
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
}
