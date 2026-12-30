// This file has been completely decompiled.
package en.inter;

import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
class Gardener extends en.Interactive {
    public static var __eclids: Array<Int> = [47793, 47977, 38538];
    @:s public var hasBeenActivated: Bool = false;
    @:s public var isGone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        var var9: User = (this._level == null ? null : this._level.game.user);
        var story2: tool.StoryManager = var9.story;
        var var11: Null<Int> = (story2.counters.exists("greenhouseReached") ? story2.counters.get("greenhouseReached") : 0);
        this.isGone = var11 == 1 && (this._level == null ? null : this._level.game.user).itemMeta.hasRevealedItem("RoyalGardener");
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
        super.onActivate(by, lp);
        this.hasBeenActivated = true;
        HUD.ME.minimap.stopTracking(this);
        var itemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
        var hasBP: Bool = itemMeta.hasUnlockedItem("RoyalGardener") || itemMeta.hasRevealedItem("RoyalGardener");
        var var28: User = (this._level == null ? null : this._level.game.user);
        var story2: tool.StoryManager = var28.story;
        var var16: Null<Int> = (story2.counters.exists("greenhouseReached") ? story2.counters.get("greenhouseReached") : 0);
        var reachedGH: Bool = var16 == 1;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        if (!reachedGH) {
            gc.cm.__add(function() { by.spr.get_anim().play("remain", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() { by.spr.get_anim().play("crouchInteract", null, null).loop(null); }, 0, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(() -> this.dropKey(), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var19: Float;
        var var41: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var19 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(cast(var7, Int));
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var19: Float;
        var var41: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var19 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(cast(var7, Int));
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var19: Float;
        var var41: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var19 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(cast(var7, Int));
            }
        }
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(function() {}, 500, null);
        gc.cm.__add(function() { by.spr.get_anim().play("idle", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function() {}, 200, null);
        gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
        gc.cm.__add(function() {}, 0, "");
        if (!hasBP) {
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() { by.spr.get_anim().play("idle", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                byCd._setF(226492416, var18 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
            gc.cm.__add(() -> this.dropSkin(), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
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

    @:generated public static function __anon_23911(): Void {
    }

    @:generated public static function __anon_23913(): Void {
    }

    @:generated public static function __anon_23915(): Void {
    }

    @:generated public static function __anon_23917(): Void {
    }

    @:generated public static function __anon_23919(): Void {
    }

    @:generated public static function __anon_23922(): Void {
    }

    @:generated public static function __anon_23924(): Void {
    }

    @:generated public static function __anon_23926(): Void {
    }

    @:generated public static function __anon_23929(): Void {
    }

    @:generated public static function __anon_23931(): Void {
    }

    @:generated public static function __anon_23933(): Void {
    }

    @:generated public static function __anon_23935(): Void {
    }

    @:generated public static function __anon_23936(): Void {
    }

    @:generated public static function __anon_23938(): Void {
    }

    @:generated public static function __anon_23940(): Void {
    }

    @:generated public static function __anon_23942(): Void {
    }

    @:generated public static function __anon_23944(): Void {
    }

    @:generated public static function __anon_23946(): Void {
    }

    @:generated public static function __anon_23948(): Void {
    }

    @:generated public static function __anon_23950(): Void {
    }

    @:generated public static function __anon_23952(): Void {
    }

    @:generated public static function __anon_23954(): Void {
    }

    @:generated public static function __anon_23956(): Void {
    }

    @:generated public static function __anon_23959(): Void {
    }
}
