// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_9656;
import tool.Cooldown.__ClosureCtx_11199;
class ChallengeGuy extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.ChallengeGuy);
    public static var __eclids: Array<Int> = [33630, 151, 47977, 38538];

    public var glowSpr: HSprite;
    public var light: tool.EntityLight;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.ChallengeGuy);
        super.autoPlace(r, null, null);
        this.hei = 78.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/ghost.atlas"), "npcGhostIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcGhostTalk", 1, 0.2, () -> this.cd.fastCheck.exists(228589568));
        this.spr.get_anim().registerStateAnim("npcGhostIdle", 0, 0.2, null);
        this.glowSpr = new HSprite(Assets.lib.get("atlas/ghost.atlas"), "npcGhostIdleGlow", 0, null);
        this._level.scroller.addChildAt(this.glowSpr, this.curLayer);
        var glowSprPivot: SpritePivot = this.glowSpr.pivot;
        glowSprPivot.centerFactorX = 0.5;
        glowSprPivot.centerFactorY = 1.0;
        glowSprPivot.usingFactor = true;
        glowSprPivot.isUndefined = false;
        this.glowSpr.onAnimManAlloc = (a) -> a.genSpeed = 0.5;
        var glowSpr2: HSprite = this.glowSpr;
        glowSpr2.posChanged = true;
        glowSpr2.x = (this.cx + this.xr) * 24.0;
        glowSpr2.posChanged = true;
        glowSpr2.y = (this.cy + this.yr) * 24.0;
        this.glowSpr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.0);
        this.light = super.createConfLight("NpcGhost");
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress > 0) {
            return;
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> this.setPosCase(by.cx - 2, by.cy, null, null), 0, null);
        gc.cm.__add(() -> __anon_25410(__ClosureCtx_11199.Ctx(gc, this)), 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "BOUH !", null), 12589080, null, null), 0, null);
        gc.cm.__add(() -> this._level.fx.attackAnnounce(by), 0, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(() -> __anon_25419(__ClosureCtx_11199.Ctx(gc, this)), 0, null);
        gc.cm.__add(() -> by.bumpAwayFrom(this, 1.2, null), 0, null);
        gc.cm.__add(function() {}, 800, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "NYAH AH AH AH AH AH AH AH AH AH AH AH", null), 12589080, null, null), 0, null);
        gc.cm.__add(function() {}, 1500, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Alors comme ça, tu as réussi à trouver cet endroit...", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("yes", null, null); }, 0, null);
        gc.cm.__add(function() {}, 1000, null);
        gc.cm.__add(() -> this._level.fx.attackAnnounce(by), 0, null);
        gc.cm.__add(() -> __anon_25431(__ClosureCtx_11199.Ctx(gc, this)), 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(() -> __anon_25436(__ClosureCtx_9656.Ctx(by, gc)), 0, null);
        gc.cm.__add(() -> this.setPosCase(by.cx + 7, by.cy, null, null), 0, null);
        gc.cm.__add(() -> this.lookAt(by), 0, null);
        gc.cm.__add(() -> __anon_25440(__ClosureCtx_11199.Ctx(gc, this)), 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(function() {}, 1500, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(() -> this._level.fx.attackAnnounce(by), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Et tu aimerais bien prendre ces trésors, hein ?", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(function() {}, 300, null);
        gc.cm.__add(function() { by.spr.get_anim().play("ohYes", null, null); }, 0, null);
        gc.cm.__add(function() {}, 1000, null);
        gc.cm.__add(() -> __anon_25455(__ClosureCtx_11199.Ctx(gc, this)), 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(() -> __anon_25460(__ClosureCtx_9656.Ctx(by, gc)), 0, null);
        gc.cm.__add(() -> this.setPosCase(by.cx - 4, by.cy, null, null), 0, null);
        gc.cm.__add(() -> this.lookAt(by), 0, null);
        gc.cm.__add(() -> __anon_25464(__ClosureCtx_11199.Ctx(gc, this)), 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(function() {}, 1000, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(() -> this._level.fx.attackAnnounce(by), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Et bien sache que si tu décides de les prendre, sortir d'ici sera beaucoup moins aisé que d'y entrer...", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() { by.spr.get_anim().play("what", null, null); }, 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Bonne chance... NYAH AH AH AH AH AH AH", null), 12589080, null, null), 0, null);
        gc.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 0.0, 500.0);
    }, 0, null);
        gc.cm.__add(function() {}, 2500, null);
        gc.cm.__add(() -> this.onComplete(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.onSkip = this.onComplete;
    }

    public override function onFocus(): Void {
    }

    public function onComplete(): Void {
        var var8: User;
        var var13: (Void -> Float);
        var var15: ((Float) -> Void);
        var var30: User;
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        if (this._level == null) {
            var8 = null;
        } else {
            var8 = this._level.game.user;
        }
        var8.story.incNpcProgress(this.npcId);
        var tw2: Tweenie = this.tw;
        var var12: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = () -> cast(var12(), Float);
        }
        var var14: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var15 = var14;
        var _tween: Tween = Tweenie.inlineL357(tw2, var13, var15, null, 0.0, 300.0);
        if (this._level == null) {
            var30 = null;
        } else {
            var30 = this._level.game.user;
        }
        this.progress = cast(var30.story.getNpcProgress(this.npcId), Int);
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this._level.game.hero, null);
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        var var5: Float;
        var var72: Float;
        var var77: Float;
        var var90: Float;
        var var22: Bool;
        var var20: LevelMap;
        var hCx: Int;
        var hCy: Int;
        var var121: Bool;
        var var127: Int;
        var var135: Int;
        var var144: Int;
        var var157: Int;
        var var158: Int;
        var var32: Int;
        var var33: Int;
        var var34: Int;
        var var160: LevelMap;
        var var25: LevelMap;
        var var40: Bool;
        var var246: LevelMap;
        var var248: Int;
        var var251: Int;
        var var43: Bool;
        var var44: SpotFlags;
        var var256: Int;
        var var262: LevelMap;
        var var38: LevelMap;
        var var47: Bool;
        var var353: LevelMap;
        var var355: Int;
        var var358: Int;
        var var48: Bool;
        var var363: SpotFlags;
        var var367: Int;
        var var372: Bool;
        var var375: Int;
        var var376: Int;
        var var378: Int;
        var var380: Int;
        var var381: Bool;
        var var382: Int;
        var var383: Int;
        var var384: Int;
        var var385: Int;
        var var387: Int;
        var var391: Int;
        var var52: Int;
        var var53: Int;
        var var392: Bool;
        var var55: Int;
        var var395: LevelMap;
        var wid2: Int;
        var var414: Bool;
        var wid3: Int;
        var var428: LevelMap;
        var var61: Bool;
        var var482: LevelMap;
        var var484: Int;
        var wid4: Int;
        var var487: Int;
        var var63: Bool;
        var var492: SpotFlags;
        var var496: Int;
        var var502: Int;
        var var508: Int;
        var var511: LevelMap;
        var wid5: Int;
        var var533: Bool;
        var wid6: Int;
        var var547: LevelMap;
        var var602: Bool;
        var var604: LevelMap;
        var var606: Int;
        var wid7: Int;
        var var609: Int;
        var var612: Bool;
        var var615: SpotFlags;
        var var619: Int;
        var var625: Int;
        var var629: Int;
        var var630: Int;
        var var631: Int;
        var var632: Int;
        var var64: ((Int, Int) -> Bool);
        var var636: Int;
        var var637: Int;
        var var639: Int;
        var var641: Int;
        var var642: Bool;
        var var643: Int;
        var var644: Int;
        var var645: Int;
        var var646: Int;
        var var650: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var657: Bool;
        var var660: Int;
        var var664: Int;
        var var670: Int;
        var var674: Int;
        var var681: LevelMap;
        var var684: LevelMap;
        var hCx2: Int;
        var var689: Int;
        var hYr: Float;
        var var709: LevelMap;
        var groundYr: Float;
        var var741: Bool;
        var var721: LevelMap;
        var var723: Int;
        var var724: Int;
        var var750: Bool;
        var var755: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var774: Bool;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (h == null) {
            var5 = 99999.0;
        } else {
            if (h == null) {
                var72 = 99999.0;
            } else {
                var77 = this.cx + this.xr - (h.cx + h.xr);
                var90 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var72 = var77 * var77 + var90 * var90;
            }
            var5 = Math.sqrt(var72);
        }
        if (var5 <= 2.0) {
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var22 = false;
            } else {
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                hCx = h.cx;
                hCy = h.cy;
                var22 = hCx < 0 || hCx >= var20.wid || hCy < 0 || hCy >= var20.hei || var20.collisions[hCx + hCy * var20.wid] & 1 != 0;
            }
            if (var22) {
                var121 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var127 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var135 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var144 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var157 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var158 = var127;
                    var32 = var135;
                    var33 = var144;
                    var34 = var157;
                    if (this._level == null) {
                        var160 = null;
                    } else {
                        var160 = this._level.map;
                    }
                    if (var127 >= 0 && var127 < var160.wid && var135 >= 0 && var135 < var160.hei) {
                        if (var127 < 0 || var127 >= var160.wid || var135 < 0 || var135 >= var160.hei || var160.collisions[var127 + var135 * var160.wid] & 1 != 0 && var160.collisions[var127 + var135 * var160.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var25 = null;
                                } else {
                                    var25 = this._level.map;
                                }
                                if (var127 >= 0 && var127 < var25.wid && var135 >= 0 && var135 < var25.hei) {
                                    if (var25.collisions[var127 + var135 * var25.wid] & 8 != 0) {
                                        if (var127 < 0 || var127 >= var25.wid || var135 + 1 < 0 || var135 + 1 >= var25.hei || var25.collisions[var127 + (var135 + 1) * var25.wid] & 1 != 0) {
                                            var40 = var127 >= 0 && var127 < var25.wid && var135 - 1 >= 0 && var135 - 1 < var25.hei && var25.collisions[var127 + (var135 - 1) * var25.wid] & 512 != 0;
                                        } else {
                                            var40 = true;
                                        }
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var25 = null;
                            } else {
                                var25 = this._level.map;
                            }
                            if (var127 >= 0 && var127 < var25.wid && var135 >= 0 && var135 < var25.hei) {
                                if (var25.collisions[var127 + var135 * var25.wid] & 8 != 0) {
                                    if (var127 < 0 || var127 >= var25.wid || var135 + 1 < 0 || var135 + 1 >= var25.hei || var25.collisions[var127 + (var135 + 1) * var25.wid] & 1 != 0) {
                                        var40 = var127 >= 0 && var127 < var25.wid && var135 - 1 >= 0 && var135 - 1 < var25.hei && var25.collisions[var127 + (var135 - 1) * var25.wid] & 512 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    }
                    if (!var40) {
                        if (this._level == null) {
                            var246 = null;
                        } else {
                            var246 = this._level.map;
                        }
                        var248 = cast(null, Int);
                        var251 = var127 + var135 * var246.wid;
                        if (var251 >= var246.fastSpots.length) {
                            var43 = false;
                        } else {
                            var44 = var246.fastSpots[var251];
                            if (var44 != null) {
                                if (var248 > 31) {
                                    var256 = var44.high;
                                } else {
                                    var256 = var44.low;
                                }
                                var43 = var256 & 1 << var248 != 0;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        var43 = true;
                    }
                    if (var43) {
                        if (this._level == null) {
                            var262 = null;
                        } else {
                            var262 = this._level.map;
                        }
                        if (var144 >= 0 && var144 < var262.wid && var157 >= 0 && var157 < var262.hei) {
                            if (var144 < 0 || var144 >= var262.wid || var157 < 0 || var157 >= var262.hei || var262.collisions[var144 + var157 * var262.wid] & 1 != 0 && var262.collisions[var144 + var157 * var262.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var38 = null;
                                    } else {
                                        var38 = this._level.map;
                                    }
                                    if (var144 >= 0 && var144 < var38.wid && var157 >= 0 && var157 < var38.hei) {
                                        if (var38.collisions[var144 + var157 * var38.wid] & 8 != 0) {
                                            if (var144 < 0 || var144 >= var38.wid || var157 + 1 < 0 || var157 + 1 >= var38.hei || var38.collisions[var144 + (var157 + 1) * var38.wid] & 1 != 0) {
                                                var47 = var144 >= 0 && var144 < var38.wid && var157 - 1 >= 0 && var157 - 1 < var38.hei && var38.collisions[var144 + (var157 - 1) * var38.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = this._level.map;
                                }
                                if (var144 >= 0 && var144 < var38.wid && var157 >= 0 && var157 < var38.hei) {
                                    if (var38.collisions[var144 + var157 * var38.wid] & 8 != 0) {
                                        if (var144 < 0 || var144 >= var38.wid || var157 + 1 < 0 || var157 + 1 >= var38.hei || var38.collisions[var144 + (var157 + 1) * var38.wid] & 1 != 0) {
                                            var47 = var144 >= 0 && var144 < var38.wid && var157 - 1 >= 0 && var157 - 1 < var38.hei && var38.collisions[var144 + (var157 - 1) * var38.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        if (!var47) {
                            if (this._level == null) {
                                var353 = null;
                            } else {
                                var353 = this._level.map;
                            }
                            var355 = cast(null, Int);
                            var358 = var144 + var157 * var353.wid;
                            if (var358 >= var353.fastSpots.length) {
                                var48 = false;
                            } else {
                                var363 = var353.fastSpots[var358];
                                if (var363 != null) {
                                    if (var355 > 31) {
                                        var367 = var363.high;
                                    } else {
                                        var367 = var363.low;
                                    }
                                    var48 = var367 & 1 << var355 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        var372 = !var48;
                    } else {
                        var372 = true;
                    }
                    if (var372) {
                        var121 = false;
                    } else {
                        var375 = var157 - var135;
                        var376 = var144 - var127;
                        var378 = (var375 < 0 ? -var375 : var375);
                        var380 = (var376 < 0 ? -var376 : var376);
                        var381 = var378 > var380;
                        if (var378 > var380) {
                            var158 = var135;
                            var32 = var127;
                            var33 = var157;
                            var34 = var144;
                        }
                        if (var33 < var158) {
                            var382 = var158;
                            var158 = var33;
                            var33 = var382;
                            var383 = var32;
                            var32 = var34;
                            var34 = var383;
                        }
                        var384 = var33 - var158;
                        var385 = var34 - var32;
                        var387 = Math.floor((var34 - var32 < 0 ? -var385 : var385));
                        var391 = Math.floor(var384 / 2.0);
                        var52 = var32;
                        var53 = (var32 < var34 ? 1 : -1);
                        var392 = true;
                        if (var381) {
                            var55 = var33 + 1;
                            for (var393 in var158...var55) {
                                if (this._level == null) {
                                    var395 = null;
                                } else {
                                    var395 = this._level.map;
                                }
                                if (var52 >= 0 && var52 < var395.wid && var393 >= 0 && var393 < var395.hei) {
                                    if (var52 >= 0 && var52 < var395.wid && var393 >= 0 && var393 < var395.hei) {
                                        wid2 = var395.wid;
                                        var414 = var395.collisions[var52 + var393 * var395.wid] & 1 != 0;
                                    } else {
                                        var414 = true;
                                    }
                                    if (var414) {
                                        wid3 = var395.wid;
                                        if (var395.collisions[var52 + var393 * var395.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var428 = null;
                                                } else {
                                                    var428 = this._level.map;
                                                }
                                                if (var52 >= 0 && var52 < var428.wid && var393 >= 0 && var393 < var428.hei) {
                                                    if (var428.collisions[var52 + var393 * var428.wid] & 8 != 0) {
                                                        if (var52 < 0 || var52 >= var428.wid || var393 + 1 < 0 || var393 + 1 >= var428.hei || var428.collisions[var52 + (var393 + 1) * var428.wid] & 1 != 0) {
                                                            var61 = var52 >= 0 && var52 < var428.wid && var393 - 1 >= 0 && var393 - 1 < var428.hei && var428.collisions[var52 + (var393 - 1) * var428.wid] & 512 != 0;
                                                        } else {
                                                            var61 = true;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var428 = null;
                                        } else {
                                            var428 = this._level.map;
                                        }
                                        if (var52 >= 0 && var52 < var428.wid && var393 >= 0 && var393 < var428.hei) {
                                            if (var428.collisions[var52 + var393 * var428.wid] & 8 != 0) {
                                                if (var52 < 0 || var52 >= var428.wid || var393 + 1 < 0 || var393 + 1 >= var428.hei || var428.collisions[var52 + (var393 + 1) * var428.wid] & 1 != 0) {
                                                    var61 = var52 >= 0 && var52 < var428.wid && var393 - 1 >= 0 && var393 - 1 < var428.hei && var428.collisions[var52 + (var393 - 1) * var428.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                }
                                if (!var61) {
                                    if (this._level == null) {
                                        var482 = null;
                                    } else {
                                        var482 = this._level.map;
                                    }
                                    var484 = cast(null, Int);
                                    wid4 = var482.wid;
                                    var487 = var52 + var393 * var482.wid;
                                    if (var487 >= var482.fastSpots.length) {
                                        var63 = false;
                                    } else {
                                        var492 = var482.fastSpots[var487];
                                        if (var492 != null) {
                                            if (var484 > 31) {
                                                var496 = var492.high;
                                            } else {
                                                var496 = var492.low;
                                            }
                                            var63 = var496 & 1 << var484 != 0;
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                } else {
                                    var63 = true;
                                }
                                if (!var63) {
                                    var392 = false;
                                    break;
                                }
                                var502 = var391 - var387;
                                var391 = var502;
                                if (var502 < 0) {
                                    var52 += var53;
                                    var391 += var384;
                                }
                            }
                        } else {
                            var508 = var33 + 1;
                            for (var509 in var158...var508) {
                                if (this._level == null) {
                                    var511 = null;
                                } else {
                                    var511 = this._level.map;
                                }
                                if (var509 >= 0 && var509 < var511.wid && var52 >= 0 && var52 < var511.hei) {
                                    if (var509 >= 0 && var509 < var511.wid && var52 >= 0 && var52 < var511.hei) {
                                        wid5 = var511.wid;
                                        var533 = var511.collisions[var509 + var52 * var511.wid] & 1 != 0;
                                    } else {
                                        var533 = true;
                                    }
                                    if (var533) {
                                        wid6 = var511.wid;
                                        if (var511.collisions[var509 + var52 * var511.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var547 = null;
                                                } else {
                                                    var547 = this._level.map;
                                                }
                                                if (var509 >= 0 && var509 < var547.wid && var52 >= 0 && var52 < var547.hei) {
                                                    if (var547.collisions[var509 + var52 * var547.wid] & 8 != 0) {
                                                        if (var509 < 0 || var509 >= var547.wid || var52 + 1 < 0 || var52 + 1 >= var547.hei || var547.collisions[var509 + (var52 + 1) * var547.wid] & 1 != 0) {
                                                            var602 = var509 >= 0 && var509 < var547.wid && var52 - 1 >= 0 && var52 - 1 < var547.hei && var547.collisions[var509 + (var52 - 1) * var547.wid] & 512 != 0;
                                                        } else {
                                                            var602 = true;
                                                        }
                                                    } else {
                                                        var602 = false;
                                                    }
                                                } else {
                                                    var602 = false;
                                                }
                                            } else {
                                                var602 = false;
                                            }
                                        } else {
                                            var602 = true;
                                        }
                                    } else {
                                        var602 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var547 = null;
                                        } else {
                                            var547 = this._level.map;
                                        }
                                        if (var509 >= 0 && var509 < var547.wid && var52 >= 0 && var52 < var547.hei) {
                                            if (var547.collisions[var509 + var52 * var547.wid] & 8 != 0) {
                                                if (var509 < 0 || var509 >= var547.wid || var52 + 1 < 0 || var52 + 1 >= var547.hei || var547.collisions[var509 + (var52 + 1) * var547.wid] & 1 != 0) {
                                                    var602 = var509 >= 0 && var509 < var547.wid && var52 - 1 >= 0 && var52 - 1 < var547.hei && var547.collisions[var509 + (var52 - 1) * var547.wid] & 512 != 0;
                                                } else {
                                                    var602 = true;
                                                }
                                            } else {
                                                var602 = false;
                                            }
                                        } else {
                                            var602 = false;
                                        }
                                    } else {
                                        var602 = false;
                                    }
                                }
                                if (!var602) {
                                    if (this._level == null) {
                                        var604 = null;
                                    } else {
                                        var604 = this._level.map;
                                    }
                                    var606 = cast(null, Int);
                                    wid7 = var604.wid;
                                    var609 = var509 + var52 * var604.wid;
                                    if (var609 >= var604.fastSpots.length) {
                                        var612 = false;
                                    } else {
                                        var615 = var604.fastSpots[var609];
                                        if (var615 != null) {
                                            if (var606 > 31) {
                                                var619 = var615.high;
                                            } else {
                                                var619 = var615.low;
                                            }
                                            var612 = var619 & 1 << var606 != 0;
                                        } else {
                                            var612 = false;
                                        }
                                    }
                                } else {
                                    var612 = true;
                                }
                                if (!var612) {
                                    var392 = false;
                                    break;
                                }
                                var625 = var391 - var387;
                                var391 = var625;
                                if (var625 < 0) {
                                    var52 += var53;
                                    var391 += var384;
                                }
                            }
                        }
                        var121 = var392;
                    }
                } else {
                    var629 = var127;
                    var630 = var135;
                    var631 = var144;
                    var632 = var157;
                    if (false) {
                        var64 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var64 = this.isPositionEmpty;
                    }
                    if (var64(var127, var135) && var64(var144, var157)) {
                        var636 = var157 - var135;
                        var637 = var144 - var127;
                        var639 = (var636 < 0 ? -var636 : var636);
                        var641 = (var637 < 0 ? -var637 : var637);
                        var642 = var639 > var641;
                        if (var639 > var641) {
                            var629 = var135;
                            var630 = var127;
                            var631 = var157;
                            var632 = var144;
                        }
                        if (var631 < var629) {
                            var643 = var629;
                            var629 = var631;
                            var631 = var643;
                            var644 = var630;
                            var630 = var632;
                            var632 = var644;
                        }
                        var645 = var631 - var629;
                        var646 = var632 - var630;
                        var650 = Math.floor((var632 - var630 < 0 ? -var646 : var646));
                        var654 = Math.floor(var645 / 2.0);
                        var655 = var630;
                        var656 = (var630 < var632 ? 1 : -1);
                        var657 = true;
                        if (var642) {
                            var660 = var631 + 1;
                            for (var661 in var629...var660) {
                                if (!var64(var655, var661)) {
                                    var657 = false;
                                    break;
                                }
                                var664 = var654 - var650;
                                var654 = var664;
                                if (var664 < 0) {
                                    var655 += var656;
                                    var654 += var645;
                                }
                            }
                        } else {
                            var670 = var631 + 1;
                            for (var671 in var629...var670) {
                                if (!var64(var671, var655)) {
                                    var657 = false;
                                    break;
                                }
                                var674 = var654 - var650;
                                var654 = var674;
                                if (var674 < 0) {
                                    var655 += var656;
                                    var654 += var645;
                                }
                            }
                        }
                        var121 = var657;
                    } else {
                        var121 = false;
                    }
                }
            }
        } else {
            var121 = false;
        }
        if (var121) {
            if (h._level != null) {
                if (h._level == null) {
                    var681 = null;
                } else {
                    var681 = h._level.map;
                }
                if (var681 != null) {
                    if (h._level == null) {
                        var684 = null;
                    } else {
                        var684 = h._level.map;
                    }
                    hCx2 = h.cx;
                    var689 = h.cy + 1;
                    if (hCx2 < 0 || hCx2 >= var684.wid || var689 < 0 || var689 >= var684.hei || var684.collisions[hCx2 + var689 * var684.wid] & 1 != 0) {
                        hYr = h.yr;
                        if (h._level == null) {
                            var709 = null;
                        } else {
                            var709 = h._level.map;
                        }
                        groundYr = var709.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= groundYr && h.dy == 0.0) {
                            var741 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var721 = null;
                                } else {
                                    var721 = h._level.map;
                                }
                                var723 = h.cx;
                                var724 = h.cy;
                                var741 = var723 >= 0 && var723 < var721.wid && var724 >= 0 && var724 < var721.hei && var721.collisions[var723 + var724 * var721.wid] & 512 != 0;
                            } else {
                                var741 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var721 = null;
                            } else {
                                var721 = h._level.map;
                            }
                            var723 = h.cx;
                            var724 = h.cy;
                            var741 = var723 >= 0 && var723 < var721.wid && var724 >= 0 && var724 < var721.hei && var721.collisions[var723 + var724 * var721.wid] & 512 != 0;
                        } else {
                            var741 = false;
                        }
                    }
                } else {
                    var741 = false;
                }
            } else {
                var741 = false;
            }
        } else {
            var741 = false;
        }
        if (var741 && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var747: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(880803840)) {
                var750 = true;
            } else {
                var755 = Math.ffloor(var747 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(880803840);
                if (get2 == null || !(var755 < get2.frames) || !false) {
                    if (var755 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var755;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(880803840, var755);
                            cd2.fastCheck.set(880803840, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var750 = false;
            }
            var774 = !var750;
        } else {
            var774 = false;
        }
        if (var774) {
            this.onActivate(h, false);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var glowSpr2: HSprite = this.glowSpr;
        if (glowSpr2 != null && glowSpr2.parent != null) {
            glowSpr2.parent.removeChild(glowSpr2);
        }
        this.light.dispose();
    }

    public override function postUpdate(): Void {
        var pivot2: SpritePivot;
        var var64: LibGroup;
        var var66: LibGroup;
        var var69: FrameData;
        super.postUpdate();
        var glowSpr2: HSprite = this.glowSpr;
        glowSpr2.posChanged = true;
        glowSpr2.x = this.spr.x;
        glowSpr2.posChanged = true;
        glowSpr2.y = this.spr.y;
        var glowSpr3: HSprite = this.glowSpr;
        glowSpr3.posChanged = true;
        glowSpr3.scaleX = this.spr.scaleX;
        this.glowSpr.alpha = this.sprAlpha;
        var glowSpr4: HSprite = this.glowSpr;
        var sprFrame: Int = this.spr.frame;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                glowSpr4.groupName = null;
                glowSpr4.group = null;
                glowSpr4.frameData = null;
            }
            if (glowSpr4.allocated && glowSpr4.lib != null) {
                glowSpr4.lib.removeChild(glowSpr4);
            }
            glowSpr4.lib = null;
            if (glowSpr4.allocated) {
                glowSpr4.lib.addChild(glowSpr4);
            }
            if (glowSpr4.pivot.isUndefined) {
                pivot2 = glowSpr4.pivot;
                pivot2.centerFactorX = glowSpr4.lib.defaultCenterX;
                pivot2.centerFactorY = glowSpr4.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (null != null && glowSpr4.groupName != null) {
            glowSpr4.groupName = null;
        }
        if (!glowSpr4.destroyed && glowSpr4.lib != null && glowSpr4.groupName != null) {
            var lib3: SpriteLib = glowSpr4.lib;
            var groupName2: String = glowSpr4.groupName;
            if (groupName2 == null) {
                var64 = lib3.currentGroup;
            } else {
                var64 = lib3.groups.get(groupName2);
            }
            glowSpr4.group = var64;
            var lib2: SpriteLib = glowSpr4.lib;
            var groupName3: String = glowSpr4.groupName;
            if (groupName3 == null) {
                var66 = lib2.currentGroup;
            } else {
                var66 = lib2.groups.get(groupName3);
            }
            if (var66 == null) {
                var69 = null;
            } else {
                var69 = var66.frames[sprFrame];
            }
            glowSpr4.frameData = var69;
            if (glowSpr4.frameData == null) {
                throw 'Unknown frame: ${glowSpr4.groupName}($sprFrame)';
            }
            if (glowSpr4.rawTile == null) {
                glowSpr4.rawTile = glowSpr4.lib.pages[glowSpr4.frameData.page].clone();
            } else {
                glowSpr4.rawTile.setTexture(glowSpr4.lib.pages[glowSpr4.frameData.page].innerTex);
            }
            if (glowSpr4.lastPage != glowSpr4.frameData.page && glowSpr4.onPageChange != null) {
                glowSpr4.onPageChange();
            }
            glowSpr4.lastPage = glowSpr4.frameData.page;
            glowSpr4.setFrame(sprFrame);
        } else {
            glowSpr4.setEmptyTexture();
        }
        this.light.globalAlpha = this.sprAlpha;
    }

    public override function getCLID(): Int {
        return en.inter.npc.ChallengeGuy.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.ChallengeGuy.__eclids;
    }

    public static function __anon_25410(gc: __ClosureCtx_11199): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 100.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_11199.Ctx(__param, _): __param; }).cm.signal("twAlpha"));
    }

    public static function __anon_25414(): Void {
    }

    public static function __anon_25418(): Void {
    }

    public static function __anon_25419(gc: __ClosureCtx_11199): Void {
        (switch (gc) { case __ClosureCtx_11199.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).closeAllSays(), 600, null);
    }

    public static function __anon_25422(): Void {
    }

    public static function __anon_25424(): Void {
    }

    public static function __anon_25426(): Void {
    }

    public static function __anon_25429(): Void {
    }

    public static function __anon_25431(gc: __ClosureCtx_11199): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 300.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_11199.Ctx(__param, _): __param; }).cm.signal("twAlpha"));
    }

    public static function __anon_25435(): Void {
    }

    public static function __anon_25436(hero: __ClosureCtx_9656): Void {
        (switch (hero) { case __ClosureCtx_9656.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_9656.Ctx(__param, _): __param; }).spr.get_anim().play("remain", null, null).loop(null), 300, null);
    }

    public static function __anon_25440(gc: __ClosureCtx_11199): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 300.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_11199.Ctx(__param, _): __param; }).cm.signal("twAlpha"));
    }

    public static function __anon_25444(): Void {
    }

    public static function __anon_25445(): Void {
    }

    public static function __anon_25450(): Void {
    }

    public static function __anon_25452(): Void {
    }

    public static function __anon_25454(): Void {
    }

    public static function __anon_25455(gc: __ClosureCtx_11199): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 300.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_11199.Ctx(__param, _): __param; }).cm.signal("twAlpha"));
    }

    public static function __anon_25459(): Void {
    }

    public static function __anon_25460(hero: __ClosureCtx_9656): Void {
        (switch (hero) { case __ClosureCtx_9656.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_9656.Ctx(__param, _): __param; }).spr.get_anim().play("remain", null, null).loop(null), 300, null);
    }

    public static function __anon_25464(gc: __ClosureCtx_11199): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (gc) { case __ClosureCtx_11199.Ctx(_, __param): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 300.0);
        _tween.end(() -> (switch (gc) { case __ClosureCtx_11199.Ctx(__param, _): __param; }).cm.signal("twAlpha"));
    }

    public static function __anon_25468(): Void {
    }

    public static function __anon_25469(): Void {
    }

    public static function __anon_25475(): Void {
    }

    public static function __anon_25481(): Void {
    }
}
