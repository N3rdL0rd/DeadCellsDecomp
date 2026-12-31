// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.data.GetText;

class ForceField extends en.Interactive {
    public static var __eclids: Array<Int> = [47407, 47977, 38538];

    @:s public var closed: Bool;
    @:s public var cHei: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, startClosed: Bool) {
        super(lvl, x, y);
        this.closed = false;
        this.radius = 12.0;
        this.cHei = 1;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int;
            cx2 = this.cx;
            var n: Int;
            n = this.cy - this.cHei;
            if (levelMap.hasCollEq(cx2, n, 225, 1) || this.cy - this.cHei <= 0) {
                break;
            }
            this.cHei++;
        }
        this.hei = this.cHei * 24;
        this.isAlwaysUpdated = true;
        this.triggerability = Triggerability.Always;
        super.disableAllPhysics();
        this.applyCollisions();
        if (startClosed) {
            this.close(false);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this._level.game.isScoring()) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.rType == "ScoreDoor" && this.closed) {
                HUD.ME.minimap.track(this, 14300965, "minimapMagicGate", null, null, null, null, null);
            }
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (this.closed) {
            this.open();
        } else {
            this.close(null);
        }
    }

    public function applyCollisions(): Void {
        var cHei: Int = this.cHei;
        for (d in 0...cHei) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var c: Int;
            c = levelMap.collisions[this.cx + (this.cy - d) * levelMap.wid];
            c = c & -3;
            c = (this.closed ? c | 1 : c & -2);
            c = c & -5;
            c = c | 32;
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            levelMap2.collisions[this.cx + (this.cy - d) * levelMap2.wid] = c;
        }
    }

    public function open(): Void {
        if (!this.closed) {
            return;
        }
        this.closed = false;
        this.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        var cHei: Int = this.cHei;
        for (d in 0...cHei) {
            this._level.fx.columnWallOpening((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (0.5 + d) * 24.0, 5988300);
        }
        if (this._level.game.isScoring()) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.rType == "ScoreDoor") {
                HUD.ME.minimap.stopTracking(this);
            }
        }
    }

    public function close(feedbacks: Null<Bool> = true): Void {
        if (this.closed) {
            return;
        }
        this.closed = true;
        this.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        if (cast(feedbacks, Bool)) {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventOn((cast loader.loadCache("sfx/enm/enm_behemoth_barrierspop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            this._level.fx.columnWallClosing((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cHei * 24, 5988300);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.closed && !this.cd._hasSetS(1006632960, 0.06, false)) {
            this._level.fx.columnWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cHei * 24, 5098971, 4542635);
        }
        var flag: Bool;
        if (this._level.game.isScoring() && !this._level.game.scoring.endOpened && !this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 2.0;
        } else {
            flag = false;
        }
        if (flag && !this.cd._hasSetS(520093696, 99999.0, false)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var inlineL113: String = GetText.inlineL113(Lang.t, "Il y a sûrement quelque part un moyen d'ouvrir cette barrière...", null);
            if (gameHero2.life > 0 && !gameHero2.destroyed) {
                gameHero2.say(inlineL113, null, null, null);
                if (gameHero2.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = gameHero2.cd;
                    var cd5: tool.Cooldown;
                    cd5 = gameHero2.cd;
                    var get4: tool.Cooldown.ToolCdInst;
                    get4 = gameHero2.cd.fastCheck.get(226492416);
                    var frames: Float = (get4 == null ? 0.0 : get4.frames);
                    cd4._setF(226492416, frames / gameHero2.cd.baseFps * 0.7 * cd5.baseFps, false);
                    gameHero2.lastSay.hideBg();
                    gameHero2.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var gameHero3: en.Hero = this._level.game.hero;
            var value5: Float;
            if (gameHero3 == null) {
                value5 = 99999.0;
            } else {
                var value6: Float;
                if (gameHero3 == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    value7 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                    var value8: Float;
                    value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                    value6 = value7 * value7 + value8 * value8;
                }
                value5 = Math.sqrt(value6);
            }
            if (value5 > 4.0) {
                var cd6: tool.Cooldown;
                cd6 = this.cd;
                cd6._unsetK(520093696);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ForceField.__eclids;
    }
}
