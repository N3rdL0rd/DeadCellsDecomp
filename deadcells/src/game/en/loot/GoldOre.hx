// This file has been completely decompiled.
package en.loot;

import level.LevelAudio;
import libs.Cooldown;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GoldOre extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, val: Null<Int> = 1, combo: Bool = false): en.loot.GoldOre {
        var e: en.loot.GoldOre = new en.loot.GoldOre(lvl, x, y, val, combo);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [19532, 35645, 38538];

    @:s public var value: Int;
    @:s public var fromCombo: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, val: Null<Int> = 1, combo: Bool = false) {
        super(lvl, x, y);
        this.fromCombo = combo;
        this.value = cast(val, Int);
        this.magnetDist = cast 7;
        this.tailColor = 16749082;
        this.needSightToMagnet = false;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        var cd2: tool.Cooldown = this.cd;
        this.cd._setF(455081984, (0.2 + Math.random() * 0.2) * cd2.baseFps, false);
        this.canBePickedByEntity = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "goldNugget", null, null, null, null, null, null);
        super.setDepth(Const.DP_ROOM_BACK);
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

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.fastCheck.exists(455081984)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(455081984, (0.2 + Math.random() * 0.2) * cd2.baseFps, false);
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
    }

    public override function onDropAsLoot(): Void {
        super.onDropAsLoot();
        var lAudio: LevelAudio = this._level.lAudio;
        var dropGold: hxd.res.Sound = (Std.random(2) == 0 ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_gold_1.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_gold_2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        lAudio.playEventAt(dropGold, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        this.pickUpFeedBack();
        if (this.fromCombo) {
            h.addGoldCombo(this.value);
        } else {
            h.addMoney(this.value);
        }
    }

    public override function pickUpByEntity(e: Entity): Void {
        super.pickUpByEntity(e);
        this.pickUpFeedBack(false);
        if (Std.is(e, en.mob.U28_VacuumCleaner)) {
            (cast e : en.mob.U28_VacuumCleaner).pickUp(this.value);
        }
    }

    public override function pickUpFeedBack(isHero: Bool = true): Void {
        super.pickUpFeedBack();
        this._level.fx.pickUpMoney((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        if (isHero && !this._level.cd.fastCheck.exists(134217728)) {
            var cd2: Cooldown = this._level.cd;
            var value: Float = 0.05 * this._level.cd.baseFps;
            cd2._setCd(134217728, value, false, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/gold_1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.GoldOre.__eclids;
    }
}
