// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class Gift extends en.Interactive {
    public static var __eclids: Array<Int> = [26054, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 60.0;
        this.radius = 36.0;
        this.baseWeight = 6.0;
        super.initLife(Std.int(cast 250), null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        this.onScreenPadding = 200;
        this.bumpResistance = 0.8;
        this.frict = 0.6;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx2: Int;
        var n: Int;
        var yr2: Float;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var collision: Int;
        if (this.life > 0 && !this.destroyed) {
            if (this._level != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    cx2 = this.cx;
                    n = this.cy + 1;
                    if (levelMap2.hasColl(cx2, n)) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        if (yr2 >= levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    cx3 = this.cx;
                    cy2 = this.cy;
                    if (cx3 >= 0 && cx3 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei) {
                        collision = levelMap4.collisions[cx3 + cy2 * levelMap4.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
                }
            }
            return false;
        }
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "christmasGift", 0.5, cast 1, dpRoomMain, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
        super.enableBar(12857172, false);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16708028, cast 1, 0.25);
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            super.bump(-(Math.random() * 0.1) * a.dirSourceToTarget(), -(0.1 + Math.random() * 0.1), null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Secouer", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.dx = Math.random() * 0.05 * (Std.random(2) * 2 - 1);
        this.dy = -(0.05 + Math.random() * 0.05);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5 + Math.random() * 0.09999999999999998, null, null);
        this._level.viewport.bumpAng(-1.57, 0.4 + Math.random() * 0.29999999999999993);
    }

    public override function onDie(): Void {
		this._level.game.hero.curse(Std.int(cast 5), null);
		var e: en.inter.GiftSub = new en.inter.GiftSub(this._level, this.cx, this.cy);
		e.init();
		e.xr = this.xr;
		e.yr = this.yr;
		e.dy = -0.3;
		var dirSourceToTarget: Int = (this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : Std.random(2) * 2 - 1);
		e.dx = dirSourceToTarget * (0.2 + Math.random() * 0.2);
		var fx2: Fx = this._level.fx;
		fx2.giftExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15523809, 13640757, (this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0));
		var value: Null<Float> = 0.15;
		var value2: Null<Float> = 0.3;
		if (value2 == null) {
			value2 = 0.1;
		}
		if (value == null) {
			value = 0.35;
		}
		this._level.fx.customMask(5154541, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
		this._level.viewport.shakeS(0.1, 0.3, 0.4);
		var audioRecv = this._level.lAudio;
		var loader: hxd.res.Loader = hxd.Res.get_loader();
		audioRecv.playEventAt((cast loader.loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
		super.onDie();
	}

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Gift.__eclids;
    }
}
