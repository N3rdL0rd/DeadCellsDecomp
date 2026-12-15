// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_11276;
class GlitchedKnight extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.GlitchedKnight);
    public static var __eclids: Array<Int> = [39552, 151, 47977, 38538];

    public var headFlip: Bool;
    public var sentences: Array<String>;
    public var sentenceIndex: Int;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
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
        var var3: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        var3[0] = GetText.inlineL113(langT, "Vous ne seriez pas le prisonnier décapité, vous ?", null);
        var langT2: GetText = Lang.t;
        var3[1] = GetText.inlineL113(langT2, "Vous avez perdu votre langue ?", null);
        var langT3: GetText = Lang.t;
        var3[2] = GetText.inlineL113(langT3, "Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.", null);
        var langT4: GetText = Lang.t;
        var3[3] = GetText.inlineL113(langT4, "Cela doit être étrange de revenir d'entre les morts.", null);
        var langT5: GetText = Lang.t;
        var3[4] = GetText.inlineL113(langT5, "Vous avez sûrement remarqué non ?", null);
        var langT6: GetText = Lang.t;
        var3[5] = GetText.inlineL113(langT6, "Vous ne pouvez plus mourir.", null);
        var langT7: GetText = Lang.t;
        var3[6] = GetText.inlineL113(langT7, "J'ignore pourquoi...", null);
        var langT8: GetText = Lang.t;
        var3[7] = GetText.inlineL113(langT8, "Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...", null);
        this.sentences = cast hl.types.ArrayObj.alloc(var3);
        this.sentenceIndex = 0;
    }

    public override function canGreet(h: en.Hero): Bool {
        return this.progress > 0;
    }

    public function getSentence(): String {
        var s: String = this.sentences[this.sentenceIndex++];
        var sentenceIndex2: Int = this.sentenceIndex;
        if (sentenceIndex2 >= this.sentences.length) {
            this.sentenceIndex = 0;
        }
        return s;
    }

    public override function onGreet(h: en.Hero): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var17: Float;
        var var34: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onGreet(h);
        var sentence: String = this.getSentence();
        if (this.life > 0 && !this.destroyed) {
            super.say(sentence, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var17 = 0.0;
                } else {
                    var17 = get2.frames;
                }
                var34 = Math.ffloor(var17 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var34 < get3.frames) || !false) {
                    if (var34 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var34;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var34);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var gc: GameCinematic;
        var cdInst2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var46: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.progress <= 0 && !this.cd.fastCheck.exists(878706688)) {
            var onComplete: (Void -> Void) = function() {
        var var8: User;
        this.h.spr.get_anim().stopWithStateAnims();
        if (this.progress < 1) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.game.user;
            }
            var8.story.incNpcProgress(this.npcId);
        }
        this.closeAllSays();
        this.stopTalking();
        this._level.viewport.track(this.h, null);
    };
            this.setHeadFlip(false);
            if (this.progress == 0) {
                gc = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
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
                gc.cm.__add(() -> __anon_25700(__ClosureCtx_11276.Ctx(this, gc)), 0, null);
                gc.cm.__add(function() {}, 0, "anim");
                gc.cm.__add(() -> onComplete(), 0, null);
                gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
                gc.onSkip = onComplete;
            }
            var cd4: tool.Cooldown = this.cd;
            var var235: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(878706688);
            if (get4 == null || !(var235 < get4.frames) || !false) {
                if (var235 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var235;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(878706688, var235);
                        cd4.fastCheck.set(878706688, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            return;
        }
        var sentence: String = this.getSentence();
        if (this.life > 0 && !this.destroyed) {
            super.say(sentence, null, null, null);
            if (this.lastSay != null) {
                cd3 = this.cd;
                cd2 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var46 = Math.ffloor(var18 / this.cd.baseFps * 0.7 * cd2.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(226492416);
                if (get3 == null || !(var46 < get3.frames) || !false) {
                    if (var46 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var46;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var46);
                            cd3.fastCheck.set(226492416, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr2: HSprite = this.spr;
            var var23: Float = tool.Cooldown.inlineL243(spr2.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr2.posChanged = true;
            spr2.x = var23;
        }
    }

    public override function fixedUpdate(): Void {
        var var8: Float;
        var var9: Float;
        var var79: Float;
        var var92: Float;
        var var16: Bool;
        var var23: Bool;
        var var22: LevelMap;
        var hCx: Int;
        var hCy: Int;
        var var127: Bool;
        var var133: Int;
        var var141: Int;
        var var150: Int;
        var var163: Int;
        var var164: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var166: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var252: LevelMap;
        var var254: Int;
        var var257: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var262: Int;
        var var268: LevelMap;
        var var39: LevelMap;
        var var48: Bool;
        var var359: LevelMap;
        var var361: Int;
        var var364: Int;
        var var49: Bool;
        var var369: SpotFlags;
        var var373: Int;
        var var378: Bool;
        var var381: Int;
        var var382: Int;
        var var384: Int;
        var var386: Int;
        var var387: Bool;
        var var388: Int;
        var var389: Int;
        var var390: Int;
        var var391: Int;
        var var393: Int;
        var var397: Int;
        var var53: Int;
        var var54: Int;
        var var398: Bool;
        var var56: Int;
        var var401: LevelMap;
        var wid2: Int;
        var var420: Bool;
        var wid3: Int;
        var var434: LevelMap;
        var var62: Bool;
        var var488: LevelMap;
        var var490: Int;
        var wid4: Int;
        var var493: Int;
        var var64: Bool;
        var var498: SpotFlags;
        var var502: Int;
        var var508: Int;
        var var514: Int;
        var var517: LevelMap;
        var wid5: Int;
        var var539: Bool;
        var wid6: Int;
        var var553: LevelMap;
        var var608: Bool;
        var var610: LevelMap;
        var var612: Int;
        var wid7: Int;
        var var615: Int;
        var var618: Bool;
        var var621: SpotFlags;
        var var625: Int;
        var var631: Int;
        var var635: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var65: ((Int, Int) -> Bool);
        var var642: Int;
        var var643: Int;
        var var645: Int;
        var var647: Int;
        var var648: Bool;
        var var649: Int;
        var var650: Int;
        var var651: Int;
        var var652: Int;
        var var656: Int;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Bool;
        var var666: Int;
        var var670: Int;
        var var676: Int;
        var var680: Int;
        var var687: LevelMap;
        var var690: LevelMap;
        var hCx2: Int;
        var var695: Int;
        var hYr: Float;
        var var715: LevelMap;
        var var747: Bool;
        var var727: LevelMap;
        var var729: Int;
        var var730: Int;
        var var756: Bool;
        var var761: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var780: Bool;
        var var792: Int;
        var var812: Float;
        var var816: Bool;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (this.progress < 1) {
            if (h == null) {
                var8 = 99999.0;
            } else {
                if (h == null) {
                    var9 = 99999.0;
                } else {
                    var79 = this.cx + this.xr - (h.cx + h.xr);
                    var92 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var9 = var79 * var79 + var92 * var92;
                }
                var8 = Math.sqrt(var9);
            }
            var16 = var8 <= 6.0;
        } else {
            var16 = false;
        }
        if (var16) {
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                hCx = h.cx;
                hCy = h.cy;
                var23 = hCx < 0 || hCx >= var22.wid || hCy < 0 || hCy >= var22.hei || var22.collisions[hCx + hCy * var22.wid] & 1 != 0;
            }
            if (var23) {
                var127 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var133 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var141 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var150 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var163 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var164 = var133;
                    var33 = var141;
                    var34 = var150;
                    var35 = var163;
                    if (this._level == null) {
                        var166 = null;
                    } else {
                        var166 = this._level.map;
                    }
                    if (var133 >= 0 && var133 < var166.wid && var141 >= 0 && var141 < var166.hei) {
                        if (var133 < 0 || var133 >= var166.wid || var141 < 0 || var141 >= var166.hei || var166.collisions[var133 + var141 * var166.wid] & 1 != 0 && var166.collisions[var133 + var141 * var166.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = this._level.map;
                                }
                                if (var133 >= 0 && var133 < var26.wid && var141 >= 0 && var141 < var26.hei) {
                                    if (var26.collisions[var133 + var141 * var26.wid] & 8 != 0) {
                                        if (var133 < 0 || var133 >= var26.wid || var141 + 1 < 0 || var141 + 1 >= var26.hei || var26.collisions[var133 + (var141 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var133 >= 0 && var133 < var26.wid && var141 - 1 >= 0 && var141 - 1 < var26.hei && var26.collisions[var133 + (var141 - 1) * var26.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var133 >= 0 && var133 < var26.wid && var141 >= 0 && var141 < var26.hei) {
                                if (var26.collisions[var133 + var141 * var26.wid] & 8 != 0) {
                                    if (var133 < 0 || var133 >= var26.wid || var141 + 1 < 0 || var141 + 1 >= var26.hei || var26.collisions[var133 + (var141 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var133 >= 0 && var133 < var26.wid && var141 - 1 >= 0 && var141 - 1 < var26.hei && var26.collisions[var133 + (var141 - 1) * var26.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    if (!var41) {
                        if (this._level == null) {
                            var252 = null;
                        } else {
                            var252 = this._level.map;
                        }
                        var254 = cast(null, Int);
                        var257 = var133 + var141 * var252.wid;
                        if (var257 >= var252.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var252.fastSpots[var257];
                            if (var45 != null) {
                                if (var254 > 31) {
                                    var262 = var45.high;
                                } else {
                                    var262 = var45.low;
                                }
                                var44 = var262 & 1 << var254 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (this._level == null) {
                            var268 = null;
                        } else {
                            var268 = this._level.map;
                        }
                        if (var150 >= 0 && var150 < var268.wid && var163 >= 0 && var163 < var268.hei) {
                            if (var150 < 0 || var150 >= var268.wid || var163 < 0 || var163 >= var268.hei || var268.collisions[var150 + var163 * var268.wid] & 1 != 0 && var268.collisions[var150 + var163 * var268.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var150 >= 0 && var150 < var39.wid && var163 >= 0 && var163 < var39.hei) {
                                        if (var39.collisions[var150 + var163 * var39.wid] & 8 != 0) {
                                            if (var150 < 0 || var150 >= var39.wid || var163 + 1 < 0 || var163 + 1 >= var39.hei || var39.collisions[var150 + (var163 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var150 >= 0 && var150 < var39.wid && var163 - 1 >= 0 && var163 - 1 < var39.hei && var39.collisions[var150 + (var163 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var150 >= 0 && var150 < var39.wid && var163 >= 0 && var163 < var39.hei) {
                                    if (var39.collisions[var150 + var163 * var39.wid] & 8 != 0) {
                                        if (var150 < 0 || var150 >= var39.wid || var163 + 1 < 0 || var163 + 1 >= var39.hei || var39.collisions[var150 + (var163 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var150 >= 0 && var150 < var39.wid && var163 - 1 >= 0 && var163 - 1 < var39.hei && var39.collisions[var150 + (var163 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (this._level == null) {
                                var359 = null;
                            } else {
                                var359 = this._level.map;
                            }
                            var361 = cast(null, Int);
                            var364 = var150 + var163 * var359.wid;
                            if (var364 >= var359.fastSpots.length) {
                                var49 = false;
                            } else {
                                var369 = var359.fastSpots[var364];
                                if (var369 != null) {
                                    if (var361 > 31) {
                                        var373 = var369.high;
                                    } else {
                                        var373 = var369.low;
                                    }
                                    var49 = var373 & 1 << var361 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var378 = !var49;
                    } else {
                        var378 = true;
                    }
                    if (var378) {
                        var127 = false;
                    } else {
                        var381 = var163 - var141;
                        var382 = var150 - var133;
                        var384 = (var381 < 0 ? -var381 : var381);
                        var386 = (var382 < 0 ? -var382 : var382);
                        var387 = var384 > var386;
                        if (var384 > var386) {
                            var164 = var141;
                            var33 = var133;
                            var34 = var163;
                            var35 = var150;
                        }
                        if (var34 < var164) {
                            var388 = var164;
                            var164 = var34;
                            var34 = var388;
                            var389 = var33;
                            var33 = var35;
                            var35 = var389;
                        }
                        var390 = var34 - var164;
                        var391 = var35 - var33;
                        var393 = Math.floor((var35 - var33 < 0 ? -var391 : var391));
                        var397 = Math.floor(var390 / 2.0);
                        var53 = var33;
                        var54 = (var33 < var35 ? 1 : -1);
                        var398 = true;
                        if (var387) {
                            var56 = var34 + 1;
                            for (var399 in var164...var56) {
                                if (this._level == null) {
                                    var401 = null;
                                } else {
                                    var401 = this._level.map;
                                }
                                if (var53 >= 0 && var53 < var401.wid && var399 >= 0 && var399 < var401.hei) {
                                    if (var53 >= 0 && var53 < var401.wid && var399 >= 0 && var399 < var401.hei) {
                                        wid2 = var401.wid;
                                        var420 = var401.collisions[var53 + var399 * var401.wid] & 1 != 0;
                                    } else {
                                        var420 = true;
                                    }
                                    if (var420) {
                                        wid3 = var401.wid;
                                        if (var401.collisions[var53 + var399 * var401.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var434 = null;
                                                } else {
                                                    var434 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var434.wid && var399 >= 0 && var399 < var434.hei) {
                                                    if (var434.collisions[var53 + var399 * var434.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var434.wid || var399 + 1 < 0 || var399 + 1 >= var434.hei || var434.collisions[var53 + (var399 + 1) * var434.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var434.wid && var399 - 1 >= 0 && var399 - 1 < var434.hei && var434.collisions[var53 + (var399 - 1) * var434.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var434 = null;
                                        } else {
                                            var434 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var434.wid && var399 >= 0 && var399 < var434.hei) {
                                            if (var434.collisions[var53 + var399 * var434.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var434.wid || var399 + 1 < 0 || var399 + 1 >= var434.hei || var434.collisions[var53 + (var399 + 1) * var434.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var434.wid && var399 - 1 >= 0 && var399 - 1 < var434.hei && var434.collisions[var53 + (var399 - 1) * var434.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (this._level == null) {
                                        var488 = null;
                                    } else {
                                        var488 = this._level.map;
                                    }
                                    var490 = cast(null, Int);
                                    wid4 = var488.wid;
                                    var493 = var53 + var399 * var488.wid;
                                    if (var493 >= var488.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var498 = var488.fastSpots[var493];
                                        if (var498 != null) {
                                            if (var490 > 31) {
                                                var502 = var498.high;
                                            } else {
                                                var502 = var498.low;
                                            }
                                            var64 = var502 & 1 << var490 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var398 = false;
                                    break;
                                }
                                var508 = var397 - var393;
                                var397 = var508;
                                if (var508 < 0) {
                                    var53 += var54;
                                    var397 += var390;
                                }
                            }
                        } else {
                            var514 = var34 + 1;
                            for (var515 in var164...var514) {
                                if (this._level == null) {
                                    var517 = null;
                                } else {
                                    var517 = this._level.map;
                                }
                                if (var515 >= 0 && var515 < var517.wid && var53 >= 0 && var53 < var517.hei) {
                                    if (var515 >= 0 && var515 < var517.wid && var53 >= 0 && var53 < var517.hei) {
                                        wid5 = var517.wid;
                                        var539 = var517.collisions[var515 + var53 * var517.wid] & 1 != 0;
                                    } else {
                                        var539 = true;
                                    }
                                    if (var539) {
                                        wid6 = var517.wid;
                                        if (var517.collisions[var515 + var53 * var517.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var553 = null;
                                                } else {
                                                    var553 = this._level.map;
                                                }
                                                if (var515 >= 0 && var515 < var553.wid && var53 >= 0 && var53 < var553.hei) {
                                                    if (var553.collisions[var515 + var53 * var553.wid] & 8 != 0) {
                                                        if (var515 < 0 || var515 >= var553.wid || var53 + 1 < 0 || var53 + 1 >= var553.hei || var553.collisions[var515 + (var53 + 1) * var553.wid] & 1 != 0) {
                                                            var608 = var515 >= 0 && var515 < var553.wid && var53 - 1 >= 0 && var53 - 1 < var553.hei && var553.collisions[var515 + (var53 - 1) * var553.wid] & 512 != 0;
                                                        } else {
                                                            var608 = true;
                                                        }
                                                    } else {
                                                        var608 = false;
                                                    }
                                                } else {
                                                    var608 = false;
                                                }
                                            } else {
                                                var608 = false;
                                            }
                                        } else {
                                            var608 = true;
                                        }
                                    } else {
                                        var608 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var553 = null;
                                        } else {
                                            var553 = this._level.map;
                                        }
                                        if (var515 >= 0 && var515 < var553.wid && var53 >= 0 && var53 < var553.hei) {
                                            if (var553.collisions[var515 + var53 * var553.wid] & 8 != 0) {
                                                if (var515 < 0 || var515 >= var553.wid || var53 + 1 < 0 || var53 + 1 >= var553.hei || var553.collisions[var515 + (var53 + 1) * var553.wid] & 1 != 0) {
                                                    var608 = var515 >= 0 && var515 < var553.wid && var53 - 1 >= 0 && var53 - 1 < var553.hei && var553.collisions[var515 + (var53 - 1) * var553.wid] & 512 != 0;
                                                } else {
                                                    var608 = true;
                                                }
                                            } else {
                                                var608 = false;
                                            }
                                        } else {
                                            var608 = false;
                                        }
                                    } else {
                                        var608 = false;
                                    }
                                }
                                if (!var608) {
                                    if (this._level == null) {
                                        var610 = null;
                                    } else {
                                        var610 = this._level.map;
                                    }
                                    var612 = cast(null, Int);
                                    wid7 = var610.wid;
                                    var615 = var515 + var53 * var610.wid;
                                    if (var615 >= var610.fastSpots.length) {
                                        var618 = false;
                                    } else {
                                        var621 = var610.fastSpots[var615];
                                        if (var621 != null) {
                                            if (var612 > 31) {
                                                var625 = var621.high;
                                            } else {
                                                var625 = var621.low;
                                            }
                                            var618 = var625 & 1 << var612 != 0;
                                        } else {
                                            var618 = false;
                                        }
                                    }
                                } else {
                                    var618 = true;
                                }
                                if (!var618) {
                                    var398 = false;
                                    break;
                                }
                                var631 = var397 - var393;
                                var397 = var631;
                                if (var631 < 0) {
                                    var53 += var54;
                                    var397 += var390;
                                }
                            }
                        }
                        var127 = var398;
                    }
                } else {
                    var635 = var133;
                    var636 = var141;
                    var637 = var150;
                    var638 = var163;
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var133, var141) && var65(var150, var163)) {
                        var642 = var163 - var141;
                        var643 = var150 - var133;
                        var645 = (var642 < 0 ? -var642 : var642);
                        var647 = (var643 < 0 ? -var643 : var643);
                        var648 = var645 > var647;
                        if (var645 > var647) {
                            var635 = var141;
                            var636 = var133;
                            var637 = var163;
                            var638 = var150;
                        }
                        if (var637 < var635) {
                            var649 = var635;
                            var635 = var637;
                            var637 = var649;
                            var650 = var636;
                            var636 = var638;
                            var638 = var650;
                        }
                        var651 = var637 - var635;
                        var652 = var638 - var636;
                        var656 = Math.floor((var638 - var636 < 0 ? -var652 : var652));
                        var660 = Math.floor(var651 / 2.0);
                        var661 = var636;
                        var662 = (var636 < var638 ? 1 : -1);
                        var663 = true;
                        if (var648) {
                            var666 = var637 + 1;
                            for (var667 in var635...var666) {
                                if (!var65(var661, var667)) {
                                    var663 = false;
                                    break;
                                }
                                var670 = var660 - var656;
                                var660 = var670;
                                if (var670 < 0) {
                                    var661 += var662;
                                    var660 += var651;
                                }
                            }
                        } else {
                            var676 = var637 + 1;
                            for (var677 in var635...var676) {
                                if (!var65(var677, var661)) {
                                    var663 = false;
                                    break;
                                }
                                var680 = var660 - var656;
                                var660 = var680;
                                if (var680 < 0) {
                                    var661 += var662;
                                    var660 += var651;
                                }
                            }
                        }
                        var127 = var663;
                    } else {
                        var127 = false;
                    }
                }
            }
        } else {
            var127 = false;
        }
        if (var127) {
            if (h._level != null) {
                if (h._level == null) {
                    var687 = null;
                } else {
                    var687 = h._level.map;
                }
                if (var687 != null) {
                    if (h._level == null) {
                        var690 = null;
                    } else {
                        var690 = h._level.map;
                    }
                    hCx2 = h.cx;
                    var695 = h.cy + 1;
                    if (hCx2 < 0 || hCx2 >= var690.wid || var695 < 0 || var695 >= var690.hei || var690.collisions[hCx2 + var695 * var690.wid] & 1 != 0) {
                        hYr = h.yr;
                        if (h._level == null) {
                            var715 = null;
                        } else {
                            var715 = h._level.map;
                        }
                        var9 = var715.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= var9 && h.dy == 0.0) {
                            var747 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var727 = null;
                                } else {
                                    var727 = h._level.map;
                                }
                                var729 = h.cx;
                                var730 = h.cy;
                                var747 = var729 >= 0 && var729 < var727.wid && var730 >= 0 && var730 < var727.hei && var727.collisions[var729 + var730 * var727.wid] & 512 != 0;
                            } else {
                                var747 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var727 = null;
                            } else {
                                var727 = h._level.map;
                            }
                            var729 = h.cx;
                            var730 = h.cy;
                            var747 = var729 >= 0 && var729 < var727.wid && var730 >= 0 && var730 < var727.hei && var727.collisions[var729 + var730 * var727.wid] & 512 != 0;
                        } else {
                            var747 = false;
                        }
                    }
                } else {
                    var747 = false;
                }
            } else {
                var747 = false;
            }
        } else {
            var747 = false;
        }
        if (var747 && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var753: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(880803840)) {
                var756 = true;
            } else {
                var761 = Math.ffloor(var753 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(880803840);
                if (get2 == null || !(var761 < get2.frames) || !false) {
                    if (var761 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var761;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(880803840, var761);
                            cd2.fastCheck.set(880803840, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var756 = false;
            }
            var780 = !var756;
        } else {
            var780 = false;
        }
        if (var780) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var792 = this.dir;
            } else {
                var792 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var792 != this.dir) {
                var812 = this._level.game.hero.cx - this.cx;
                var816 = (var812 < 0.0 ? -var812 : var812) >= 2.0;
            } else {
                var816 = false;
            }
            this.setHeadFlip(var816);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.GlitchedKnight.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GlitchedKnight.__eclids;
    }

    public static function __anon_25667(): Void {
    }

    public static function __anon_25668(): Void {
    }

    public static function __anon_25670(): Void {
    }

    public static function __anon_25672(): Void {
    }

    public static function __anon_25674(): Void {
    }

    public static function __anon_25677(): Void {
    }

    public static function __anon_25680(): Void {
    }

    public static function __anon_25682(): Void {
    }

    public static function __anon_25684(): Void {
    }

    public static function __anon_25686(): Void {
    }

    public static function __anon_25690(): Void {
    }

    public static function __anon_25693(): Void {
    }

    public static function __anon_25696(): Void {
    }

    public static function __anon_25698(): Void {
    }

    public static function __anon_25700(arg0: __ClosureCtx_11276): Void {
        (switch (arg0) { case __ClosureCtx_11276.Ctx(__param, _): __param; }).h.spr.get_anim().play("what", null, null).onEnd(() -> (switch (arg0) { case __ClosureCtx_11276.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_25702(): Void {
    }
}
