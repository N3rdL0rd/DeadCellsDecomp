// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;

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
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("npcKnightIdleTalk", 2, 0.4, () -> this.cd.has("talking"));
        this.spr.get_anim().registerStateAnim("npcKnightFlipIdle", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("npcKnightIdle", 0, 0.2, null);
        super.setGlitch(true);
    }

    public override function init(): Void {
        super.init();
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT.get("Vous ne seriez pas le prisonnier décapité, vous ?",null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2.get("Vous avez perdu votre langue ?",null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3.get("Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.",null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4.get("Cela doit être étrange de revenir d'entre les morts.",null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5.get("Vous avez sûrement remarqué non ?",null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6.get("Vous ne pouvez plus mourir.",null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7.get("J'ignore pourquoi...",null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8.get("Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...",null);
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
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress > 0 || this.cd.has("chatted")) {
            var sentence: String = this.getSentence();
            if (this.life > 0 && !this.destroyed) {
                super.say(sentence, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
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
            gc.cm.create({
                this._level.viewport.track(this, null);
                gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.lookAt(this);
                300;
                this.h.spr.get_anim().play("what", null, null).stopOnLastFrame();
                600;
                this.say(Lang.t.get("Vous ne seriez pas le prisonnier décapité, vous ?",null), null, null, null);
                end;
                this.closeSay();
                this.say("...", null, null, null);
                end;
                this.h.spr.get_anim().play("remain", null, null).loop(null);
                this.say(Lang.t.get("Vous avez perdu votre langue ?",null), null, null, null);
                end;
                this.say(Lang.t.get("Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.",null), 12589080, null, null);
                end;
                this.closeAllSays();
                400;
                this.say(Lang.t.get("Cela doit être étrange de revenir d'entre les morts.",null), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("travolta", null, null).stopOnLastFrame();
                this.say(Lang.t.get("Vous avez sûrement remarqué non ?",null), null, null, null);
                end;
                this.closeAllSays();
                this.say(Lang.t.get("Vous ne pouvez plus mourir.",null), 12589080, null, null);
                end;
                this.h.spr.get_anim().play("remain", null, null).loop(null);
                this.say(Lang.t.get("J'ignore pourquoi...",null), null, null, null);
                end;
                this.say(Lang.t.get("Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...",null), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("what", null, null).onEnd(() -> gc.cm.signal("anim"));
                end("anim");
                onComplete();
                gc.destroyed = true;
            });
            gc.onSkip = onComplete;
        }
        this.cd.setS("chatted", 99999.0, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("shaking")) {
            var spr: HSprite = this.spr;
            var value: Float = spr.x + (1.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd._getRatio(this.cd.key("shaking"));
            spr.x = value;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var inRange: Bool;
        if (this.progress < 1) {
            var dist: Float;
            if (h == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (h == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (h.cx + h.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 6.0;
        } else {
            inRange = false;
        }
        var flag2: Bool;
        if (inRange) {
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
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var hCx: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var hCenterCy: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int = cx;
                    var n7: Int = centerCy;
                    var n8: Int = hCx;
                    var n9: Int = hCenterCy;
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
                        var n10: Int = cast(n, Int);
                        var cellIdx: Int = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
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
                        if (!(hCx >= 0 && hCx < levelMap5.wid && hCenterCy >= 0 && hCenterCy < levelMap5.hei) || levelMap5.hasColl(hCx, hCenterCy) && levelMap5.collisions[hCx + hCenterCy * levelMap5.wid] & 4 == 0) {
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (hCx >= 0 && hCx < levelMap6.wid && hCenterCy >= 0 && hCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[hCx + hCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(hCx, hCenterCy + 1)) {
                                            var roundtripIndex = hCenterCy - 1;
                                            flag7 = hCx >= 0 && hCx < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[hCx + (roundtripIndex) * levelMap6.wid] & 512 != 0;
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
                            var cellIdx: Int = hCx + hCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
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
                        var diff: Int = hCenterCy - centerCy;
                        var diff2: Int = hCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool = absDiff > absDiff2;
                        if (flag9) {
                            n6 = centerCy;
                            n7 = cx;
                            n8 = hCenterCy;
                            n9 = hCx;
                        }
                        if (n8 < n6) {
                            var n18: Int = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var diff3: Int = n8 - n6;
                        var diff4: Int = n9 - n7;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n24: Int = Math.floor(diff3 / 2.0);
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
                                    var cellIdx: Int = n25 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                n24 -= absDiff4;
                                if (n24 < 0) {
                                    n25 += n26;
                                    n24 += diff3;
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
                                    var cellIdx: Int = i2 + n25 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (n29 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n29 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                n24 -= absDiff4;
                                if (n24 < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag2 = flag10;
                    }
                } else {
                    var n31: Int = cx;
                    var n32: Int = centerCy;
                    var n33: Int = hCx;
                    var n34: Int = hCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(hCx, hCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int = hCenterCy - centerCy;
                        var diff2: Int = hCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n31 = centerCy;
                            n32 = cx;
                            n33 = hCenterCy;
                            n34 = hCx;
                        }
                        if (n33 < n31) {
                            var n39: Int = n31;
                            n31 = n33;
                            n33 = n39;
                            var n40: Int = n32;
                            n32 = n34;
                            n34 = n40;
                        }
                        var diff3: Int = n33 - n31;
                        var diff4: Int = n34 - n32;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n45: Int = Math.floor(diff3 / 2.0);
                        var n46: Int = n32;
                        var n47: Int = (n32 < n34 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n31...(n33 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                n45 -= absDiff4;
                                if (n45 < 0) {
                                    n46 += n47;
                                    n45 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n31...(n33 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                    flag16 = false;
                                    break;
                                }
                                n45 -= absDiff4;
                                if (n45 < 0) {
                                    n46 += n47;
                                    n45 += diff3;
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
        if (flag17 && !this._level.game.hasCinematic() && !this.cd.hasSetS("autoChat", 99999.0, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1));
            var tooFar: Bool;
            if (dir != this.dir) {
                var dx: Float = this._level.game.hero.cx - this.cx;
                tooFar = (dx < 0.0 ? -dx : dx) >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GlitchedKnight.__eclids;
    }
}
