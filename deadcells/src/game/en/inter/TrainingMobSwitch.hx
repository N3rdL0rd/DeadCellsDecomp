// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TrainingMobSwitch extends en.Interactive {
    public static var __eclids: Array<Int> = [43840, 47977, 38538];

    @:s public var isActivated: Bool;
    public var hasLinkedSpawners: Bool = false;
    public var linkedSpawners: Array<en.inter.TrainingMobSpawnerStatue> = ([] : Array<en.inter.TrainingMobSpawnerStatue>);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "switchMobGlow", null, null, null, null, null, null);
        super.setGlowColor(16744448, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.hasLinkedSpawners) {
            for (spawner in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33156) : Array<en.inter.TrainingMobSpawnerStatue>)) {
                var roomAt: Room;
                if (spawner._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (spawner._level == null ? null : spawner._level.map);
                    roomAt = levelMap.getRoomAt(spawner.cx, spawner.cy);
                }
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                if (roomAt == roomAt2) {
                    this.linkedSpawners.push(spawner);
                }
            }
            this.hasLinkedSpawners = true;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public function disable(): Void {
        this.isActivated = true;
        var spr: HSprite = this.spr;
                spr.set(null, "switchMob");
    }

    public function enable(): Void {
        this.isActivated = false;
        var spr: HSprite = this.spr;
                spr.set(null, "switchMobGlow");
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.fx.activateATSwitch(this, 16744448);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 16744448);
        for (spawner in this.linkedSpawners) {
            if (!spawner.hasSpawned) {
                spawner.spawnMob();
            }
        }
        this.disable();
        this.delayer.addS(null, this.enable, 0.5);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingMobSwitch.__eclids;
    }
}
