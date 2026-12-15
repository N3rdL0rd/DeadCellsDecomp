// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var var22: Room;
        var var23: LevelMap;
        var var21: Bool;
        var var57: Room;
        var var59: LevelMap;
        var isInSpecialRoom: Bool;
        var isDisabled: Bool = this.phase == 0;
        var active: Bool = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).active;
        var hasUses: Bool = this.uses < (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).maxUses;
        var isInCd: Bool = this.parent.cd.fastCheck.exists(1130364928 | (this.ID & 2097151));
        var isInCinematic: Bool = this.parent._level.game.hasCinematic();
        if (this.parent._level.game.hero != null) {
            var gameHero: en.Hero = this.parent._level.game.hero;
            if (gameHero._level == null) {
                var22 = null;
            } else {
                if (gameHero._level == null) {
                    var23 = null;
                } else {
                    var23 = gameHero._level.map;
                }
                var22 = var23.getRoomAt(gameHero.cx, gameHero.cy);
            }
            var21 = var22 != null;
        } else {
            var21 = false;
        }
        if (var21) {
            var gameHero2: en.Hero = this.parent._level.game.hero;
            if (gameHero2._level == null) {
                var57 = null;
            } else {
                if (gameHero2._level == null) {
                    var59 = null;
                } else {
                    var59 = gameHero2._level.map;
                }
                var57 = var59.getRoomAt(gameHero2.cx, gameHero2.cy);
            }
            isInSpecialRoom = var57.rType == "Special";
        } else {
            isInSpecialRoom = false;
        }
        return (isDisabled && active && hasUses && !isInCd && !isInCinematic ? !isInSpecialRoom : false);
    }

    public function onTriggerFail(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.parent.cd.fastCheck.exists(1130364928 | (this.ID & 2097151))) {
            var parentCd2: tool.Cooldown = this.parent.cd;
            var var30: Int = 1130364928 | (this.ID & 2097151);
            var parentCd: tool.Cooldown = this.parent.cd;
            var var36: Float = Math.ffloor((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).retryCd * parentCd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = parentCd2.fastCheck.get(var30);
            if (get2 == null || !(var36 < get2.frames) || !false) {
                if (var36 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        parentCd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        parentCd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var36;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var30, var36);
                        parentCd2.fastCheck.set(var30, cdInst);
                        parentCd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function triggerStartup(): Void {
        this.phase = 1;
        this.startupTimer = ((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + ((cast Data.dookuInteraction.byId.get(this.parent.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + (cast Data.dookuInteraction.byId.get(this.parent.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time)) * 60.0;
        var startup2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup;
        if (startup2.anim != null) {
            this.parent.delayer.addS(null, function() {
        var var24: LibGroup;
        var play2: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.anim, null, null);
        var startupTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var24 = sprLib.currentGroup;
            } else {
                var24 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var24.anim.length * (1.0 / startupTime / 30.0);
        }
    }, (cast Data.dookuInteraction.byId.get(this.parent.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + (cast Data.dookuInteraction.byId.get(this.parent.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time);
        }
        var startup3: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup;
        if (startup3.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.sfx).toSound();
            var parent3: en.dookuInteractions.DookuInteractionsManager = this.parent;
            var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
            this.parent._level.lAudio.playEventAt(sfx, (parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, null, null, null);
        }
        this.onStartup();
    }

    public function onStartup(): Void {
    }

    public function triggerExecute(): Void {
        var sprLib: SpriteLib;
        var group2: String;
        var var25: LibGroup;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var145: Float;
        var var157: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this.phase = 2;
        this.executeTimer = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time * 60.0;
        var execute2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute;
        if (execute2.anim != null) {
            var play2: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.anim, null, null);
            var executeTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time;
            if (!play2.destroyed && play2.stack.length > 0) {
                sprLib = play2.spr.lib;
                group2 = play2.stack[0].group;
                if (group2 == null) {
                    var25 = sprLib.currentGroup;
                } else {
                    var25 = sprLib.groups.get(group2);
                }
                play2.stack[play2.stack.length - 1].speed = var25.anim.length * (1.0 / executeTime / 30.0);
            }
        }
        var execute3: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute;
        if (execute3.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.sfx).toSound();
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
                    cd2 = parent4.cd;
                    cd3 = parent4.cd;
                    get2 = parent4.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var145 = 0.0;
                    } else {
                        var145 = get2.frames;
                    }
                    var157 = Math.ffloor(var145 / parent4.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 == null || !(var157 < get3.frames) || !false) {
                        if (var157 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var157;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var157);
                                cd2.fastCheck.set(226492416, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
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
        var sprLib: SpriteLib;
        var group2: String;
        var var25: LibGroup;
        this.phase = 3;
        this.recoveryTimer = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.time * 60.0;
        var recovery2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery;
        if (recovery2.anim != null) {
            var play2: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.anim, null, null);
            var recoveryTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.time;
            if (!play2.destroyed && play2.stack.length > 0) {
                sprLib = play2.spr.lib;
                group2 = play2.stack[0].group;
                if (group2 == null) {
                    var25 = sprLib.currentGroup;
                } else {
                    var25 = sprLib.groups.get(group2);
                }
                play2.stack[play2.stack.length - 1].speed = var25.anim.length * (1.0 / recoveryTime / 30.0);
            }
        }
        var recovery3: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery;
        if (recovery3.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.sfx).toSound();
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
        var item2: h2d.col.IPoint;
        var var27: LevelMap;
        var x2: Int;
        var var60: Int;
        var var31: LevelMap;
        var x3: Int;
        var y2: Int;
        var var92: Bool;
        var var94: LevelMap;
        var x4: Int;
        var var99: Int;
        var var38: Bool;
        var var116: Bool;
        var item3: h2d.col.IPoint;
        var var141: LevelMap;
        var var145: tool.DecisionHelper.DecisionElement;
        var item4: h2d.col.IPoint;
        var var177: Float;
        var var183: Float;
        var var187: Float;
        var var190: Float;
        var var193: tool.DecisionHelper.DecisionElement;
        var item5: h2d.col.IPoint;
        var var223: Float;
        var var231: Float;
        var var235: Float;
        var var239: Float;
        var var242: tool.DecisionHelper.DecisionElement;
        var item6: h2d.col.IPoint;
        var var282: Float;
        var var290: Float;
        var var294: Float;
        var var298: Float;
        var var301: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var312: Float;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(target.cx, target.cy, Std.int((cast Data.dookuInteraction.byId.get(this.parent.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).maxDist)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var49 in 0...dhElementsCount) {
            if (!dh.all[var49].out) {
                item2 = dh.all[var49].item;
                if (target._level == null) {
                    var27 = null;
                } else {
                    var27 = target._level.map;
                }
                x2 = item2.x;
                var60 = item2.y - 1;
                if (!(x2 < 0 || x2 >= var27.wid || var60 < 0 || var60 >= var27.hei || var27.collisions[x2 + var60 * var27.wid] & 1 != 0)) {
                    if (target._level == null) {
                        var31 = null;
                    } else {
                        var31 = target._level.map;
                    }
                    x3 = item2.x;
                    y2 = item2.y;
                    var92 = !(x3 < 0 || x3 >= var31.wid || y2 < 0 || y2 >= var31.hei || var31.collisions[x3 + y2 * var31.wid] & 1 != 0);
                } else {
                    var92 = false;
                }
                if (var92) {
                    if (target._level == null) {
                        var94 = null;
                    } else {
                        var94 = target._level.map;
                    }
                    x4 = item2.x;
                    var99 = item2.y + 1;
                    var38 = x4 < 0 || x4 >= var94.wid || var99 < 0 || var99 >= var94.hei || var94.collisions[x4 + var99 * var94.wid] & 1 != 0;
                } else {
                    var38 = false;
                }
                var116 = !var38;
            } else {
                var116 = false;
            }
            if (var116) {
                dh.all[var49].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var126 in 0...dhElementsCount2) {
            if (!dh.all[var126].out) {
                item3 = dh.all[var126].item;
                if (target._level == null) {
                    var141 = null;
                } else {
                    var141 = target._level.map;
                }
                var145 = dh.all[var126];
                var145.score += (var141.platformGrid[item3.x + item3.y * var141.wid] == target.get_pf() ? 10.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var160 in 0...dhElementsCount3) {
            if (!dh.all[var160].out) {
                item4 = dh.all[var160].item;
                var177 = target.cx + target.xr;
                var183 = target.cy + target.yr - 0.020833333333333332 * target.hei;
                var187 = item4.x + 0.5;
                var190 = item4.y + 0.5;
                var193 = dh.all[var160];
                var193.score += -Math.sqrt((var177 - var187) * (var177 - var187) + (var183 - var190) * (var183 - var190));
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var206 in 0...dhElementsCount4) {
            if (!dh.all[var206].out) {
                item5 = dh.all[var206].item;
                var223 = target.cx + target.xr;
                var231 = target.cy + target.yr - 0.020833333333333332 * target.hei;
                var235 = item5.x + 0.5;
                var239 = item5.y + 0.5;
                var242 = dh.all[var206];
                var242.score += (Math.sqrt((var223 - var235) * (var223 - var235) + (var231 - var239) * (var231 - var239)) < (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).minDist ? -99.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var265 in 0...dhElementsCount5) {
            if (!dh.all[var265].out) {
                item6 = dh.all[var265].item;
                var282 = target.cx + target.xr;
                var290 = target.cy + target.yr - 0.020833333333333332 * target.hei;
                var294 = item6.x + 0.5;
                var298 = item6.y + 0.5;
                var301 = dh.all[var265];
                score2 = var301.score;
                var312 = Math.sqrt((var282 - var294) * (var282 - var294) + (var290 - var298) * (var290 - var298));
                var301.score = score2 + ((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).maxDist < var312 ? -99.0 : 0.0);
            }
        }
        return dh.getBest();
    }

    public function getDookuDir(): Int {
        var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var parentHero: en.Hero = this.parent.hero;
        if (parentHero == null) {
            return parent2.dir;
        }
        return ((parentHero.cx + parentHero.xr) * 24.0 < (parent2.cx + parent2.xr) * 24.0 ? -1 : 1);
    }
}
