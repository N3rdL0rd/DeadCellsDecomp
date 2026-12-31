// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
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
    @:generated public static var __eclids: Array<Int> = [33630, 151, 47977, 38538];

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
        this.glowSpr = new HSprite(Assets.lib.get("atlas/ghost.atlas"), "npcGhostIdleGlow");
        this._level.scroller.addChildAt(this.glowSpr, this.curLayer);
        var glowSprPivot: SpritePivot = this.glowSpr.pivot;
        glowSprPivot.centerFactorX = 0.5;
        glowSprPivot.centerFactorY = 1.0;
        glowSprPivot.usingFactor = true;
        glowSprPivot.isUndefined = false;
        this.glowSpr.onAnimManAlloc = function(a: AnimManager): Void {
            a.genSpeed = 0.5;
        };
        var glowSpr: HSprite = this.glowSpr;
        glowSpr.x = (this.cx + this.xr) * 24.0;
        glowSpr.y = (this.cy + this.yr) * 24.0;
        this.glowSpr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.0);
        this.light = super.createConfLight("NpcGhost");
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost8.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        gc.cm.__add(function(): Void {
            this.tw.create_(function(): Dynamic { return this.sprAlpha; }, function(this_: Dynamic): Void { this.set_sprAlpha(cast(this_, Float)); }, null, 1.0, null, 100.0).end(() -> gc.cm.signal("twAlpha"));
        }, 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "BOUH !", null), 12589080, null, null), 0, null);
        gc.cm.__add(() -> this._level.fx.attackAnnounce(by), 0, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this.closeAllSays(), 600, null);
        }, 0, null);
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
        gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;

            tw2.create_(function(): Dynamic { return this.sprAlpha; }, function(this_: Dynamic): Void { this.set_sprAlpha(cast(this_, Float)); }, null, 0.0, null, 300.0).end(() -> gc.cm.signal("twAlpha"));
        }, 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function(): Void { by.spr.get_anim().play("remain", null, null).loop(null); }, 300, null);
        }, 0, null);
        gc.cm.__add(() -> this.setPosCase(by.cx + 7, by.cy, null, null), 0, null);
        gc.cm.__add(() -> this.lookAt(by), 0, null);
        gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;

            tw2.create_(function(): Dynamic { return this.sprAlpha; }, function(this_: Dynamic): Void { this.set_sprAlpha(cast(this_, Float)); }, null, 1.0, null, 300.0).end(() -> gc.cm.signal("twAlpha"));
        }, 0, null);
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
        gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;

            tw2.create_(function(): Dynamic { return this.sprAlpha; }, function(this_: Dynamic): Void { this.set_sprAlpha(cast(this_, Float)); }, null, 0.0, null, 300.0).end(() -> gc.cm.signal("twAlpha"));
        }, 0, null);
        gc.cm.__add(function() {}, 0, "twAlpha");
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function(): Void { by.spr.get_anim().play("remain", null, null).loop(null); }, 300, null);
        }, 0, null);
        gc.cm.__add(() -> this.setPosCase(by.cx - 4, by.cy, null, null), 0, null);
        gc.cm.__add(() -> this.lookAt(by), 0, null);
        gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;
            tw2.create_(function(): Dynamic { return this.sprAlpha; }, function(this_: Dynamic): Void { this.set_sprAlpha(cast(this_, Float)); }, null, 1.0, null, 300.0).end(() -> gc.cm.signal("twAlpha"));
        }, 0, null);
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
        gc.cm.__add(function(): Void {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.sprAlpha; }, function(_setV: Dynamic): Void { this.set_sprAlpha(cast(_setV, Float)); }, null, 0.0, null, 500.0);
    }, 0, null);
        gc.cm.__add(function() {}, 2500, null);
        gc.cm.__add(() -> this.onComplete(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.onSkip = this.onComplete;
    }

    public override function onFocus(): Void {
    }

    public function onComplete(): Void {
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(this.npcId);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.sprAlpha; }, function(_setV: Dynamic): Void { this.set_sprAlpha(cast(_setV, Float)); }, null, 0.0, 300.0);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(this.npcId), Int);
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this._level.game.hero, null);
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var value: Float;
        if (h == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (h == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (h.cx + h.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var flag: Bool;
        if (value <= 2.0) {
            var flag2:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                hasColl = levelMap.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag2) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag3 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag6 = n4 >= 0 && n4 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n4 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag8: Bool;
                        flag8 = n16 > n17;
                        if (flag8) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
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
                        var n20: Int;
                        n20 = n8 - n6;
                        var n21: Int;
                        n21 = n9 - n7;
                        var n22: Int;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        n22 = Math.floor(n23);
                        var n24: Int;
                        n24 = Math.floor(n20 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag10 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var n28: Int;
                                    n28 = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n24 - n22;
                                n24 = n29;
                                if (n29 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var n31: Int;
                                    n31 = i2 + n25 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n32: Int;
                                n32 = n24 - n22;
                                n24 = n32;
                                if (n32 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag = flag9;
                    }
                } else {
                    var n33: Int;
                    n33 = n2;
                    var n34: Int;
                    n34 = n3;
                    var n35: Int;
                    n35 = n4;
                    var n36: Int;
                    n36 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag = false;
                    } else {
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var flag14: Bool;
                        flag14 = n39 > n40;
                        if (flag14) {
                            n33 = n3;
                            n34 = n2;
                            n35 = n5;
                            n36 = n4;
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
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        var n46: Int = (n44 < 0 ? -n44 : n44);
                        n45 = Math.floor(n46);
                        var n47: Int;
                        n47 = Math.floor(n43 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n47 - n45;
                                n47 = n50;
                                if (n50 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag15 = false;
                                    break;
                                }
                                var n51: Int;
                                n51 = n47 - n45;
                                n47 = n51;
                                if (n51 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        }
                        flag = flag15;
                    }
                }
            }
        } else {
            flag = false;
        }
        var flag16: Bool;
        if (flag) {
            if (h._level != null) {
                var levelMap14: LevelMap = (h._level == null ? null : h._level.map);
                if (levelMap14 != null) {
                    var levelMap15: LevelMap = (h._level == null ? null : h._level.map);
                    var hCx2: Int;
                    hCx2 = h.cx;
                    var n52: Int;
                    n52 = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, n52)) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag16 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = h._level.map;
                            }
                            cx = h.cx;
                            cy = h.cy;
                            flag16 = cx >= 0 && cx < levelMap16.wid && cy >= 0 && cy < levelMap16.hei && levelMap16.collisions[cx + cy * levelMap16.wid] & 512 != 0;
                        } else {
                            flag16 = false;
                        }
                    }
                } else {
                    flag16 = false;
                }
            } else {
                flag16 = false;
            }
        } else {
            flag16 = false;
        }
        if (flag16 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var glowSpr: HSprite = this.glowSpr;
        if (glowSpr != null && glowSpr.parent != null) {
            glowSpr.parent.removeChild(glowSpr);
        }
        this.light.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glowSpr2: HSprite = this.glowSpr;
        glowSpr2.x = this.spr.x;
        glowSpr2.y = this.spr.y;
        var glowSpr3: HSprite = this.glowSpr;
        glowSpr3.scaleX = this.spr.scaleX;
        this.glowSpr.alpha = this.sprAlpha;
        var glowSpr4: HSprite = this.glowSpr;
        var sprFrame: Int = this.spr.frame;
                glowSpr4.set(null, null, sprFrame);
        this.light.globalAlpha = this.sprAlpha;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.ChallengeGuy.__eclids;
    }
}
