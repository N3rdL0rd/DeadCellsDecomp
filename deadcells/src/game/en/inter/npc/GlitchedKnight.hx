// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_11276;

class GlitchedKnight extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [39552, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var sentences: Array<String>;
    public var sentenceIndex: Int;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.GlitchedKnight);
        super.autoPlace(r, "flask", -1);
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/knight.atlas"), "npcKnightIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcKnightFlipIdleTalk", 3, 0.4, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("npcKnightIdleTalk", 2, 0.4, () -> this.cd.fastCheck.exists(228589568));
        this.spr.get_anim().registerStateAnim("npcKnightFlipIdle", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("npcKnightIdle", 0, 0.2, null);
        super.setGlitch(true);
    }

    public override function init(): Void {
        super.init();
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "Vous ne seriez pas le prisonnier décapité, vous ?", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "Vous avez perdu votre langue ?", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "Cela doit être étrange de revenir d'entre les morts.", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "Vous avez sûrement remarqué non ?", null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = GetText.inlineL113(langT6, "Vous ne pouvez plus mourir.", null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = GetText.inlineL113(langT7, "J'ignore pourquoi...", null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = GetText.inlineL113(langT8, "Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...", null);
        this.sentences = cast hl.types.ArrayObj.alloc(nativeArray);
        this.sentenceIndex = 0;
    }

    public override function canGreet(h: en.Hero): Bool {
        return this.progress > 0;
    }

    public function getSentence(): String {
        var s: String = this.sentences[this.sentenceIndex++];
        var sentenceIndex: Int = this.sentenceIndex;
        if (sentenceIndex >= this.sentences.length) {
            this.sentenceIndex = 0;
        }
        return s;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        var sentence: String = this.getSentence();
        if (this.life > 0 && !this.destroyed) {
            super.say(sentence, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress > 0 || this.cd.fastCheck.exists(878706688)) {
            var sentence: String = this.getSentence();
            if (this.life > 0 && !this.destroyed) {
                super.say(sentence, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get2 == null ? 0.0 : get2.frames);
                    cd3._setF(226492416, frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        var onComplete: (Void -> Void) = function() {
        var user: User;
        this.h.spr.get_anim().stopWithStateAnims();
        if (this.progress < 1) {
            if (this._level == null) {
                user = null;
            } else {
                user = this._level.game.user;
            }
            user.story.incNpcProgress(this.npcId);
        }
        this.closeAllSays();
        this.stopTalking();
        this._level.viewport.track(this.h, null);
    };
        this.setHeadFlip(false);
        if (this.progress == 0) {
            var gc: GameCinematic;
            gc = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 600, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous ne seriez pas le prisonnier décapité, vous ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> this.say("...", null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { this.h.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous avez perdu votre langue ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.", null), 12589080, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Cela doit être étrange de revenir d'entre les morts.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("travolta", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous avez sûrement remarqué non ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous ne pouvez plus mourir.", null), 12589080, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { this.h.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ignore pourquoi...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("what", null, null).onEnd(() -> gc.cm.signal("anim")); }, 0, null);
            gc.cm.__add(function() {}, 0, "anim");
            gc.cm.__add(() -> onComplete(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = onComplete;
        }
        this.cd._setS(878706688, 99999.0, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr: HSprite = this.spr;
            var inlineL243: Float = tool.Cooldown.inlineL243(spr.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr.x = inlineL243;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var flag: Bool;
        if (this.progress < 1) {
            var value: Float;
            if (h == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (h == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float = this.cx + this.xr - (h.cx + h.xr);
                    var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 6.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var flag3:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int = h.cx;
                var hCy: Int = h.cy;
                hasColl = levelMap.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var n5: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int = n2;
                    var n7: Int = n3;
                    var n8: Int = n4;
                    var n9: Int = n5;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag4 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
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
                        var n10: Int = cast(n, Int);
                        var n11: Int = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[n11];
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
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag7 = n4 >= 0 && n4 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n4 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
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
                            var n12: Int = cast(n, Int);
                            var n13: Int = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[n13];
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
                        var n14: Int = n5 - n3;
                        var n15: Int = n4 - n2;
                        var n16: Int = (n14 < 0 ? -n14 : n14);
                        var n17: Int = (n15 < 0 ? -n15 : n15);
                        var flag9: Bool = n16 > n17;
                        if (flag9) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n18: Int = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var n20: Int = n8 - n6;
                        var n21: Int = n9 - n7;
                        var n22: Int = (n21 < 0 ? -n21 : n21);
                        var n23: Int = Math.floor(n22);
                        var n24: Int = Math.floor(n20 / 2.0);
                        var n25: Int = n7;
                        var n26: Int = (n7 < n9 ? 1 : -1);
                        var flag10: Bool = true;
                        if (flag9) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var flag11: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag3) {
                                        var levelMap9: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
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
                                    var n27: Int = cast(n, Int);
                                    var n28: Int = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                n24 -= n23;
                                if (n24 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag3) {
                                        var levelMap12: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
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
                                    var n29: Int = cast(n, Int);
                                    var n30: Int = i2 + n25 * levelMap13.wid;
                                    if (n30 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[n30];
                                        if (fastSpot4 != null && (n29 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n29 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                n24 -= n23;
                                if (n24 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag2 = flag10;
                    }
                } else {
                    var n31: Int = n2;
                    var n32: Int = n3;
                    var n33: Int = n4;
                    var n34: Int = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag2 = false;
                    } else {
                        var n35: Int = n5 - n3;
                        var n36: Int = n4 - n2;
                        var n37: Int = (n35 < 0 ? -n35 : n35);
                        var n38: Int = (n36 < 0 ? -n36 : n36);
                        var flag15: Bool = n37 > n38;
                        if (flag15) {
                            n31 = n3;
                            n32 = n2;
                            n33 = n5;
                            n34 = n4;
                        }
                        if (n33 < n31) {
                            var n39: Int = n31;
                            n31 = n33;
                            n33 = n39;
                            var n40: Int = n32;
                            n32 = n34;
                            n34 = n40;
                        }
                        var n41: Int = n33 - n31;
                        var n42: Int = n34 - n32;
                        var n43: Int = (n42 < 0 ? -n42 : n42);
                        var n44: Int = Math.floor(n43);
                        var n45: Int = Math.floor(n41 / 2.0);
                        var n46: Int = n32;
                        var n47: Int = (n32 < n34 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n31...(n33 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                n45 -= n44;
                                if (n45 < 0) {
                                    n46 += n47;
                                    n45 += n41;
                                }
                            }
                        } else {
                            for (i4 in n31...(n33 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                    flag16 = false;
                                    break;
                                }
                                n45 -= n44;
                                if (n45 < 0) {
                                    n46 += n47;
                                    n45 += n41;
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
        var flag17: Bool;
        if (flag2) {
            if (h._level != null && (h._level == null ? null : h._level.map) != null) {
                var groundMap: LevelMap = (h._level == null ? null : h._level.map);
                var groundX: Int = h.cx;
                var groundY: Int = h.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0)) {
                    if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                        var slopeMap: LevelMap = (h._level == null ? null : h._level.map);
                        var slopeX: Int = h.cx;
                        var slopeY: Int = h.cy;
                        flag17 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag17 = false;
                    }
                } else {
                    flag17 = true;
                }
            } else {
                flag17 = false;
            }
        } else {
            flag17 = false;
        }
        if (flag17 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1));
            var flag18: Bool;
            if (dir != this.dir) {
                var value5: Float = this._level.game.hero.cx - this.cx;
                flag18 = (value5 < 0.0 ? -value5 : value5) >= 2.0;
            } else {
                flag18 = false;
            }
            this.setHeadFlip(flag18);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GlitchedKnight.__eclids;
    }
}
