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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "chestBasicRockBack", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.gameElements, "U28Bank/chestBankClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "chestBankOpenTop", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.chestOpenTop = hSprite2;
        this._level.scroller.addChildAt(this.chestOpenTop, Const.DP_ROOM_BACK);
        var chestOpenTop: HSprite = this.chestOpenTop;
        chestOpenTop.x = (this.cx + 1) * 24;
        chestOpenTop.y = (this.cy + 1) * 24;
        this.chestOpenTop.alpha = 0.0;
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "chestBasicRockFront", n3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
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
        var n4: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.715;
        var centerFactorY4: Null<Float> = 0.6;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "U28Bank/chestBankRune", n4);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.rune = hSprite4;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var n5: Null<Int> = 0;
        var centerFactorX5: Null<Float> = 0.71;
        var centerFactorY5: Null<Float> = 0.6;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "U28Bank/chestBankRuneGlow", n5);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (__dcNs != null) {
            hSprite5.smooth = __dcNs;
        }
        this.runeGlow = hSprite5;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var n6: Null<Int> = 0;
        var centerFactorX6: Null<Float> = 0.5;
        var centerFactorY6: Null<Float> = cast 0;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", n6);
        var pivot7: SpritePivot = hSpriteBE.pivot;
        pivot7.centerFactorX = cast(centerFactorX6, Float);
        pivot7.centerFactorY = cast(centerFactorY6, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        this.godRays.x = super.get_headX();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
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
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, Lang.t.get("The Bank",null), null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t.get("Go to the Bank",null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.isLock) {
            var text: String = Lang.t.get("Cette porte s'ouvrira à la fin des votes en cours.",null);
            if (by.life > 0 && !by.destroyed) {
                by.say(text, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown;
                    byCd = by.cd;
                    var byCd2: tool.Cooldown;
                    byCd2 = by.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = by.cd.fastCheck.get(by.cd.key("keepSaying"));
                    var frames: Float;
                    if (toolCdInst == null) {
                        frames = 0.0;
                    } else {
                        frames = toolCdInst.frames;
                    }
                    byCd.setF("keepSaying", frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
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
                var levelAll: Array<Rows.LevelRow2> = (cast (Data.level.all));
                var n: Int = 0;
                while (true) {
                    if (n >= levelAll.length) {
                        break;
                    }
                    var idx: Int;
                    idx = n;
                    n++;
                    var lvl: Rows.LevelRow2;
                    lvl = levelAll[idx];
                    var lvlWorldDepth: Int;
                    lvlWorldDepth = lvl.worldDepth;
                    var levelById: haxe.ds.StringMap<Dynamic>;
                    levelById = Data.level.byId;
                    var get4: Dynamic;
                    get4 = levelById.get(this._level.map.id);
                    var level: Rows.LevelRow2;
                    level = get4;
                    if (lvlWorldDepth == level.worldDepth + 1 && lvl.group == 0) {
                        var user: User;
                        if (this._level == null) {
                            user = null;
                        } else {
                            user = this._level.game.user;
                        }
                        if (user.userStats.hasSeenLevel(lvl.id)) {
                            if (this._level.game.data.bankReplacedLevel == null
                                || (this._level.game.data.bankReplacedLevel != null && lvl.tripleUps > (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : Rows.LevelRow2).tripleUps)
                                || (this._level.game.data.bankReplacedLevel != null && lvl.tripleUps == (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : Rows.LevelRow2).tripleUps && lvl.baseLootLevel > (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : Rows.LevelRow2).baseLootLevel)) {
                                this._level.game.data.bankReplacedLevel = lvl.id;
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
        for (e in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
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
        var flag: Bool = (this.cd.has("openShining") || this.isOpen) && !this.cd.hasSetS("openShineFx", 0.06, false);
        if (flag) {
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
                var godRaysA: Float;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        {
            var rtDirection = 1;
            if (this.onDirChange != null && this.dir != rtDirection) {
                this.onDirChange(rtDirection);
            }
            @:bypassAccessor this.dir = rtDirection;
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
            var hasColl: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = gameHero2.cx;
                var cy2: Int = gameHero2.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag3 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var gameHeroCx: Int = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var gameHeroCenterCy: Int = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var n5: Int = cx;
                    var n6: Int = centerCy;
                    var n7: Int = gameHeroCx;
                    var n8: Int = gameHeroCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag4 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit: Int = cast(rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if (!(gameHeroCx >= 0 && gameHeroCx < levelMap5.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap5.hei) || levelMap5.hasColl(gameHeroCx, gameHeroCenterCy) && levelMap5.collisions[gameHeroCx + gameHeroCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[gameHeroCx + gameHeroCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                            var rtIndex = gameHeroCenterCy - 1;
                                            flag7 = gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[gameHeroCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit3: Int = cast(rtLimit0, Int);
                            var cellIdx: Int = gameHeroCx + gameHeroCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool = absDiff > absDiff2;
                        if (flag9) {
                            n5 = centerCy;
                            n6 = cx;
                            n7 = gameHeroCenterCy;
                            n8 = gameHeroCx;
                        }
                        if (n7 < n5) {
                            var n15: Int = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var diff3: Int = n7 - n5;
                        var diff4: Int = n8 - n6;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n21: Int = Math.floor(diff3 / 2.0);
                        var n22: Int = n6;
                        var n23: Int = (n6 < n8 ? 1 : -1);
                        var flag10: Bool = true;
                        if (flag9) {
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var list: Array<Int>;
                                var flag11: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var levelMap9: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            var collision: Int = levelMap9.collisions[n22 + i * levelMap9.wid];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag11 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit4: Int = cast(rtLimit0, Int);
                                    var cellIdx: Int = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                n21 -= absDiff4;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var list2: Array<Int>;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var levelMap12: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            var collision2: Int = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit5: Int = cast(rtLimit0, Int);
                                    var cellIdx: Int = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                n21 -= absDiff4;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n26: Int = cx;
                    var n27: Int = centerCy;
                    var n28: Int = gameHeroCx;
                    var n29: Int = gameHeroCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(gameHeroCx, gameHeroCenterCy))) {
                        flag3 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n26 = centerCy;
                            n27 = cx;
                            n28 = gameHeroCenterCy;
                            n29 = gameHeroCx;
                        }
                        if (n28 < n26) {
                            var n34: Int = n26;
                            n26 = n28;
                            n28 = n34;
                            var n35: Int = n27;
                            n27 = n29;
                            n29 = n35;
                        }
                        var diff3: Int = n28 - n26;
                        var diff4: Int = n29 - n27;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n40: Int = Math.floor(diff3 / 2.0);
                        var n41: Int = n27;
                        var n42: Int = (n27 < n29 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n26...(n28 + 1)) {
                                var isPositionEmptyWithoutOneWay: Bool = isPositionEmptyWithoutOneWay(n41, i3);
                                if (!isPositionEmptyWithoutOneWay) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= absDiff4;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n26...(n28 + 1)) {
                                var isPositionEmptyWithoutOneWay: Bool = isPositionEmptyWithoutOneWay(i4, n41);
                                if (!isPositionEmptyWithoutOneWay) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= absDiff4;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += diff3;
                                }
                            }
                        }
                        flag3 = flag16;
                    }
                }
            }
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
            var hasColl2: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero4, en.inter.Door) || Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int = gameHero4.cx;
                var cy3: Int = gameHero4.cy;
                hasColl2 = levelMap14.hasColl(cx3, cy3);
            } else {
                hasColl2 = false;
            }
            if (hasColl2) {
                flag19 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var gameHeroCx: Int = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var gameHeroCenterCy: Int = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var n47: Int = cx;
                    var n48: Int = centerCy;
                    var n49: Int = gameHeroCx;
                    var n50: Int = gameHeroCenterCy;
                    var levelMap15: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap16: LevelMap;
                    var flag21: Bool;
                    if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                                if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                    if (levelMap16.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag21 = cx >= 0 && cx < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[cx + (rtIndex) * levelMap16.wid] & 512 != 0;
                                    } else {
                                        flag21 = true;
                                    }
                                } else {
                                    flag21 = false;
                                }
                            } else {
                                flag21 = false;
                            }
                        } else {
                            flag21 = false;
                        }
                    } else {
                        flag21 = true;
                    }
                    var flag22: Bool;
                    if (!flag21) {
                        var levelMap17: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit6: Int = cast(rtLimit1, Int);
                        var cellIdx: Int = cx + centerCy * levelMap17.wid;
                        if (cellIdx >= levelMap17.fastSpots.length) {
                            flag22 = false;
                        } else {
                            var fastSpot5: SpotFlags = levelMap17.fastSpots[cellIdx];
                            if (fastSpot5 != null && (rtLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit6 != 0) { flag22 = true; } else { flag22 = false; }
                        }
                    } else {
                        flag22 = true;
                    }
                    var flag23: Bool;
                    if (flag22) {
                        var levelMap18: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap19: LevelMap;
                        var flag25: Bool;
                        if (!(gameHeroCx >= 0 && gameHeroCx < levelMap18.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap18.hei) || levelMap18.hasColl(gameHeroCx, gameHeroCenterCy) && levelMap18.collisions[gameHeroCx + gameHeroCenterCy * levelMap18.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = (this : Entity)._level.map;
                                }
                                if (gameHeroCx >= 0 && gameHeroCx < levelMap19.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap19.hei) {
                                    if (levelMap19.collisions[gameHeroCx + gameHeroCenterCy * levelMap19.wid] & 8 != 0) {
                                        if (levelMap19.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                            var rtIndex = gameHeroCenterCy - 1;
                                            flag25 = gameHeroCx >= 0 && gameHeroCx < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[gameHeroCx + (rtIndex) * levelMap19.wid] & 512 != 0;
                                        } else {
                                            flag25 = true;
                                        }
                                    } else {
                                        flag25 = false;
                                    }
                                } else {
                                    flag25 = false;
                                }
                            } else {
                                flag25 = false;
                            }
                        } else {
                            flag25 = true;
                        }
                        var flag26: Bool;
                        if (!flag25) {
                            var levelMap20: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit7: Int = cast(rtLimit1, Int);
                            var cellIdx: Int = gameHeroCx + gameHeroCenterCy * levelMap20.wid;
                            if (cellIdx >= levelMap20.fastSpots.length) {
                                flag26 = false;
                            } else {
                                var fastSpot6: SpotFlags = levelMap20.fastSpots[cellIdx];
                                if (fastSpot6 != null && (rtLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit7 != 0) { flag26 = true; } else { flag26 = false; }
                            }
                        } else {
                            flag26 = true;
                        }
                        flag23 = !flag26;
                    } else {
                        flag23 = true;
                    }
                    if (flag23) {
                        flag19 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag27: Bool = absDiff > absDiff2;
                        if (flag27) {
                            n47 = centerCy;
                            n48 = cx;
                            n49 = gameHeroCenterCy;
                            n50 = gameHeroCx;
                        }
                        if (n49 < n47) {
                            var n57: Int = n47;
                            n47 = n49;
                            n49 = n57;
                            var n58: Int = n48;
                            n48 = n50;
                            n50 = n58;
                        }
                        var diff3: Int = n49 - n47;
                        var diff4: Int = n50 - n48;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n63: Int = Math.floor(diff3 / 2.0);
                        var n64: Int = n48;
                        var n65: Int = (n48 < n50 ? 1 : -1);
                        var flag28: Bool = true;
                        if (flag27) {
                            for (i5 in n47...(n49 + 1)) {
                                var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var list3: Array<Int>;
                                var flag29: Bool;
                                if (!(n64 >= 0 && n64 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n64 >= 0 && n64 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n64 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n64 + i5 * levelMap21.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var levelMap22: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (n64 >= 0 && n64 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                            var collision3: Int = levelMap22.collisions[n64 + i5 * levelMap22.wid];
                                            if (collision3 & 8 != 0) {
                                                if (levelMap22.hasColl(n64, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag29 = n64 >= 0 && n64 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n64 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                } else {
                                                    flag29 = true;
                                                }
                                            } else {
                                                flag29 = false;
                                            }
                                        } else {
                                            flag29 = false;
                                        }
                                    } else {
                                        flag29 = false;
                                    }
                                } else {
                                    flag29 = true;
                                }
                                var flag20: Bool;
                                if (!flag29) {
                                    var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit8: Int = cast(rtLimit1, Int);
                                    var cellIdx: Int = n64 + i5 * levelMap23.wid;
                                    if (cellIdx >= levelMap23.fastSpots.length) {
                                        flag20 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var fastSpot7: SpotFlags = levelMap23.fastSpots[cellIdx];
                                        if (fastSpot7 != null && (rtLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit8 != 0) { flag20 = true; } else { flag20 = false; }
                                    }
                                } else {
                                    flag20 = true;
                                }
                                if (!flag20) {
                                    flag28 = false;
                                    break;
                                }
                                n63 -= absDiff4;
                                if (n63 < 0) {
                                    n64 += n65;
                                    n63 += diff3;
                                }
                            }
                        } else {
                            for (i6 in n47...(n49 + 1)) {
                                var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var list4: Array<Int>;
                                var flag30: Bool;
                                if (!(i6 >= 0 && i6 < levelMap24.wid && n64 >= 0 && n64 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n64 >= 0 && n64 < levelMap24.hei ? levelMap24.collisions[i6 + n64 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n64 * levelMap24.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var levelMap25: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (i6 >= 0 && i6 < levelMap25.wid && n64 >= 0 && n64 < levelMap25.hei) {
                                            var collision4: Int = levelMap25.collisions[i6 + n64 * levelMap25.wid];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap25.hasColl(i6, n64 + 1)) {
                                                    var rtIndex = n64 - 1;
                                                    flag30 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                } else {
                                                    flag30 = true;
                                                }
                                            } else {
                                                flag30 = false;
                                            }
                                        } else {
                                            flag30 = false;
                                        }
                                    } else {
                                        flag30 = false;
                                    }
                                } else {
                                    flag30 = true;
                                }
                                var flag31: Bool;
                                if (!flag30) {
                                    var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit9: Int = cast(rtLimit1, Int);
                                    var cellIdx: Int = i6 + n64 * levelMap26.wid;
                                    if (cellIdx >= levelMap26.fastSpots.length) {
                                        flag31 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var fastSpot8: SpotFlags = levelMap26.fastSpots[cellIdx];
                                        if (fastSpot8 != null && (rtLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit9 != 0) { flag31 = true; } else { flag31 = false; }
                                    }
                                } else {
                                    flag31 = true;
                                }
                                if (!flag31) {
                                    flag28 = false;
                                    break;
                                }
                                n63 -= absDiff4;
                                if (n63 < 0) {
                                    n64 += n65;
                                    n63 += diff3;
                                }
                            }
                        }
                        flag19 = flag28;
                    }
                } else {
                    var n68: Int = cx;
                    var n69: Int = centerCy;
                    var n70: Int = gameHeroCx;
                    var n71: Int = gameHeroCenterCy;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay2(cx, centerCy) && isPositionEmptyWithoutOneWay2(gameHeroCx, gameHeroCenterCy))) {
                        flag19 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag32: Bool = absDiff > absDiff2;
                        if (flag32) {
                            n68 = centerCy;
                            n69 = cx;
                            n70 = gameHeroCenterCy;
                            n71 = gameHeroCx;
                        }
                        if (n70 < n68) {
                            var n76: Int = n68;
                            n68 = n70;
                            n70 = n76;
                            var n77: Int = n69;
                            n69 = n71;
                            n71 = n77;
                        }
                        var diff3: Int = n70 - n68;
                        var diff4: Int = n71 - n69;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n82: Int = Math.floor(diff3 / 2.0);
                        var n83: Int = n69;
                        var n84: Int = (n69 < n71 ? 1 : -1);
                        var flag33: Bool = true;
                        if (flag32) {
                            for (i7 in n68...(n70 + 1)) {
                                var flag34: Bool = isPositionEmptyWithoutOneWay2(n83, i7);
                                if (!flag34) {
                                    flag33 = false;
                                    break;
                                }
                                n82 -= absDiff4;
                                if (n82 < 0) {
                                    n83 += n84;
                                    n82 += diff3;
                                }
                            }
                        } else {
                            for (i8 in n68...(n70 + 1)) {
                                var flag35: Bool = isPositionEmptyWithoutOneWay2(i8, n83);
                                if (!flag35) {
                                    flag33 = false;
                                    break;
                                }
                                n82 -= absDiff4;
                                if (n82 < 0) {
                                    n83 += n84;
                                    n82 += diff3;
                                }
                            }
                        }
                        flag19 = flag33;
                    }
                }
            }
        } else {
            flag19 = false;
        }
        if (flag19 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            viewport2.tw.createMs(viewport2.zoom, 1.25, 500.0).update(viewport2.updateSizes);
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
                var hasColl3: Bool;
                var rtFlag2:Bool = false;
                var rtLimit2:Null<Int> = null;
                var rtOwner2:Entity = this;
                if (Std.is(gameHero6, en.inter.Door) || Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var levelMap27: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int = gameHero6.cx;
                    var cy4: Int = gameHero6.cy;
                    hasColl3 = levelMap27.hasColl(cx4, cy4);
                } else {
                    hasColl3 = false;
                }
                var flag37: Bool;
                if (hasColl3) {
                    flag37 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var gameHeroCx: Int = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var gameHeroCenterCy: Int = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (rtLimit2 != null) {
                        var n89: Int = cx;
                        var n90: Int = centerCy;
                        var n91: Int = gameHeroCx;
                        var n92: Int = gameHeroCenterCy;
                        var levelMap28: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap29: LevelMap;
                        var flag38: Bool;
                        if (!(cx >= 0 && cx < levelMap28.wid && centerCy >= 0 && centerCy < levelMap28.hei) || levelMap28.hasColl(cx, centerCy) && levelMap28.collisions[cx + centerCy * levelMap28.wid] & 4 == 0) {
                            if (rtFlag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap29 = null;
                                } else {
                                    levelMap29 = (this : Entity)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap29.wid && centerCy >= 0 && centerCy < levelMap29.hei) {
                                    if (levelMap29.collisions[cx + centerCy * levelMap29.wid] & 8 != 0) {
                                        if (levelMap29.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag38 = cx >= 0 && cx < levelMap29.wid && rtIndex >= 0 && rtIndex < levelMap29.hei && levelMap29.collisions[cx + (rtIndex) * levelMap29.wid] & 512 != 0;
                                        } else {
                                            flag38 = true;
                                        }
                                    } else {
                                        flag38 = false;
                                    }
                                } else {
                                    flag38 = false;
                                }
                            } else {
                                flag38 = false;
                            }
                        } else {
                            flag38 = true;
                        }
                        var flag39: Bool;
                        if (!flag38) {
                            var levelMap30: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit10: Int = cast(rtLimit2, Int);
                            var cellIdx: Int = cx + centerCy * levelMap30.wid;
                            if (cellIdx >= levelMap30.fastSpots.length) {
                                flag39 = false;
                            } else {
                                var fastSpot9: SpotFlags = levelMap30.fastSpots[cellIdx];
                                if (fastSpot9 != null && (rtLimit10 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << rtLimit10 != 0) { flag39 = true; } else { flag39 = false; }
                            }
                        } else {
                            flag39 = true;
                        }
                        var flag40: Bool;
                        if (flag39) {
                            var levelMap31: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var levelMap32: LevelMap;
                            var flag41: Bool;
                            if (!(gameHeroCx >= 0 && gameHeroCx < levelMap31.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap31.hei) || levelMap31.hasColl(gameHeroCx, gameHeroCenterCy) && levelMap31.collisions[gameHeroCx + gameHeroCenterCy * levelMap31.wid] & 4 == 0) {
                                if (rtFlag2) {
                                    if ((this : Entity)._level == null) {
                                        levelMap32 = null;
                                    } else {
                                        levelMap32 = (this : Entity)._level.map;
                                    }
                                    if (gameHeroCx >= 0 && gameHeroCx < levelMap32.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap32.hei) {
                                        if (levelMap32.collisions[gameHeroCx + gameHeroCenterCy * levelMap32.wid] & 8 != 0) {
                                            if (levelMap32.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                                var rtIndex = gameHeroCenterCy - 1;
                                                flag41 = gameHeroCx >= 0 && gameHeroCx < levelMap32.wid && rtIndex >= 0 && rtIndex < levelMap32.hei && levelMap32.collisions[gameHeroCx + (rtIndex) * levelMap32.wid] & 512 != 0;
                                            } else {
                                                flag41 = true;
                                            }
                                        } else {
                                            flag41 = false;
                                        }
                                    } else {
                                        flag41 = false;
                                    }
                                } else {
                                    flag41 = false;
                                }
                            } else {
                                flag41 = true;
                            }
                            var flag42: Bool;
                            if (!flag41) {
                                var levelMap33: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var rtLimit11: Int = cast(rtLimit2, Int);
                                var cellIdx: Int = gameHeroCx + gameHeroCenterCy * levelMap33.wid;
                                if (cellIdx >= levelMap33.fastSpots.length) {
                                    flag42 = false;
                                } else {
                                    var fastSpot10: SpotFlags = levelMap33.fastSpots[cellIdx];
                                    if (fastSpot10 != null && (rtLimit11 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << rtLimit11 != 0) { flag42 = true; } else { flag42 = false; }
                                }
                            } else {
                                flag42 = true;
                            }
                            flag40 = !flag42;
                        } else {
                            flag40 = true;
                        }
                        if (flag40) {
                            flag37 = false;
                        } else {
                            var diff: Int = gameHeroCenterCy - centerCy;
                            var diff2: Int = gameHeroCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag43: Bool = absDiff > absDiff2;
                            if (flag43) {
                                n89 = centerCy;
                                n90 = cx;
                                n91 = gameHeroCenterCy;
                                n92 = gameHeroCx;
                            }
                            if (n91 < n89) {
                                var n99: Int = n89;
                                n89 = n91;
                                n91 = n99;
                                var n100: Int = n90;
                                n90 = n92;
                                n92 = n100;
                            }
                            var diff3: Int = n91 - n89;
                            var diff4: Int = n92 - n90;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var n105: Int = Math.floor(diff3 / 2.0);
                            var n106: Int = n90;
                            var n107: Int = (n90 < n92 ? 1 : -1);
                            var flag44: Bool = true;
                            if (flag43) {
                                for (i9 in n89...(n91 + 1)) {
                                    var levelMap34: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var list5: Array<Int>;
                                    var flag45: Bool;
                                    if (!(n106 >= 0 && n106 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei) || (n106 >= 0 && n106 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei ? levelMap34.collisions[n106 + i9 * levelMap34.wid] & 1 != 0 : true) && levelMap34.collisions[n106 + i9 * levelMap34.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            var levelMap35: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                            if (n106 >= 0 && n106 < levelMap35.wid && i9 >= 0 && i9 < levelMap35.hei) {
                                                var collision5: Int = levelMap35.collisions[n106 + i9 * levelMap35.wid];
                                                if (collision5 & 8 != 0) {
                                                    if (levelMap35.hasColl(n106, i9 + 1)) {
                                                        var rtIndex = i9 - 1;
                                                        flag45 = n106 >= 0 && n106 < levelMap35.wid && rtIndex >= 0 && rtIndex < levelMap35.hei && levelMap35.collisions[n106 + (rtIndex) * levelMap35.wid] & 512 != 0;
                                                    } else {
                                                        flag45 = true;
                                                    }
                                                } else {
                                                    flag45 = false;
                                                }
                                            } else {
                                                flag45 = false;
                                            }
                                        } else {
                                            flag45 = false;
                                        }
                                    } else {
                                        flag45 = true;
                                    }
                                    var flag24: Bool;
                                    if (!flag45) {
                                        var levelMap36: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var rtLimit12: Int = cast(rtLimit2, Int);
                                        var cellIdx: Int = n106 + i9 * levelMap36.wid;
                                        if (cellIdx >= levelMap36.fastSpots.length) {
                                            flag24 = false;
                                        } else {
                                            var fastSpots6: Array<SpotFlags>;
                                            var fastSpot11: SpotFlags = levelMap36.fastSpots[cellIdx];
                                            if (fastSpot11 != null && (rtLimit12 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << rtLimit12 != 0) { flag24 = true; } else { flag24 = false; }
                                        }
                                    } else {
                                        flag24 = true;
                                    }
                                    if (!flag24) {
                                        flag44 = false;
                                        break;
                                    }
                                    n105 -= absDiff4;
                                    if (n105 < 0) {
                                        n106 += n107;
                                        n105 += diff3;
                                    }
                                }
                            } else {
                                for (i10 in n89...(n91 + 1)) {
                                    var levelMap37: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var list6: Array<Int>;
                                    var flag46: Bool;
                                    if (!(i10 >= 0 && i10 < levelMap37.wid && n106 >= 0 && n106 < levelMap37.hei) || (i10 >= 0 && i10 < levelMap37.wid && n106 >= 0 && n106 < levelMap37.hei ? levelMap37.collisions[i10 + n106 * levelMap37.wid] & 1 != 0 : true) && levelMap37.collisions[i10 + n106 * levelMap37.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            var levelMap38: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                            if (i10 >= 0 && i10 < levelMap38.wid && n106 >= 0 && n106 < levelMap38.hei) {
                                                var collision6: Int = levelMap38.collisions[i10 + n106 * levelMap38.wid];
                                                if (collision6 & 8 != 0) {
                                                    if (levelMap38.hasColl(i10, n106 + 1)) {
                                                        var rtIndex = n106 - 1;
                                                        flag46 = i10 >= 0 && i10 < levelMap38.wid && rtIndex >= 0 && rtIndex < levelMap38.hei && levelMap38.collisions[i10 + (rtIndex) * levelMap38.wid] & 512 != 0;
                                                    } else {
                                                        flag46 = true;
                                                    }
                                                } else {
                                                    flag46 = false;
                                                }
                                            } else {
                                                flag46 = false;
                                            }
                                        } else {
                                            flag46 = false;
                                        }
                                    } else {
                                        flag46 = true;
                                    }
                                    var flag47: Bool;
                                    if (!flag46) {
                                        var levelMap39: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var rtLimit13: Int = cast(rtLimit2, Int);
                                        var cellIdx: Int = i10 + n106 * levelMap39.wid;
                                        if (cellIdx >= levelMap39.fastSpots.length) {
                                            flag47 = false;
                                        } else {
                                            var fastSpots7: Array<SpotFlags>;
                                            var fastSpot12: SpotFlags = levelMap39.fastSpots[cellIdx];
                                            if (fastSpot12 != null && (rtLimit13 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << rtLimit13 != 0) { flag47 = true; } else { flag47 = false; }
                                        }
                                    } else {
                                        flag47 = true;
                                    }
                                    if (!flag47) {
                                        flag44 = false;
                                        break;
                                    }
                                    n105 -= absDiff4;
                                    if (n105 < 0) {
                                        n106 += n107;
                                        n105 += diff3;
                                    }
                                }
                            }
                            flag37 = flag44;
                        }
                    } else {
                        var n110: Int = cx;
                        var n111: Int = centerCy;
                        var n112: Int = gameHeroCx;
                        var n113: Int = gameHeroCenterCy;
                        var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool) = (rtFlag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay3(cx, centerCy) && isPositionEmptyWithoutOneWay3(gameHeroCx, gameHeroCenterCy))) {
                            flag37 = false;
                        } else {
                            var diff: Int = gameHeroCenterCy - centerCy;
                            var diff2: Int = gameHeroCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag48: Bool = absDiff > absDiff2;
                            if (flag48) {
                                n110 = centerCy;
                                n111 = cx;
                                n112 = gameHeroCenterCy;
                                n113 = gameHeroCx;
                            }
                            if (n112 < n110) {
                                var n118: Int = n110;
                                n110 = n112;
                                n112 = n118;
                                var n119: Int = n111;
                                n111 = n113;
                                n113 = n119;
                            }
                            var diff3: Int = n112 - n110;
                            var diff4: Int = n113 - n111;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var n124: Int = Math.floor(diff3 / 2.0);
                            var n125: Int = n111;
                            var n126: Int = (n111 < n113 ? 1 : -1);
                            var flag49: Bool = true;
                            if (flag48) {
                                for (i11 in n110...(n112 + 1)) {
                                    var flag50: Bool = isPositionEmptyWithoutOneWay3(n125, i11);
                                    if (!flag50) {
                                        flag49 = false;
                                        break;
                                    }
                                    n124 -= absDiff4;
                                    if (n124 < 0) {
                                        n125 += n126;
                                        n124 += diff3;
                                    }
                                }
                            } else {
                                for (i12 in n110...(n112 + 1)) {
                                    var flag51: Bool = isPositionEmptyWithoutOneWay3(i12, n125);
                                    if (!flag51) {
                                        flag49 = false;
                                        break;
                                    }
                                    n124 -= absDiff4;
                                    if (n124 < 0) {
                                        n125 += n126;
                                        n124 += diff3;
                                    }
                                }
                            }
                            flag37 = flag49;
                        }
                    }
                }
                flag36 = !flag37;
            } else {
                flag36 = true;
            }
            if (flag36 && this.isFocused) {
                var viewport3: Viewport = this._level.viewport;
                viewport3.tw.createMs(viewport3.zoom, 1.0, 500.0).update(viewport3.updateSizes);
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
        var viewport: Viewport = this._level.viewport;
        viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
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
