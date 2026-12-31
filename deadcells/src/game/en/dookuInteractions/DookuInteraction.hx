// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.Bresenham;
import libs.misc.Lib;

class DookuInteraction {
    public var type: String;
    public var ID: Int;
    public var parent: en.dookuInteractions.DookuInteractionsManager;
    public var phase: Int;
    public var startupTimer: Float;
    public var executeTimer: Float;
    public var recoveryTimer: Float;
    public var uses: Int;
    public var textsToSay: Array<String>;

    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        this.uses = 0;
        this.phase = 0;
        this.ID = 0;
        this.parent = parent;
        this.initTexts();
    }

    public function initTexts(): Void {
        this.textsToSay = ([] : Array<String>);
    }

    public function update(tmod: Float): Void {
        if (this.phase == 0) {
            return;
        }
        if (this.phase == 1) {
            this.startupTimer -= tmod;
            if (this.startupTimer <= 0.0) {
                this.triggerExecute();
            }
            return;
        }
        if (this.phase == 2) {
            this.executeTimer -= tmod;
            if (this.executeTimer <= 0.0) {
                this.triggerRecovery();
            }
            return;
        }
        if (this.phase == 3) {
            this.recoveryTimer -= tmod;
            if (this.recoveryTimer <= 0.0) {
                this.disable();
            }
        } else {
            return;
        }
    }

    public function canTrigger(): Bool {
        var isDisabled: Bool = this.phase == 0;
        var active: Bool = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).active;
        var hasUses: Bool = this.uses < (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).maxUses;
        var isInCd: Bool = this.parent.cd.has("interactionRetryCd" + this.ID);
        var isInCinematic: Bool = this.parent._level.game.hasCinematic();
        var flag: Bool;
        if (this.parent._level.game.hero != null) {
            var gameHero: en.Hero = this.parent._level.game.hero;
            var roomAt: Room;
            if (gameHero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                roomAt = levelMap.getRoomAt(gameHero.cx, gameHero.cy);
            }
            flag = roomAt != null;
        } else {
            flag = false;
        }
        var isInSpecialRoom: Bool;
        if (flag) {
            var gameHero2: en.Hero = this.parent._level.game.hero;
            var roomAt2: Room;
            if (gameHero2._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (gameHero2._level == null ? null : gameHero2._level.map);
                roomAt2 = levelMap2.getRoomAt(gameHero2.cx, gameHero2.cy);
            }
            isInSpecialRoom = roomAt2.rType == "Special";
        } else {
            isInSpecialRoom = false;
        }
        return (isDisabled && active && hasUses && !isInCd && !isInCinematic ? !isInSpecialRoom : false);
    }

    public function onTriggerFail(): Void {
        if (!this.parent.cd.has("interactionRetryCd" + this.ID)) {
            var parentCd2: tool.Cooldown = this.parent.cd;
            var n: Int = 1130364928 | (this.ID & 2097151);
            var parentCd: tool.Cooldown = this.parent.cd;
            parentCd2._setF(n, (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).retryCd * parentCd.baseFps, false);
        }
    }

    public function triggerStartup(): Void {
        this.phase = 1;
        this.startupTimer = ((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time + ((cast Data.dookuInteraction.byId.get(this.parent.type) : Rows.DookuInteractionRow).startup.time + (cast Data.dookuInteraction.byId.get(this.parent.type) : Rows.DookuInteractionRow).execute.time)) * 60.0;
        if ((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.anim != null) {
            this.parent.delayer.addS(null, function() {
                var play: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.anim, null, null);
                var startupTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib;
                    sprLib = play.spr.lib;
                    var group: String;
                    group = play.stack[0].group;
                    var currentGroup: LibGroup = (group == null ? sprLib.currentGroup : sprLib.groups.get(group));
                    var spd: Float = currentGroup.anim.length * (1.0 / startupTime / 30.0);
                    play.stack[play.stack.length - 1].speed = spd;
                }
            }, (cast Data.dookuInteraction.byId.get(this.parent.type) : Rows.DookuInteractionRow).startup.time + (cast Data.dookuInteraction.byId.get(this.parent.type) : Rows.DookuInteractionRow).execute.time);
        }
        if ((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.sfx).toSound();
            var parent3: en.dookuInteractions.DookuInteractionsManager = this.parent;
            var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
            this.parent._level.lAudio.playEventAt(sfx, (parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, null, null, null);
        }
        this.onStartup();
    }

    public function onStartup(): Void {
    }

    public function triggerExecute(): Void {
        this.phase = 2;
        this.executeTimer = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.time * 60.0;
        var execute2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute;
        if (execute2.anim != null) {
            var play: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.anim, null, null);
            var executeTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.time;
            if (!play.destroyed && play.stack.length > 0) {
                var sprLib: SpriteLib;
                sprLib = play.spr.lib;
                var group: String;
                group = play.stack[0].group;
                var currentGroup: LibGroup = (group == null ? sprLib.currentGroup : sprLib.groups.get(group));
                var spd: Float = currentGroup.anim.length * (1.0 / executeTime / 30.0);
                play.stack[play.stack.length - 1].speed = spd;
            }
        }
        var execute3: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute;
        if (execute3.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.sfx).toSound();
            var parent3: en.dookuInteractions.DookuInteractionsManager = this.parent;
            var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
            this.parent._level.lAudio.playEventAt(sfx, (parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, null, null, null);
        }
        Lib.shuffleArray((cast this.textsToSay : Array<Dynamic>), Std.random);
        var toSay: String = this.textsToSay[0];
        if (toSay != null) {
            var parent4: en.dookuInteractions.DookuInteractionsManager = this.parent;
            if (parent4.life > 0 && !parent4.destroyed) {
                parent4.say(toSay, null, null, null);
                if (parent4.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = parent4.cd;
                    var cd3: tool.Cooldown;
                    cd3 = parent4.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = parent4.cd.fastCheck.get(parent4.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd2.setF("keepSaying", frames / parent4.cd.baseFps * 0.7 * cd3.baseFps, false);
                    parent4.lastSay.hideBg();
                    parent4.lastSay.tf.set_textColor(16777215);
                }
            }
        }
        this.uses++;
        this.dynOnExecute();
    }

    public function dynOnExecute(): Void {
    }

    public function triggerRecovery(): Void {
        this.phase = 3;
        this.recoveryTimer = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.time * 60.0;
        var recovery2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery;
        if (recovery2.anim != null) {
            var play: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.anim, null, null);
            var recoveryTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.time;
            if (!play.destroyed && play.stack.length > 0) {
                var sprLib: SpriteLib;
                sprLib = play.spr.lib;
                var group: String;
                group = play.stack[0].group;
                var currentGroup: LibGroup = (group == null ? sprLib.currentGroup : sprLib.groups.get(group));
                var spd: Float = currentGroup.anim.length * (1.0 / recoveryTime / 30.0);
                play.stack[play.stack.length - 1].speed = spd;
            }
        }
        var recovery3: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery;
        if (recovery3.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.sfx).toSound();
            var parent3: en.dookuInteractions.DookuInteractionsManager = this.parent;
            var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
            this.parent._level.lAudio.playEventAt(sfx, (parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, null, null, null);
        }
        this.onRecovery();
    }

    public function onRecovery(): Void {
    }

    public function disable(): Void {
        this.parent.dookuDisable();
        this.phase = 0;
    }

    public function getDookuPos(): h2d.col.IPoint {
        return this.getPlatformPointNextToTarget(this.parent.hero);
    }

    public function getPlatformPointNextToTarget(target: Entity): h2d.col.IPoint {
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(target.cx, target.cy, Std.int((cast Data.dookuInteraction.byId.get(this.parent.type) : Rows.DookuInteractionRow).maxDist)) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var noColl: Bool;
            if (!(((target._level == null ? null : target._level.map)).hasColl(element1.x, (element1.y - 1)))) {
                noColl = !(((target._level == null ? null : target._level.map)).hasColl(element1.x, element1.y));
            } else {
                noColl = false;
            }
            var hasColl: Bool;
            if (noColl) {
                hasColl = ((target._level == null ? null : target._level.map)).hasColl(element1.x, (element1.y + 1));
            } else {
                hasColl = false;
            }
            return hasColl;
        });
        dh.score(function(element2) {
            var levelMap: LevelMap = (target._level == null ? null : target._level.map);
            return levelMap.platformGrid[element2.x + element2.y * levelMap.wid] == target.get_pf() ? 10.0 : 0.0;
        });
        dh.score(function(element3) {
            var targetCellX: Float = target.cx + target.xr;
            var targetCenterY: Float = target.cy + target.yr - 0.020833333333333332 * target.hei;
            var value3: Float = element3.x + 0.5;
            var value4: Float = element3.y + 0.5;
            return -Math.sqrt((targetCellX - value3) * (targetCellX - value3) + (targetCenterY - value4) * (targetCenterY - value4));
        });
        dh.score(function(element4) {
            var targetCellX: Float = target.cx + target.xr;
            var targetCenterY: Float = target.cy + target.yr - 0.020833333333333332 * target.hei;
            var value7: Float = element4.x + 0.5;
            var value8: Float = element4.y + 0.5;
            return Math.sqrt((targetCellX - value7) * (targetCellX - value7) + (targetCenterY - value8) * (targetCenterY - value8)) < (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).minDist ? -99.0 : 0.0;
        });
        dh.score(function(element5) {
            var targetCellX: Float = target.cx + target.xr;
            var targetCenterY: Float = target.cy + target.yr - 0.020833333333333332 * target.hei;
            var value11: Float = element5.x + 0.5;
            var value12: Float = element5.y + 0.5;
            return Math.sqrt((targetCellX - value11) * (targetCellX - value11) + (targetCenterY - value12) * (targetCenterY - value12)) > (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).maxDist ? -99.0 : 0.0;
        });
        return dh.getBest();
    }

    public function getDookuDir(): Int {
        var parent: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var parentHero: en.Hero = this.parent.hero;
        if (parentHero == null) {
            return parent.dir;
        }
        return ((parentHero.cx + parentHero.xr) * 24.0 < (parent.cx + parent.xr) * 24.0 ? -1 : 1);
    }
}
