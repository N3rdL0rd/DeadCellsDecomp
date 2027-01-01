// This file has been completely decompiled.
package en.inter;

import cine.BankEntering;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.NormalMap;

class BankEntrance extends en.Interactive {
    public static var __eclids: Array<Int> = [65189, 47977, 38538];

    @:s public var isOpen: Bool = false;
    @:s public var isFocused: Bool;
    public var rseed: Rand;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var chestOpenTop: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float = 0.0;
    public var isLock: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.frict = 0.7;
        this.baseWeight = 1000.0;
        this.hei = 64.80000000000001;
        this.activationPriority = 3.0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function init(): Void {
        super.init();
        this.rseed = new Rand(this._level.map.seed);
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var hSprite: HSprite = Assets.common.h_get("chestBasicRockBack", 0, 0.5, 1, __dcNs, __dcNp);
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.gameElements, "U28Bank/chestBankClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var hSprite2: HSprite = Assets.gameElements.h_get("chestBankOpenTop", 0, 0.5, 1, __dcNs, __dcNp);
        this.chestOpenTop = hSprite2;
        this._level.scroller.addChildAt(this.chestOpenTop, Const.DP_ROOM_BACK);
        var chestOpenTop: HSprite = this.chestOpenTop;
        chestOpenTop.x = (this.cx + 1) * 24;
        chestOpenTop.y = (this.cy + 1) * 24;
        this.chestOpenTop.alpha = 0.0;
        var hSprite3: HSprite = Assets.common.h_get("chestBasicRockFront", 0, 0.5, 1, __dcNs, __dcNp);
        this.rockFront = hSprite3;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack: HSprite = this.rockBack;
        rockBack.x = (this.cx + this.xr) * 24.0;
        rockBack.y = (this.cy + this.yr) * 24.0;
        var rockFront: HSprite = this.rockFront;
        rockFront.x = (this.cx + this.xr) * 24.0;
        rockFront.y = (this.cy + this.yr) * 24.0;
        var hSprite4: HSprite = Assets.gameElements.h_get("U28Bank/chestBankRune", 0, 0.715, 0.6, __dcNs, __dcNp);
        this.rune = hSprite4;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var hSprite5: HSprite = Assets.gameElements.h_get("U28Bank/chestBankRuneGlow", 0, 0.71, 0.6, __dcNs, __dcNp);
        this.runeGlow = hSprite5;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(fxMidAddSb, "treasureGodRay", 0, 0.5, 0);
        this.godRays = hSpriteBE;
        this.godRays.x = super.get_headX();
        var levelMap: LevelMap = this.getLevelMap();
        var value: Float = levelMap.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = value * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr: HSprite = this.spr;
                        spr.set(null, "U28Bank/chestBankOpenBottom");
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, Lang.t._("The Bank"), null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t._("Go to the Bank"), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.isLock) {
            by.sayAside(Lang.t._("Cette porte s'ouvrira à la fin des votes en cours."));
            return;
        }
        this._level.game.data.bankEntranceLevel = this._level.map.id;
        var dataBankEntranceLevel: String = this._level.game.data.bankEntranceLevel;
        switch (dataBankEntranceLevel) {
            case "T_PrisonCorrupt":
                this._level.game.data.bankReplacedLevel = "PrisonCorrupt";
            case "T_PrisonDepths":
                this._level.game.data.bankReplacedLevel = "PrisonDepths";
            default:
                var levelAll: Array<Data.Level> = ((Data.level.all));
                var n: Int = 0;
                while (true) {
                    if (n >= levelAll.length) {
                        break;
                    }
                    var idx: Int = n;
                    n++;
                    var lvl: Data.Level = levelAll[idx];
                    var lvlWorldDepth: Int = lvl.worldDepth;
                    var levelById: haxe.ds.StringMap<Dynamic> = Data.level.byId;
                    var get4: Dynamic = levelById.get(this._level.map.id);
                    var level: Data.Level = get4;
                    if (lvlWorldDepth == level.worldDepth + 1 && lvl.group == Data.Level_group.MainLevels) {
                        var user: User = this.getUser();
                        if (user.userStats.hasSeenLevel(lvl.id.toString())) {
                            if (this._level.game.data.bankReplacedLevel == null
                                || (this._level.game.data.bankReplacedLevel != null && lvl.tripleUps > Data.level.byId.get(this._level.game.data.bankReplacedLevel).tripleUps)
                                || (this._level.game.data.bankReplacedLevel != null && lvl.tripleUps == Data.level.byId.get(this._level.game.data.bankReplacedLevel).tripleUps && lvl.baseLootLevel > Data.level.byId.get(this._level.game.data.bankReplacedLevel).baseLootLevel)) {
                                this._level.game.data.bankReplacedLevel = lvl.id.toString();
                            }
                        }
                    }
                }
        }
        if (this._level.game.data.bankReplacedLevel == null) {
            throw "bank tryed to spawn without nextLevels";
        }
        this._level.redrawWorldMap();
        new BankEntering(by, this, this.isOpen);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in this._level.getEntities(en.Hero)) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var k: Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var dy: Float = this.cy + this.yr - k * this.hei - (e.cy + e.yr - k * e.hei);
                    distSq = dx * dx + dy * dy;
                }
                dist = Math.sqrt(distSq);
            }
            var value3: Float = (d < dist - 1.0 ? d : dist - 1.0);
            d = value3;
        }
        var value4: Float = 1.0 - d / 9.0;
        var int: Float = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
        var rune: HSprite = this.rune;
        rune.x = (this.cx + this.xr) * 24.0 - this.dir * 8;
        rune.y = (this.cy + this.yr) * 24.0 - 52.0;
        var runeGlow: HSprite = this.runeGlow;
        runeGlow.x = this.rune.x;
        runeGlow.y = this.rune.y;
        this.glowT += super.get_tmod() * 0.3 * (0.4 + 0.6 * int);
        var value5: Float = 0.7 + 0.3 * Math.cos(this.glowT);
        this.runeGlow.alpha = (0.3 + 0.7 * int) * value5;
        this.rune.alpha = 0.6 + 0.4 * int;
        this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd1: tool.Cooldown = this.cd;
            if (!cd1.hasSetS("shine", (0.1 + Math.random() * 0.1), false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if ((this.cd.has("openShining") || this.isOpen) && !this.cd.hasSetS("openShineFx", 0.06, false)) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 5014903);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 16757319);
        }
        if (this.isOpen) {
            var g: libs.heaps.slib.HSpriteBE = this.godRays;
            g.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (!this.isOpen && this.godRays.a > 0.0) {
                var godRays: HSpriteBE;
                godRays = this.godRays;
                godRays.a *= 0.99;
                var godRaysA: Float = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        {
            this.dir = 1;
        }
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var cooldownFrames: Float = 0.2 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("check")) {
            flag = true;
        } else {
            cd2.setF("check", cooldownFrames, false);
            flag = false;
        }
        if (!flag) {
            this.isLock = false;
            for (v in this._level.game.twitchVotes) {
                if (!v.isSuspended() && v.locksTwitchDoor) {
                    this.isLock = true;
                    break;
                }
            }
        }
        var flag2: Bool;
        if (!this.cd.has("announce")) {
            var gameHero: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                distSq = dx * dx + centerY * centerY;
            }
            flag2 = distSq <= 169.0;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag3 = this.sightCheck(gameHero2);
        } else {
            flag3 = false;
        }
        if (flag3) {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("announce", 99999.0 * this.cd.baseFps, false);
            Audio.ME.playJingle(hxd.Res.sfx.gpfeedback.prison_chestroom2, cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var distSq: Float;
        if (gameHero3 == null) {
            distSq = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var dx: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
            distSq = dx * dx + centerY * centerY;
        }
        var flag19: Bool;
        if (distSq <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag19 = this.sightCheck(gameHero4);
        } else {
            flag19 = false;
        }
        if (flag19 && !this.isFocused && !this.isOpen) {
            this._level.viewport.tweenZoom(1.25, 500.0);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero5 == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
                distSq = dx * dx + centerY * centerY;
            }
            var flag36: Bool;
            if (!(100.0 < distSq)) {
                var gameHero6: en.Hero = this._level.game.hero;
                var flag37: Bool;
                flag37 = this.sightCheck(gameHero6);
                flag36 = !flag37;
            } else {
                flag36 = true;
            }
            if (flag36 && this.isFocused) {
                this._level.viewport.tweenZoom(1.0, 500.0);
                this.isFocused = false;
            }
        }
    }

    public function open(hero: en.Hero): Void {
        if (this.isOpen) {
            return;
        }
        this.isOpen = true;
        var popDir: Int = -1;
        this.dx = -popDir * 0.25;
        this.dy = -0.1;
        var value: Null<Float> = 0.3;
        var value2: Null<Float> = 0.6;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(8936388, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("openShining", 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function() {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null);
        }, 0.2);
        this._level.viewport.tweenZoom(1.0, 500.0);
        this.isFocused = false;
        this.chestOpenTop.alpha = 1.0;
        var spr: HSprite = this.spr;
        spr.set(null, "U28Bank/chestBankOpenBottom");
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.chest_open1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.minimapTracking();
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        this._level.scroller.addChildAt(this.rockFront, layer);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankEntrance.__eclids;
    }
}
