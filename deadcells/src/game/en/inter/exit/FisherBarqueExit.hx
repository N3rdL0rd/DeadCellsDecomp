// This file has been completely decompiled.
package en.inter.exit;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.Confirmation;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import light.TopFx;
import steam.Api;

class FisherBarqueExit extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [60899, 52268, 47977, 38538];

    @:s public var greetDistance: Int;
    public var isMoving: Bool = false;
    @:s public var baseY: Float;
    public var yBounce: Float;
    public var sbWaterFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.greetDistance = 7;
        this.hei = 96.0;
        this.radius = 48.0;
        this.onScreenPadding = 480;
    }

    public function get_frontX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 103;
    }

    public function get_frontY(): Float {
        return (this.cy + this.yr) * 24.0 + this.yBounce + 50.0;
    }

    public function get_backX(): Float {
        return (this.cx + this.xr) * 24.0 - this.dir * 206;
    }

    public function get_backY(): Float {
        return this.get_frontY();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman8);
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "fishermanBoat/fishermanBoatIdle", 0.5, 0.8074, Const.DP_FOREGROUND, null, null, null);
        this.spr.get_anim().registerStateAnim("fishermanBoat/fishermanBoatIdle", 0, 0.2, null);
        this.spr.get_anim().registerStateAnim("fishermanBoat/fishermanBoatTalk", 1, 0.2, () -> this.cd.has("keepSaying"));
        this.baseY = (this.cy + this.yr) * 24.0;
        super.set_easeSpritePos(true);
        this.isAlwaysUpdated = true;
        var s: TopFx = new TopFx(null);
        this._level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        var game: pr.Game = pr.Game.ME;
        var flag: Bool;
        if (game != null) {
            var id: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
            tool.DLC.installMaskCacheDirty = true;
            var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (id) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
            if (installMaskCacheDirty) {
                flag = true;
            } else {
                var label: String;
                label = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(id) });
                var label2: String;
                label2 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var game: pr.Game;
                game = pr.Game.ME;
                if (game != null && tool.DLC.canShowStore()) {
                    game.modalPause();
                    new Confirmation(null, label, () -> {
        game.resume();
        tool.DLC.showStore(id);
        return;
    }, () -> game.resume(), label2, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(label, null);
                }
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.trulyStartExitCinematic(hero);
        }
    }

    public function trulyStartExitCinematic(hero: en.Hero): Void {
        var play: AnimManager = this.spr.get_anim().play("fishermanBoat/fishermanBoatprep", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.2;
        }
        play.play("fishermanBoat/fishermanBoatGoIdle", 99999, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.2;
        }
        new cine.ExitLevelBarque(this._level.game, hero, this, this.destLevel);
    }

    public function onGreet(h: en.Hero): Void {
        if (cast(this._level.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) < 3) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                h.lookAt(this);
                this._level.viewport.track(this, null);
                400;
                gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.5, -this.dir, (null : (Void -> Void)));
                end;
                h.lookAt(this);
                100;
                this.say(Lang.t.get("So you came! || Fisherman second encounter, first time",null), null, null, null);
                end;
                this.say(Lang.t.get("We'll set sail as soon as you're ready.",null), null, null, null);
                end;
                this.say(Lang.t.get("Be advised that what's lurking in the Shipwreck is really... unsavory, even by my standards.",null), null, null, null);
                end;
                this.say(Lang.t.get("But I'm sure you didn't come that far to get cold feet, did you?",null), null, null, null);
                end;
                h.spr.get_anim().stopWithStateAnims();
                this.closeSay();
                this._level.viewport.track(h, null);
                this.cd.unset("keepTalking");
                gc.destroyed = true;
            });
            var user: User = this._level == null ? null : this._level.game.user;
            user.story.incNpcProgress(NpcId.Fisherfish);
        } else {
            super.say(Lang.t.get("Ready to go? || Fisherman asking hero before going to Shipwreck",null), null, null, null);
        }
    }

    public function canGreet(h: en.Hero): Bool {
        return true;
    }

    public override function getDestName(): String {
        if (this.destLevel == null) {
            return null;
        }
        var level2: Rows.LevelRow2;
        if (this.destLevel == null) {
            level2 = null;
        } else {
            var levelData: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var transitionTo: Rows.LevelRow2 = ((cast levelData : Data.Level).transitionTo != null ? (cast ((cast levelData : Data.Level).transitionTo)) : levelData);
            level2 = transitionTo;
        }
        if (level2.id == "ModedLevel" && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var langT2: GetText = Lang.t;
        var langT: GetText = Lang.t;
        var level3: Rows.LevelRow2;
        if (this.destLevel == null) {
            level3 = null;
        } else {
            var levelData: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var transitionTo2: Rows.LevelRow2 = ((cast levelData : Data.Level).transitionTo != null ? (cast ((cast levelData : Data.Level).transitionTo)) : levelData);
            level3 = transitionTo2;
        }
        return langT2.get("Sail to ::destName::",{ _destName: langT.get(level3.name, null) });
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var fx2: Fx = this._level.fx;
        var sbWaterFx: HSpriteBatch = this.sbWaterFx;
        var backX: Float = this.get_backX();
        var frontX: Float = this.get_frontX();
        fx2.waterWaveSurface(sbWaterFx, backX + Math.random() * (frontX - backX), this.get_frontY(), 0.0, 16777215);
        this._level.fx.waterPoolSurface((this.cx + this.xr) * 24.0, this.get_frontY());
        if (!this.isMoving) {
            this.yBounce = 3.0 * Math.cos(pr.Game.ME.ftime * 0.04);
            super.setPosPixel(this.spr.x, this.baseY - this.yBounce);
        } else {
            var fx4: Fx = this._level.fx;
            var frontX2: Float = this.get_frontX();
            var frontY: Float = this.get_frontY();
            var dx2: Float = this.dx;
            fx4.fisherboatWaves(frontX2, frontY, (dx2 < 0.0 ? -dx2 : dx2) * 4.0, this.dir);
            var fx3: Fx = this._level.fx;
            var backX2: Float = this.get_backX();
            var backY: Float = this.get_backY();
            var dx3: Float = this.dx;
            fx3.fisherboatWaves(backX2, backY, (dx3 < 0.0 ? -dx3 : dx3) * 1.5, this.dir);
        }
        var flag: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float;
                    dx = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= this.greetDistance;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            var flag3:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var gameHeroCx: Int;
                gameHeroCx = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var gameHeroCenterCy: Int;
                gameHeroCenterCy = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = cx;
                    var n7: Int;
                    n7 = centerCy;
                    var n8: Int;
                    n8 = gameHeroCx;
                    var n9: Int;
                    n9 = gameHeroCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var roundtripIndex = centerCy - 1;
                                        flag4 = cx >= 0 && cx < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[cx + (roundtripIndex) * levelMap3.wid] & 512 != 0;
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
                        var n10: Int;
                        n10 = cast(n, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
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
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[gameHeroCx + gameHeroCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                            var roundtripIndex = gameHeroCenterCy - 1;
                                            flag7 = gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[gameHeroCx + (roundtripIndex) * levelMap6.wid] & 512 != 0;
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
                            var n12: Int;
                            n12 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = gameHeroCx + gameHeroCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = gameHeroCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = gameHeroCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool;
                        flag9 = absDiff > absDiff2;
                        if (flag9) {
                            n6 = centerCy;
                            n7 = cx;
                            n8 = gameHeroCenterCy;
                            n9 = gameHeroCx;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var diff3: Int;
                        diff3 = n8 - n6;
                        var diff4: Int;
                        diff4 = n9 - n7;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n24: Int;
                        n24 = Math.floor(diff3 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag11 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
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
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = n25 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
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
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = i2 + n25 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag2 = flag10;
                    }
                } else {
                    var n33: Int;
                    n33 = cx;
                    var n34: Int;
                    n34 = centerCy;
                    var n35: Int;
                    n35 = gameHeroCx;
                    var n36: Int;
                    n36 = gameHeroCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(gameHeroCx, gameHeroCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = gameHeroCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = gameHeroCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool;
                        flag15 = absDiff > absDiff2;
                        if (flag15) {
                            n33 = centerCy;
                            n34 = cx;
                            n35 = gameHeroCenterCy;
                            n36 = gameHeroCx;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var diff3: Int;
                        diff3 = n35 - n33;
                        var diff4: Int;
                        diff4 = n36 - n34;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n47: Int;
                        n47 = Math.floor(diff3 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        }
                        flag2 = flag16;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2 && this.canGreet(this._level.game.hero) && !this.cd.hasSetS("greet", 99999.0, false)) {
            this.onGreet(this._level.game.hero);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.FisherBarqueExit.__eclids;
    }
}
