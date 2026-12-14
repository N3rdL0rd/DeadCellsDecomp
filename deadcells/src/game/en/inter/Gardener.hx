// This file has been completely decompiled.
package en.inter;

import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
class Gardener extends en.Interactive {
    public static var __eclids: Array<Int> = [47793, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Gardener);

    public var hasBeenActivated: Bool;
    public var isGone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        var var9: User;
        var var11: Null<Int>;
        var var23: User;
        var var28: Bool;
        this.hasBeenActivated = false;
        super(lvl, x, y);
        if (this._level == null) {
            var9 = null;
        } else {
            var9 = this._level.game.user;
        }
        var story2: tool.StoryManager = var9.story;
        if (story2.counters.exists("greenhouseReached")) {
            var11 = story2.counters.get("greenhouseReached");
        } else {
            var11 = 0;
        }
        if (var11 == 1) {
            if (this._level == null) {
                var23 = null;
            } else {
                var23 = this._level.game.user;
            }
            var28 = var23.itemMeta.hasRevealedItem("RoyalGardener");
        } else {
            var28 = false;
        }
        this.isGone = var28;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, (this.isGone ? "gardenerGoneSprite" : "gardenerSprite"), 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.isGone) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Inspecter", null), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && !this.hasBeenActivated) {
            return !this.isGone;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var28: User;
        var var16: Null<Int>;
        super.onActivate(by, lp);
        this.hasBeenActivated = true;
        HUD.ME.minimap.stopTracking(this);
        var itemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
        var hasBP: Bool = itemMeta.hasUnlockedItem("RoyalGardener") || itemMeta.hasRevealedItem("RoyalGardener");
        if (this._level == null) {
            var28 = null;
        } else {
            var28 = this._level.game.user;
        }
        var story2: tool.StoryManager = var28.story;
        if (story2.counters.exists("greenhouseReached")) {
            var16 = story2.counters.get("greenhouseReached");
        } else {
            var16 = 0;
        }
        var reachedGH: Bool = var16 == 1;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        if (!reachedGH) {
            gc.cm.__add(() -> by.spr.get_anim().play("remain", null, null).stopOnLastFrame(), 0, null);
            gc.cm.__add(__anon_23911, 500, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "Tiens, un nouveau venu.", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23913, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23915, 500, null);
            gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(__anon_23917, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "Les rats n'y ont pas encore touché...", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23919, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "...Peut-être reste-t-il quelque chose à récupérer!", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23922, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23924, 200, null);
            gc.cm.__add(() -> by.spr.get_anim().play("crouchInteract", null, null).loop(null), 0, null);
            gc.cm.__add(__anon_23926, 400, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "Juste une vieille clef...", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(() -> this.dropKey(), 0, null);
            gc.cm.__add(__anon_23929, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23931, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "...et une lettre déchirée.", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23933, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23935, 200, null);
            gc.cm.__add(__anon_23936, 400, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var41: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var26: String = GetText.inlineL113(Lang.t, "\"Monsieur le Jardinier Royal, avec tout le respect que je vous dois... OBÉISSEZ AUX ORDRES ou vous finirez dans le ventre des tiques.\"", null);
        var var7: Null<Int> = 16773299;
        if (var7 == null) {
            var7 = 16777215;
        }
        if (by.life > 0 && !by.destroyed) {
            by.say(var26, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var41 = Math.ffloor(var19 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var41 >= get3.frames || !false) {
                    if (var41 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var41;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var41);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(cast(var7, Int));
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23938, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23940, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var41: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var26: String = GetText.inlineL113(Lang.t, "\"Pour notre salut à tous, ceci est votre dernier avertissement.\"", null);
        var var7: Null<Int> = 16773299;
        if (var7 == null) {
            var7 = 16777215;
        }
        if (by.life > 0 && !by.destroyed) {
            by.say(var26, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var41 = Math.ffloor(var19 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var41 >= get3.frames || !false) {
                    if (var41 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var41;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var41);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(cast(var7, Int));
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23942, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23944, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var41: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var26: String = GetText.inlineL113(Lang.t, "\"Signé: Commandant Castaing.\"", null);
        var var7: Null<Int> = 16773299;
        if (var7 == null) {
            var7 = 16777215;
        }
        if (by.life > 0 && !by.destroyed) {
            by.say(var26, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var41 = Math.ffloor(var19 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var41 >= get3.frames || !false) {
                    if (var41 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var41;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var41);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(cast(var7, Int));
            }
        }
    }, 0, null);
            gc.cm.__add(__anon_23946, 0, "");
        }
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(__anon_23948, 500, null);
        gc.cm.__add(() -> by.spr.get_anim().play("idle", null, null).stopOnLastFrame(), 0, null);
        gc.cm.__add(__anon_23950, 200, null);
        gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "Non rien, définitivement rien d'intéressant...", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
        gc.cm.__add(__anon_23952, 0, "");
        if (!hasBP) {
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(__anon_23954, 200, null);
            gc.cm.__add(() -> by.spr.get_anim().play("idle", null, null).stopOnLastFrame(), 0, null);
            gc.cm.__add(__anon_23956, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "A part le manteau.", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var25, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(() -> this.dropSkin(), 0, null);
            gc.cm.__add(__anon_23959, 0, "");
        }
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (!this.hasBeenActivated && !this.isGone) {
            HUD.ME.minimap.track(this, 11158783, "minimapKey", null, null, null, null, null);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public function dropKey(): Void {
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("GreenhouseKey", null), true, false);
        e.init();
        e.dx = -this.dir * 0.2;
        e.dy = -0.2;
    }

    public function dropSkin(): Void {
        var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, "RoyalGardener");
        e.init();
        e.dx = this.dir * 0.2;
        e.dy = -0.2;
    }

    public function closeAllSays(): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            e.closeSay();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Gardener.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Gardener.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasBeenActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.isGone ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hasBeenActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isGone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Gardener.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasBeenActivated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasBeenActivated = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isGone = input3.get(inPos3) != 0;
    }

    public static function __anon_23911(): Void {
    }

    public static function __anon_23913(): Void {
    }

    public static function __anon_23915(): Void {
    }

    public static function __anon_23917(): Void {
    }

    public static function __anon_23919(): Void {
    }

    public static function __anon_23922(): Void {
    }

    public static function __anon_23924(): Void {
    }

    public static function __anon_23926(): Void {
    }

    public static function __anon_23929(): Void {
    }

    public static function __anon_23931(): Void {
    }

    public static function __anon_23933(): Void {
    }

    public static function __anon_23935(): Void {
    }

    public static function __anon_23936(): Void {
    }

    public static function __anon_23938(): Void {
    }

    public static function __anon_23940(): Void {
    }

    public static function __anon_23942(): Void {
    }

    public static function __anon_23944(): Void {
    }

    public static function __anon_23946(): Void {
    }

    public static function __anon_23948(): Void {
    }

    public static function __anon_23950(): Void {
    }

    public static function __anon_23952(): Void {
    }

    public static function __anon_23954(): Void {
    }

    public static function __anon_23956(): Void {
    }

    public static function __anon_23959(): Void {
    }
}
