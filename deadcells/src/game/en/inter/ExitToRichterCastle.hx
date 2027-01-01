// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.HUD;
import ui.LightTip;

class ExitToRichterCastle extends en.Interactive {
    public static var __eclids: Array<Int> = [39083, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.activationPriority = 1.0;
    }

    public function get_active(): Bool {
        var flag: Bool;
        if (this.richterProgressCheck()) {
            var userStory: tool.StoryManager = this._level.game.user.story;
            var counter: Null<Int> = (userStory.counters.exists("richterDeath") ? userStory.counters.get("richterDeath") : 0);
            flag = counter != 1;
        } else {
            flag = false;
        }
        var counter2: Null<Int>;
        if (flag) {
            var userStory2: tool.StoryManager = this._level.game.user.story;
            if (userStory2.counters.exists("richterCastleComplete")) {
                counter2 = userStory2.counters.get("richterCastleComplete");
            } else {
                counter2 = 0;
            }
        } else {
            return false;
        }
        return counter2 != 1;
    }

    public override function init(): Void {
        super.init();
        if (this._level.game.user.deathCells > 0) {
            (new en.inter.ItemDrop(this._level, this.cx - 4, this.cy, tool.InventItem.fromItem("DeathCells", null), true, false)).init();
        }
        var userStory: tool.StoryManager = this._level.game.user.story;
        var counter: Null<Int> = (userStory.counters.exists("richterCastleComplete") ? userStory.counters.get("richterCastleComplete") : 0);
        if (counter == 1 && !this._level.game.user.itemMeta.hasRevealedItem("RichterROB") && !this._level.game.hero.hasBlueprint("RichterROB")) {
            this._level.game.user.itemMeta.unlockItem("RichterROB");
            this._level.game.log.blueprint("RichterROB", "Enigma", true, false);
        }
        var userStory2: tool.StoryManager = this._level.game.user.story;
        var counter2: Null<Int> = (userStory2.counters.exists("richterCastleTpSword") ? userStory2.counters.get("richterCastleTpSword") : 0);
        if (counter2 == 1 && !this._level.game.user.itemMeta.hasRevealedItem("TPSword") && !this._level.game.hero.hasBlueprint("TPSword")) {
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
        var counter: Null<Int> = (userStory2.counters.exists("richterDeath") ? userStory2.counters.get("richterDeath") : 0);
        var hasRichterDeath: Bool = counter == 1;
        var userStory: tool.StoryManager = this._level.game.user.story;
        var counter2: Null<Int> = (userStory.counters.exists("richterCastleComplete") ? userStory.counters.get("richterCastleComplete") : 0);
        var hasRichterComplete: Bool = counter2 == 1;
        var isActive: Bool = this.get_active();
        if (super.canBeActivated(by) && this.get_active()) {
            if (by._level != null) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var belowByCy: Int;
                    belowByCy = by.cy + 1;
                    if (levelMap2.hasColl(byCx, belowByCy)) {
                        var byYr: Float;
                        byYr = by.yr;
                        var levelMap3: LevelMap = (by._level == null ? null : by._level.map);
                        if (byYr >= levelMap3.getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                            return true;
                        }
                    }
                    var levelMap4: LevelMap;
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        if (by._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = by._level.map;
                        }
                    } else {
                        return false;
                    }
                    var byCx2: Int;
                    byCx2 = by.cx;
                    var byCy: Int;
                    byCy = by.cy;
                    var collision: Int;
                    if (byCx2 >= 0 && byCx2 < levelMap4.wid && byCy >= 0 && byCy < levelMap4.hei) {
                        collision = levelMap4.collisions[byCx2 + byCy * levelMap4.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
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
        return cast(this._level.game.user.story.getNpcProgress(NpcId.RichterNpc), Int) >= 2 && (cast this._level.getEntities(en.inter.npc.RichterNpc) : Array<Entity>).length == 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExitToRichterCastle.__eclids;
    }
}
