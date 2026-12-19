// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.HUD;
import ui.LightTip;

class ExitToRichterCastle extends en.Interactive {
    public static var __eclids: Array<Int> = [39083, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ExitToRichterCastle);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.activationPriority = 1.0;
    }

    public function get_active(): Bool {
        var var16: Bool;
        if (this.richterProgressCheck()) {
            var userStory: tool.StoryManager = this._level.game.user.story;
            var var7: Null<Int>;
            if (userStory.counters.exists("richterDeath")) {
                var7 = userStory.counters.get("richterDeath");
            } else {
                var7 = 0;
            }
            var16 = var7 != 1;
        } else {
            var16 = false;
        }
        var var27: Null<Int>;
        if (var16) {
            var userStory2: tool.StoryManager = this._level.game.user.story;
            if (userStory2.counters.exists("richterCastleComplete")) {
                var27 = userStory2.counters.get("richterCastleComplete");
            } else {
                var27 = 0;
            }
        } else {
            return false;
        }
        return var27 != 1;
    }

    public override function init(): Void {
        super.init();
        if (this._level.game.user.deathCells > 0) {
            (new en.inter.ItemDrop(this._level, this.cx - 4, this.cy, tool.InventItem.fromItem("DeathCells", null), true, false)).init();
        }
        var userStory: tool.StoryManager = this._level.game.user.story;
        var var37: Null<Int>;
        if (userStory.counters.exists("richterCastleComplete")) {
            var37 = userStory.counters.get("richterCastleComplete");
        } else {
            var37 = 0;
        }
        if (var37 == 1 && !this._level.game.user.itemMeta.hasRevealedItem("RichterROB") && !this._level.game.hero.hasBlueprint("RichterROB")) {
            this._level.game.user.itemMeta.unlockItem("RichterROB");
            this._level.game.log.blueprint("RichterROB", "Enigma", true, false);
        }
        var userStory2: tool.StoryManager = this._level.game.user.story;
        var var68: Null<Int>;
        if (userStory2.counters.exists("richterCastleTpSword")) {
            var68 = userStory2.counters.get("richterCastleTpSword");
        } else {
            var68 = 0;
        }
        if (var68 == 1 && !this._level.game.user.itemMeta.hasRevealedItem("TPSword") && !this._level.game.hero.hasBlueprint("TPSword")) {
            this._level.game.user.itemMeta.revealItem("TPSword", true);
            this._level.game.log.blueprint("TPSword", "Enigma", true, false);
            this._level.game.user.story.counters.set("richterCastleTpSword", 0);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.richterProgressCheck()) {
            super.initSprite(this._level.lDisp.level.slib, "upsideDownCage", 0.5, 1.0, Const.DP_ROOM_MAIN_BACK, null, null, null);
            this.spr.setFrame(1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.get_active()) {
            HUD.ME.minimap.track(this, 16744448, "minimapExit2", null, null, null, Lang.t.untranslated("???"), null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var richterProgress: Null<Int> = this._level.game.user.story.getNpcProgress(NpcId.RichterNpc);
        var userStory2: tool.StoryManager = this._level.game.user.story;
        var var9: Null<Int>;
        if (userStory2.counters.exists("richterDeath")) {
            var9 = userStory2.counters.get("richterDeath");
        } else {
            var9 = 0;
        }
        var hasRichterDeath: Bool = var9 == 1;
        var userStory: tool.StoryManager = this._level.game.user.story;
        var var50: Null<Int>;
        if (userStory.counters.exists("richterCastleComplete")) {
            var50 = userStory.counters.get("richterCastleComplete");
        } else {
            var50 = 0;
        }
        var hasRichterComplete: Bool = var50 == 1;
        var isActive: Bool = this.get_active();
        if (super.canBeActivated(by) && this.get_active()) {
            if (by._level != null) {
                var var19: LevelMap;
                if (by._level == null) {
                    var19 = null;
                } else {
                    var19 = by._level.map;
                }
                if (var19 != null) {
                    var var59: LevelMap;
                    if (by._level == null) {
                        var59 = null;
                    } else {
                        var59 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var var62: Int;
                    var62 = by.cy + 1;
                    if (byCx < 0 || byCx >= var59.wid || var62 < 0 || var62 >= var59.hei || var59.collisions[byCx + var62 * var59.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var23: LevelMap;
                        if (by._level == null) {
                            var23 = null;
                        } else {
                            var23 = by._level.map;
                        }
                        if (byYr >= var23.getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                            return true;
                        }
                    }
                    var var86: LevelMap;
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        if (by._level == null) {
                            var86 = null;
                        } else {
                            var86 = by._level.map;
                        }
                    } else {
                        return false;
                    }
                    var byCx2: Int;
                    byCx2 = by.cx;
                    var byCy: Int;
                    byCy = by.cy;
                    var var97: Int;
                    if (byCx2 >= 0 && byCx2 < var86.wid && byCy >= 0 && byCy < var86.hei) {
                        var97 = var86.collisions[byCx2 + byCy * var86.wid];
                    } else {
                        return false;
                    }
                    return var97 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.untranslated("???"), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        by.cancelMainSkills(null);
        by.cancelVelocities();
        Main.ME.writeSave();
        this.startExitCinematic(by);
    }

    public function startExitCinematic(hero: en.Hero): Void {
        cine.LevelTransition.goto("RichterCastle");
    }

    public function richterProgressCheck(): Bool {
        return cast(this._level.game.user.story.getNpcProgress(NpcId.RichterNpc), Int) >= 2 && (pr.Level.inlineL41(this._level.entitiesByClass, 40569) : Array<Entity>).length == 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExitToRichterCastle.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ExitToRichterCastle.__clid;
    }
}
