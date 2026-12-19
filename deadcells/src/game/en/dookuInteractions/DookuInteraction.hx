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
        var isDisabled: Bool = this.phase == 0;
        var active: Bool = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).active;
        var hasUses: Bool = this.uses < (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).maxUses;
        var isInCd: Bool = this.parent.cd.fastCheck.exists(1130364928 | (this.ID & 2097151));
        var isInCinematic: Bool = this.parent._level.game.hasCinematic();
        var var21: Bool;
        if (this.parent._level.game.hero != null) {
            var gameHero: en.Hero = this.parent._level.game.hero;
            var var22: Room;
            if (gameHero._level == null) {
                var22 = null;
            } else {
                var var23: LevelMap;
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
        var isInSpecialRoom: Bool;
        if (var21) {
            var gameHero2: en.Hero = this.parent._level.game.hero;
            var var57: Room;
            if (gameHero2._level == null) {
                var57 = null;
            } else {
                var var59: LevelMap;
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
        if (!this.parent.cd.fastCheck.exists(1130364928 | (this.ID & 2097151))) {
            var parentCd2: tool.Cooldown = this.parent.cd;
            var var30: Int = 1130364928 | (this.ID & 2097151);
            var parentCd: tool.Cooldown = this.parent.cd;
            parentCd2._setF(var30, (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).retryCd * parentCd.baseFps, false);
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
        this.phase = 2;
        this.executeTimer = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time * 60.0;
        var execute2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute;
        if (execute2.anim != null) {
            var play2: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.anim, null, null);
            var executeTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time;
            if (!play2.destroyed && play2.stack.length > 0) {
                var sprLib: SpriteLib;
                sprLib = play2.spr.lib;
                var group2: String;
                group2 = play2.stack[0].group;
                var var25: LibGroup;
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
                    var cd2: tool.Cooldown;
                    cd2 = parent4.cd;
                    var cd3: tool.Cooldown;
                    cd3 = parent4.cd;
                    var get2: tool.Cooldown.CdInst;
                    get2 = parent4.cd.fastCheck.get(226492416);
                    var var145: Float;
                    if (get2 == null) {
                        var145 = 0.0;
                    } else {
                        var145 = get2.frames;
                    }
                    cd2._setF(226492416, var145 / parent4.cd.baseFps * 0.7 * cd3.baseFps, false);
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
        this.recoveryTimer = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.time * 60.0;
        var recovery2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery;
        if (recovery2.anim != null) {
            var play2: AnimManager = this.parent.spr.get_anim().play((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.anim, null, null);
            var recoveryTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.time;
            if (!play2.destroyed && play2.stack.length > 0) {
                var sprLib: SpriteLib;
                sprLib = play2.spr.lib;
                var group2: String;
                group2 = play2.stack[0].group;
                var var25: LibGroup;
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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(target.cx, target.cy, Std.int((cast Data.dookuInteraction.byId.get(this.parent.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).maxDist)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var49 in 0...dhElementsCount) {
            var var116: Bool;
            if (!dh.all[var49].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[var49].item;
                var var27: LevelMap;
                if (target._level == null) {
                    var27 = null;
                } else {
                    var27 = target._level.map;
                }
                var x2: Int;
                x2 = item2.x;
                var var60: Int;
                var60 = item2.y - 1;
                var var92: Bool;
                if (!(x2 < 0 || x2 >= var27.wid || var60 < 0 || var60 >= var27.hei || var27.collisions[x2 + var60 * var27.wid] & 1 != 0)) {
                    var var31: LevelMap;
                    if (target._level == null) {
                        var31 = null;
                    } else {
                        var31 = target._level.map;
                    }
                    var x3: Int;
                    x3 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    var92 = !(x3 < 0 || x3 >= var31.wid || y2 < 0 || y2 >= var31.hei || var31.collisions[x3 + y2 * var31.wid] & 1 != 0);
                } else {
                    var92 = false;
                }
                var var38: Bool;
                if (var92) {
                    var var94: LevelMap;
                    if (target._level == null) {
                        var94 = null;
                    } else {
                        var94 = target._level.map;
                    }
                    var x4: Int;
                    x4 = item2.x;
                    var var99: Int;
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
                var item3: h2d.col.IPoint;
                item3 = dh.all[var126].item;
                var var141: LevelMap;
                if (target._level == null) {
                    var141 = null;
                } else {
                    var141 = target._level.map;
                }
                var var145: tool.DecisionHelper.DecisionElement;
                var145 = dh.all[var126];
                var145.score += (var141.platformGrid[item3.x + item3.y * var141.wid] == target.get_pf() ? 10.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var160 in 0...dhElementsCount3) {
            if (!dh.all[var160].out) {
                var item4: h2d.col.IPoint;
                item4 = dh.all[var160].item;
                var var177: Float;
                var177 = target.cx + target.xr;
                var var183: Float;
                var183 = target.cy + target.yr - 0.020833333333333332 * target.hei;
                var var187: Float;
                var187 = item4.x + 0.5;
                var var190: Float;
                var190 = item4.y + 0.5;
                var var193: tool.DecisionHelper.DecisionElement;
                var193 = dh.all[var160];
                var193.score += -Math.sqrt((var177 - var187) * (var177 - var187) + (var183 - var190) * (var183 - var190));
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var206 in 0...dhElementsCount4) {
            if (!dh.all[var206].out) {
                var item5: h2d.col.IPoint;
                item5 = dh.all[var206].item;
                var var223: Float;
                var223 = target.cx + target.xr;
                var var231: Float;
                var231 = target.cy + target.yr - 0.020833333333333332 * target.hei;
                var var235: Float;
                var235 = item5.x + 0.5;
                var var239: Float;
                var239 = item5.y + 0.5;
                var var242: tool.DecisionHelper.DecisionElement;
                var242 = dh.all[var206];
                var242.score += (Math.sqrt((var223 - var235) * (var223 - var235) + (var231 - var239) * (var231 - var239)) < (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).minDist ? -99.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var265 in 0...dhElementsCount5) {
            if (!dh.all[var265].out) {
                var item6: h2d.col.IPoint;
                item6 = dh.all[var265].item;
                var var282: Float;
                var282 = target.cx + target.xr;
                var var290: Float;
                var290 = target.cy + target.yr - 0.020833333333333332 * target.hei;
                var var294: Float;
                var294 = item6.x + 0.5;
                var var298: Float;
                var298 = item6.y + 0.5;
                var var301: tool.DecisionHelper.DecisionElement;
                var301 = dh.all[var265];
                var score2: Float;
                score2 = var301.score;
                var var312: Float;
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
