// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class FlipPF extends en.LevelTrap {
    public static var __eclids: Array<Int> = [62377, 41441, 38538];

    @:s public var xLeft: Int;
    @:s public var xRight: Int;
    @:s public var closed: Bool;

    public function new(level_: pr.Level, cx: Int, cy: Int, width: Int) {
        this.xLeft = cx;
        this.xRight = cx + width - 1;
        var posX: Int = cx + Std.int(width / 2);
        super(level_, posX, cy);
        this.xr = (width % 2 == 0 ? 0.0 : 0.5);
        this.yr = 0.5;
        this.closed = true;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        levelMap.removeSpot(14, this.xLeft, cy);
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        levelMap2.removeSpot(15, this.xRight, cy);
        var spY: Int = cy + 1;
        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
        levelMap3.removeSpot(14, this.xLeft, spY);
        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
        levelMap4.removeSpot(15, this.xRight, spY);
        spY = cy + 2;
        var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
        levelMap5.removeSpot(14, this.xLeft, spY);
        var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
        levelMap6.removeSpot(15, this.xRight, spY);
        var n: Int = this.xRight + 1;
        for (x in this.xLeft...n) {
            var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
            levelMap7.addSpot(25, x, cy - 1);
            var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
            levelMap8.addSpot(25, x, cy);
        }
        this.setCollisionState(true);
    }

    public function get_width(): Int {
        return this.xRight - this.xLeft + 1;
    }

    public override function init(): Void {
        super.init();
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null && hero.heroSignals != null) {
            hero.heroSignals.landSignal.add(this.onHeroLand, null, null, null);
        }
        pr.Game.ME.gameSignals.heroInitDone.add(this.onHeroInitDone, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null) {
            hero.heroSignals.landSignal.remove(this.onHeroLand);
        }
        pr.Game.ME.gameSignals.heroInitDone.remove(this.onHeroInitDone);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "unstablePlatformPurple", 0.5, 0.5, null, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "closePF") {
            this.close();
        } else {
            if (k == "openPF") {
                this.open();
            }
        }
    }

    public function onHeroInitDone(hero: en.Hero): Void {
        hero.heroSignals.landSignal.add(this.onHeroLand, null, null, null);
    }

    public function onHeroLand(height: Float): Void {
        var hero: en.Hero = pr.Game.ME.hero;
        if (this.closed && hero != null && hero.cx >= this.xLeft && this.xRight >= hero.cx && hero.cy == this.cy - 1) {
            var cd2: tool.Cooldown = this.cd;
            if (!cd2.fastCheck.exists(794820608)) {
                cd2._setF(794820608, 10.0, false);
            }
        }
    }

    public function open(): Void {
        this.closed = false;
        this.setCollisionState(false);
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.rotation; }, function(_setV: Dynamic) {
        var arg0Spr: HSprite = this.spr;
        arg0Spr.rotation = cast(_setV, Float);
    }, null, this.spr.rotation + Math.PI, TType.TElasticStart, 900.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(937426944, this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/purpleDLC_rotatingPlatform.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function close(): Void {
        this.closed = true;
        this.setCollisionState(true);
    }

    public function setCollisionState(closed: Bool): Void {
    for (x in 0...this.get_width()) {
        var m:LevelMap = this._level == null ? null : this._level.map;
        var c:Int = m.collisions[this.xLeft + x + this.cy * m.wid];
        var nc:Bool = !closed;
        var c1:Int = nc ? c | 4 : c & -5;
        c1 = c1 | 32;
        c1 = c1 & -9;
        c1 = closed ? c1 | 2 : c1 & -3;
        if (closed) {
            c1 = c1 | 1;
            c = c1;
        } else {
            c1 = c1 & -2;
            c = c1;
        }
        var m2:LevelMap = this._level == null ? null : this._level.map;
        m2.collisions[this.xLeft + x + this.cy * m2.wid] = c;
    }
    if (closed) {
        if (!((this._level == null ? null : this._level.map)).hasColl(this.xLeft - 1, this.cy)) {
            (this._level == null ? null : this._level.map).addSpot(15, this.xLeft - 1, this.cy);
            (this._level == null ? null : this._level.map).addSpot(15, this.xLeft - 1, this.cy + 1);
            (this._level == null ? null : this._level.map).addSpot(15, this.xLeft - 1, this.cy + 2);
        }
        if (!((this._level == null ? null : this._level.map)).hasColl(this.xRight + 1, this.cy)) {
            (this._level == null ? null : this._level.map).addSpot(14, this.xRight + 1, this.cy);
            (this._level == null ? null : this._level.map).addSpot(14, this.xRight + 1, this.cy + 1);
            (this._level == null ? null : this._level.map).addSpot(14, this.xRight + 1, this.cy + 2);
        }
    } else {
        (this._level == null ? null : this._level.map).removeSpot(14, this.xLeft - 1, this.cy);
        (this._level == null ? null : this._level.map).removeSpot(15, this.xRight + 1, this.cy);
        (this._level == null ? null : this._level.map).removeSpot(14, this.xLeft - 1, this.cy + 1);
        (this._level == null ? null : this._level.map).removeSpot(15, this.xRight + 1, this.cy + 1);
        (this._level == null ? null : this._level.map).removeSpot(14, this.xLeft - 1, this.cy + 2);
        (this._level == null ? null : this._level.map).removeSpot(15, this.xRight + 1, this.cy + 2);
    }
}

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.FlipPF.__eclids;
    }
}
