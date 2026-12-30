// This file has been completely decompiled.
package en.inter.exit;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.Confirmation;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_fisherman8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "fishermanBoat/fishermanBoatIdle", 0.5, 0.8074, Const.DP_FOREGROUND, null, null, null);
        this.spr.get_anim().registerStateAnim("fishermanBoat/fishermanBoatIdle", 0, 0.2, null);
        this.spr.get_anim().registerStateAnim("fishermanBoat/fishermanBoatTalk", 1, 0.2, () -> this.cd.fastCheck.exists(226492416));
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
        var var75: Bool;
        if (game != null) {
            var var6: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
            tool.DLC.installMaskCacheDirty = true;
            var var37: Bool = tool.DLC.installMaskCacheDirty;
            if (var37) {
                var var9: Int;
                var9 = 0;
                var var10: Int;
                var10 = 1;
                for (var17 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var17))) {
                        var9 = var9 | var10;
                    }
                    var10 = var10 << 1;
                }
                tool.DLC.installMask = var9;
                var37 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (var6) {
                case RiseOfTheGiant:
                    var37 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var37 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var37 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var37 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var37 = tool.DLC.installMask & 16 != 0;
            }
            if (var37) {
                var75 = true;
            } else {
                var get2: String;
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(var6) });
                var get3: String;
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var var5: pr.Game;
                var5 = pr.Game.ME;
                if (var5 != null && tool.DLC.canShowStore()) {
                    var5.modalPause();
                    new Confirmation(null, get2, () -> {
        var5.resume();
        tool.DLC.showStore(var6);
        return;
    }, () -> var5.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                var75 = false;
            }
        } else {
            var75 = false;
        }
        if (var75) {
            this.trulyStartExitCinematic(hero);
        }
    }

    public function trulyStartExitCinematic(hero: en.Hero): Void {
        var play2: AnimManager = this.spr.get_anim().play("fishermanBoat/fishermanBoatprep", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.2;
        }
        play2.play("fishermanBoat/fishermanBoatGoIdle", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.2;
        }
        new cine.ExitLevelBarque(this._level.game, hero, this, this.destLevel);
    }

    public function onGreet(h: en.Hero): Void {
        if (cast(this._level.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) < 3) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> h.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.5, -this.dir, (null : (Void -> Void))), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> h.lookAt(this), 0, null);
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "So you came! || Fisherman second encounter, first time", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "We'll set sail as soon as you're ready.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Be advised that what's lurking in the Shipwreck is really... unsavory, even by my standards.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "But I'm sure you didn't come that far to get cold feet, did you?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(h, null), 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(899678208);
    }, 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            var var103: User = this._level == null ? null : this._level.game.user;
            var103.story.incNpcProgress(NpcId.Fisherfish);
        } else {
            super.say(GetText.inlineL113(Lang.t, "Ready to go? || Fisherman asking hero before going to Shipwreck", null), null, null, null);
        }
    }

    public function canGreet(h: en.Hero): Bool {
        return true;
    }

    public override function getDestName(): String {
        if (this.destLevel == null) {
            return null;
        }
        var var3: Rows.LevelRow2;
        if (this.destLevel == null) {
            var3 = null;
        } else {
            var get2: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var var19: Rows.LevelRow2 = ((cast get2 : Data.Level).transitionTo != null ? (cast ((cast get2 : Data.Level).transitionTo)) : get2);
            var3 = var19;
        }
        if (var3.id == "ModedLevel" && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var langT2: GetText = Lang.t;
        var langT: GetText = Lang.t;
        var var29: Rows.LevelRow2;
        if (this.destLevel == null) {
            var29 = null;
        } else {
            var get3: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var var36: Rows.LevelRow2 = ((cast get3 : Data.Level).transitionTo != null ? (cast ((cast get3 : Data.Level).transitionTo)) : get3);
            var29 = var36;
        }
        return GetText.inlineL113(langT2, "Sail to ::destName::", { _destName: langT.get(var29.name, null) });
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var fx2: Fx = this._level.fx;
        var sbWaterFx2: HSpriteBatch = this.sbWaterFx;
        var backX: Float = this.get_backX();
        var frontX: Float = this.get_frontX();
        fx2.waterWaveSurface(sbWaterFx2, backX + Math.random() * (frontX - backX), this.get_frontY(), 0.0, 16777215);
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
        var var27: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var var121: Float;
            if (gameHero == null) {
                var121 = 99999.0;
            } else {
                var var123: Float;
                if (gameHero == null) {
                    var123 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var133: Float;
                    var133 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var147: Float;
                    var147 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    var123 = var133 * var133 + var147 * var147;
                }
                var121 = Math.sqrt(var123);
            }
            var27 = var121 <= this.greetDistance;
        } else {
            var27 = false;
        }
        var var186: Bool;
        if (var27) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var157:Bool = false;
            var var158:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var var33: Bool;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var var31: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                var33 = var31.hasColl(cx2, cy2);
            } else {
                var33 = false;
            }
            if (var33) {
                var186 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var var195: Int;
                var195 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var208: Int;
                var208 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var217: Int;
                var217 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var var230: Int;
                var230 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (var158 != null) {
                    var var231: Int;
                    var231 = var195;
                    var var43: Int;
                    var43 = var208;
                    var var44: Int;
                    var44 = var217;
                    var var45: Int;
                    var45 = var230;
                    var var233: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var36: LevelMap;
                    var var51: Bool;
                    if (!(var195 >= 0 && var195 < var233.wid && var208 >= 0 && var208 < var233.hei) || var233.hasColl(var195, var208) && var233.collisions[var195 + var208 * var233.wid] & 4 == 0) {
                        if (var157) {
                            if ((this : Entity)._level == null) {
                                var36 = null;
                            } else {
                                var36 = (this : Entity)._level.map;
                            }
                            if (var195 >= 0 && var195 < var36.wid && var208 >= 0 && var208 < var36.hei) {
                                if (var36.collisions[var195 + var208 * var36.wid] & 8 != 0) {
                                    if (var36.hasColl(var195, var208 + 1)) {
                                        var roundtripIndex = var208 - 1;
                                        var51 = var195 >= 0 && var195 < var36.wid && roundtripIndex >= 0 && roundtripIndex < var36.hei && var36.collisions[var195 + (roundtripIndex) * var36.wid] & 512 != 0;
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        } else {
                            var51 = false;
                        }
                    } else {
                        var51 = true;
                    }
                    var var54: Bool;
                    if (!var51) {
                        var var319: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var321: Int;
                        var321 = cast(var158, Int);
                        var var324: Int;
                        var324 = var195 + var208 * var319.wid;
                        if (var324 >= var319.fastSpots.length) {
                            var54 = false;
                        } else {
                            var var55: SpotFlags;
                            var55 = var319.fastSpots[var324];
                            if (var55 != null && (var321 > 31 ? var55.high : var55.low) & 1 << var321 != 0) { var54 = true; } else { var54 = false; }
                        }
                    } else {
                        var54 = true;
                    }
                    var var445: Bool;
                    if (var54) {
                        var var335: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var49: LevelMap;
                        var var58: Bool;
                        if (!(var217 >= 0 && var217 < var335.wid && var230 >= 0 && var230 < var335.hei) || var335.hasColl(var217, var230) && var335.collisions[var217 + var230 * var335.wid] & 4 == 0) {
                            if (var157) {
                                if ((this : Entity)._level == null) {
                                    var49 = null;
                                } else {
                                    var49 = (this : Entity)._level.map;
                                }
                                if (var217 >= 0 && var217 < var49.wid && var230 >= 0 && var230 < var49.hei) {
                                    if (var49.collisions[var217 + var230 * var49.wid] & 8 != 0) {
                                        if (var49.hasColl(var217, var230 + 1)) {
                                            var roundtripIndex = var230 - 1;
                                            var58 = var217 >= 0 && var217 < var49.wid && roundtripIndex >= 0 && roundtripIndex < var49.hei && var49.collisions[var217 + (roundtripIndex) * var49.wid] & 512 != 0;
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = true;
                        }
                        var var59: Bool;
                        if (!var58) {
                            var var426: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var428: Int;
                            var428 = cast(var158, Int);
                            var var431: Int;
                            var431 = var217 + var230 * var426.wid;
                            if (var431 >= var426.fastSpots.length) {
                                var59 = false;
                            } else {
                                var var436: SpotFlags;
                                var436 = var426.fastSpots[var431];
                                if (var436 != null && (var428 > 31 ? var436.high : var436.low) & 1 << var428 != 0) { var59 = true; } else { var59 = false; }
                            }
                        } else {
                            var59 = true;
                        }
                        var445 = !var59;
                    } else {
                        var445 = true;
                    }
                    if (var445) {
                        var186 = false;
                    } else {
                        var var448: Int;
                        var448 = var230 - var208;
                        var var449: Int;
                        var449 = var217 - var195;
                        var var451: Int;
                        var451 = (var448 < 0 ? -var448 : var448);
                        var var453: Int;
                        var453 = (var449 < 0 ? -var449 : var449);
                        var var454: Bool;
                        var454 = var451 > var453;
                        if (var454) {
                            var231 = var208;
                            var43 = var195;
                            var44 = var230;
                            var45 = var217;
                        }
                        if (var44 < var231) {
                            var var455: Int;
                            var455 = var231;
                            var231 = var44;
                            var44 = var455;
                            var var456: Int;
                            var456 = var43;
                            var43 = var45;
                            var45 = var456;
                        }
                        var var457: Int;
                        var457 = var44 - var231;
                        var var458: Int;
                        var458 = var45 - var43;
                        var var460: Int;
                        var var460T: Int = (var458 < 0 ? -var458 : var458);
                        var460 = Math.floor(var460T);
                        var var464: Int;
                        var464 = Math.floor(var457 / 2.0);
                        var var63: Int;
                        var63 = var43;
                        var var64: Int;
                        var64 = (var43 < var45 ? 1 : -1);
                        var var465: Bool;
                        var465 = true;
                        if (var454) {
                            for (var466 in var231...(var44 + 1)) {
                                var var468: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var var501: LevelMap;
                                var var72: Bool;
                                if (!(var63 >= 0 && var63 < var468.wid && var466 >= 0 && var466 < var468.hei) || (var63 >= 0 && var63 < var468.wid && var466 >= 0 && var466 < var468.hei ? var468.collisions[var63 + var466 * var468.wid] & 1 != 0 : true) && var468.collisions[var63 + var466 * var468.wid] & 4 == 0) {
                                    if (var157) {
                                        if (roundtripReceiver._level == null) {
                                            var501 = null;
                                        } else {
                                            var501 = roundtripReceiver._level.map;
                                        }
                                        if (var63 >= 0 && var63 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                            if (var501.collisions[var63 + var466 * var501.wid] & 8 != 0) {
                                                if (var501.hasColl(var63, var466 + 1)) {
                                                    var roundtripIndex = var466 - 1;
                                                    var72 = var63 >= 0 && var63 < var501.wid && roundtripIndex >= 0 && roundtripIndex < var501.hei && var501.collisions[var63 + (roundtripIndex) * var501.wid] & 512 != 0;
                                                } else {
                                                    var72 = true;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = false;
                                        }
                                    } else {
                                        var72 = false;
                                    }
                                } else {
                                    var72 = true;
                                }
                                var var74: Bool;
                                if (!var72) {
                                    var var555: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var557: Int;
                                    var557 = cast(var158, Int);
                                    var var560: Int;
                                    var560 = var63 + var466 * var555.wid;
                                    if (var560 >= var555.fastSpots.length) {
                                        var74 = false;
                                    } else {
                                        var var565: SpotFlags;
                                        var565 = var555.fastSpots[var560];
                                        if (var565 != null && (var557 > 31 ? var565.high : var565.low) & 1 << var557 != 0) { var74 = true; } else { var74 = false; }
                                    }
                                } else {
                                    var74 = true;
                                }
                                if (!var74) {
                                    var465 = false;
                                    break;
                                }
                                var var575: Int;
                                var575 = var464 - var460;
                                var464 = var575;
                                if (var575 < 0) {
                                    var63 += var64;
                                    var464 += var457;
                                }
                            }
                        } else {
                            for (var582 in var231...(var44 + 1)) {
                                var var584: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var var620: LevelMap;
                                var var675: Bool;
                                if (!(var582 >= 0 && var582 < var584.wid && var63 >= 0 && var63 < var584.hei) || (var582 >= 0 && var582 < var584.wid && var63 >= 0 && var63 < var584.hei ? var584.collisions[var582 + var63 * var584.wid] & 1 != 0 : true) && var584.collisions[var582 + var63 * var584.wid] & 4 == 0) {
                                    if (var157) {
                                        if (roundtripReceiver._level == null) {
                                            var620 = null;
                                        } else {
                                            var620 = roundtripReceiver._level.map;
                                        }
                                        if (var582 >= 0 && var582 < var620.wid && var63 >= 0 && var63 < var620.hei) {
                                            if (var620.collisions[var582 + var63 * var620.wid] & 8 != 0) {
                                                if (var620.hasColl(var582, var63 + 1)) {
                                                    var roundtripIndex = var63 - 1;
                                                    var675 = var582 >= 0 && var582 < var620.wid && roundtripIndex >= 0 && roundtripIndex < var620.hei && var620.collisions[var582 + (roundtripIndex) * var620.wid] & 512 != 0;
                                                } else {
                                                    var675 = true;
                                                }
                                            } else {
                                                var675 = false;
                                            }
                                        } else {
                                            var675 = false;
                                        }
                                    } else {
                                        var675 = false;
                                    }
                                } else {
                                    var675 = true;
                                }
                                var var685: Bool;
                                if (!var675) {
                                    var var677: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var679: Int;
                                    var679 = cast(var158, Int);
                                    var var682: Int;
                                    var682 = var582 + var63 * var677.wid;
                                    if (var682 >= var677.fastSpots.length) {
                                        var685 = false;
                                    } else {
                                        var var688: SpotFlags;
                                        var688 = var677.fastSpots[var682];
                                        if (var688 != null && (var679 > 31 ? var688.high : var688.low) & 1 << var679 != 0) { var685 = true; } else { var685 = false; }
                                    }
                                } else {
                                    var685 = true;
                                }
                                if (!var685) {
                                    var465 = false;
                                    break;
                                }
                                var var698: Int;
                                var698 = var464 - var460;
                                var464 = var698;
                                if (var698 < 0) {
                                    var63 += var64;
                                    var464 += var457;
                                }
                            }
                        }
                        var186 = var465;
                    }
                } else {
                    var var702: Int;
                    var702 = var195;
                    var var703: Int;
                    var703 = var208;
                    var var704: Int;
                    var704 = var217;
                    var var705: Int;
                    var705 = var230;
                    var var75: ((Int, Int) -> Bool) = (var157 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var75(var195, var208) && var75(var217, var230))) {
                        var186 = false;
                    } else {
                        var var709: Int;
                        var709 = var230 - var208;
                        var var710: Int;
                        var710 = var217 - var195;
                        var var712: Int;
                        var712 = (var709 < 0 ? -var709 : var709);
                        var var714: Int;
                        var714 = (var710 < 0 ? -var710 : var710);
                        var var715: Bool;
                        var715 = var712 > var714;
                        if (var715) {
                            var702 = var208;
                            var703 = var195;
                            var704 = var230;
                            var705 = var217;
                        }
                        if (var704 < var702) {
                            var var716: Int;
                            var716 = var702;
                            var702 = var704;
                            var704 = var716;
                            var var717: Int;
                            var717 = var703;
                            var703 = var705;
                            var705 = var717;
                        }
                        var var718: Int;
                        var718 = var704 - var702;
                        var var719: Int;
                        var719 = var705 - var703;
                        var var723: Int;
                        var var723T: Int = (var719 < 0 ? -var719 : var719);
                        var723 = Math.floor(var723T);
                        var var727: Int;
                        var727 = Math.floor(var718 / 2.0);
                        var var728: Int;
                        var728 = var703;
                        var var729: Int;
                        var729 = (var703 < var705 ? 1 : -1);
                        var var730: Bool;
                        var730 = true;
                        if (var715) {
                            for (var734 in var702...(var704 + 1)) {
                                if (!var75(var728, var734)) {
                                    var730 = false;
                                    break;
                                }
                                var var737: Int;
                                var737 = var727 - var723;
                                var727 = var737;
                                if (var737 < 0) {
                                    var728 += var729;
                                    var727 += var718;
                                }
                            }
                        } else {
                            for (var744 in var702...(var704 + 1)) {
                                if (!var75(var744, var728)) {
                                    var730 = false;
                                    break;
                                }
                                var var747: Int;
                                var747 = var727 - var723;
                                var727 = var747;
                                if (var747 < 0) {
                                    var728 += var729;
                                    var727 += var718;
                                }
                            }
                        }
                        var186 = var730;
                    }
                }
            }
        } else {
            var186 = false;
        }
        if (var186 && this.canGreet(this._level.game.hero) && !this.cd._hasSetF(520093696, 99999.0 * this.cd.baseFps, false)) {
            this.onGreet(this._level.game.hero);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.FisherBarqueExit.__eclids;
    }

    @:generated public static function __anon_25218(): Void {
    }

    @:generated public static function __anon_25220(): Void {
    }

    @:generated public static function __anon_25222(): Void {
    }

    @:generated public static function __anon_25224(): Void {
    }

    @:generated public static function __anon_25226(): Void {
    }

    @:generated public static function __anon_25228(): Void {
    }

    @:generated public static function __anon_25230(): Void {
    }
}
