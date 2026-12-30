// This file has been completely decompiled.
package en.loot;

import level.LevelAudio;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Gem extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, val: Int, combo: Bool = false): en.loot.Gem {
        var e: en.loot.Gem = new en.loot.Gem(lvl, x, y, val, combo);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [17924, 35645, 38538];

    @:s public var value: Int;
    @:s public var fromCombo: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, val: Int, combo: Bool = false) {
        super(lvl, x, y);
        this.value = val;
        this.fromCombo = combo;
        this.magnetDist = cast 7;
        this.tailColor = 16749082;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = false;
        this.needSightToMagnet = false;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        var cd1: tool.Cooldown = this.cd;
        cd1._setF(371195904, Math.random() * 0.25 * cd1.baseFps, false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(455081984, (1.0 + Math.random()) * cd2.baseFps, false);
        this.radius = 4.0;
        this.hei = 4.0;
        this.canBePickedByEntity = true;
        this.dy = -(0.1 + Math.random() * 0.9);
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
    }

    public override function initGfx(): Void { super.initGfx(); super.initSprite(Assets.gameElements, "gem", null, null, null, null, null, null); super.setDepth(Const.DP_FOREGROUND); var spr2: HSprite = this.spr; var var16: ((Int) -> Int) = null; if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) { var lib4: SpriteLib = null; var groupName2: String = spr2.groupName; var var57: ((Int) -> Int) = (var16 == null ? Std.random : var16); var lib2: SpriteLib = spr2.lib; var a: Int = 0; var b: Int = 0; if (groupName2 == null || a < b || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) { throw "Unknown group " + groupName2; } var var53: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2)); var var58: Int = (var57 == null ? Std.random : var57)(var53.frames.length); spr2.set(lib4, groupName2, var58); } var spr3: HSprite = this.spr; var var134: Float = Math.random() * 0.4 * (Std.random(2) * 2 - 1); spr3.rotation = var134; }

    public override function onDropAsLoot(): Void {
        super.onDropAsLoot();
        var lAudio2: LevelAudio = this._level.lAudio;
        var var10: hxd.res.Sound = (Std.random(2) == 0 ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_gold_1.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_gold_2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        lAudio2.playEventAt(var10, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.fastCheck.exists(455081984) && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(455081984, (0.7 + Math.random() * 0.5) * cd2.baseFps, false);
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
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
            cd2._setCd(134217728, 0.05 * this._level.cd.baseFps, false, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/gold_1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Gem.__eclids;
    }

}
