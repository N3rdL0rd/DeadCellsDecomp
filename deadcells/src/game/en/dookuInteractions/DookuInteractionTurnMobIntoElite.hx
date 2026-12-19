// This file has been completely decompiled.
package en.dookuInteractions;

import libs.data.GetText;

class DookuInteractionTurnMobIntoElite extends en.dookuInteractions.DookuInteraction {
    public var possibleMobs: Array<en.Mob>;
    public var mob: en.Mob;

    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "TurnMobIntoElite";
        this.ID = 1;
    }

    public override function initTexts(): Void {
        var var2: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var2[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_01", null);
        var langT2: GetText = Lang.t;
        var2[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_02", null);
        var langT3: GetText = Lang.t;
        var2[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_03", null);
        var langT4: GetText = Lang.t;
        var2[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_04", null);
        var langT5: GetText = Lang.t;
        var2[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(var2);
    }

    public override function canTrigger(): Bool {
        var var1: Array<en.Mob> = ([] : Array<en.Mob>);
        for (var12 in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var19: Bool;
            if (var12.isOnScreen) {
                if (var12._infos == null) {
                    var12._infos = Data.mob.byId.get(var12.type);
                }
                var19 = var12._infos.canBeElite;
            } else {
                var19 = false;
            }
            if (var19 && !var12.elite) {
                var1.push(var12);
            }
        }
        this.possibleMobs = var1;
        return super.canTrigger() && this.possibleMobs.length > 0;
    }

    public override function onStartup(): Void {
        this.mob = this.getRandomMob();
        if (this.mob != null && this.mob.life > 0) {
            this.mob.interruptSkills();
            this.mob.setAffectS(28, (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time);
            this.mob.lockAiS((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time);
            var mobCd: tool.Cooldown = this.mob.cd;
            var mobCd2: tool.Cooldown = this.mob.cd;
            mobCd._setF(1134559232, (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time * mobCd2.baseFps, false);
        } else {
            super.disable();
            return;
        }
        var mob3: en.Mob = this.mob;
        var mob2: en.Mob = this.mob;
        this.parent._level.fx.malaiseEliteSpawn((mob3.cx + mob3.xr) * 24.0, (mob2.cy + mob2.yr) * 24.0, 8917265, (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time, this.mob);
    }

    public override function dynOnExecute(): Void {
        if (this.mob != null && this.mob.life > 0) {
            this.mob.setElite(false);
            this.mob.eliteWakeUp(this.parent.hero);
            return;
        }
        super.disable();
    }

    public function getRandomMob(): en.Mob {
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.possibleMobs : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var8 in 0...dhElementsCount) {
            if (!dh.all[var8].out) {
                var var31: tool.DecisionHelper.DecisionElement;
                var31 = dh.all[var8];
                var score2: Float;
                score2 = var31.score;
                var item2: en.Mob;
                item2 = dh.all[var8].item;
                var parentHero: en.Hero;
                parentHero = this.parent.hero;
                var var20: Float;
                if (parentHero == null) {
                    var20 = 99999.0;
                } else {
                    var var42: Float;
                    var42 = (item2.cx + item2.xr) * 24.0;
                    var var50: Float;
                    var50 = (item2.cy + item2.yr) * 24.0 - item2.hei * 0.5;
                    var var56: Float;
                    var56 = (parentHero.cx + parentHero.xr) * 24.0;
                    var var64: Float;
                    var64 = (parentHero.cy + parentHero.yr) * 24.0 - parentHero.hei * 0.5;
                    var20 = Math.sqrt((var42 - var56) * (var42 - var56) + (var50 - var64) * (var50 - var64));
                }
                var31.score = score2 + (var20 > 3.0 ? -1000.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var77 in 0...dhElementsCount2) {
            if (!dh.all[var77].out) {
                var var86: tool.DecisionHelper.DecisionElement;
                var86 = dh.all[var77];
                var score3: Float;
                score3 = var86.score;
                var item3: en.Mob;
                item3 = dh.all[var77].item;
                var parentHero2: en.Hero;
                parentHero2 = this.parent.hero;
                var var100: Float;
                if (parentHero2 == null) {
                    var100 = 99999.0;
                } else {
                    var var106: Float;
                    var106 = (item3.cx + item3.xr) * 24.0;
                    var var116: Float;
                    var116 = (item3.cy + item3.yr) * 24.0 - item3.hei * 0.5;
                    var var122: Float;
                    var122 = (parentHero2.cx + parentHero2.xr) * 24.0;
                    var var132: Float;
                    var132 = (parentHero2.cy + parentHero2.yr) * 24.0 - parentHero2.hei * 0.5;
                    var100 = Math.sqrt((var106 - var122) * (var106 - var122) + (var116 - var132) * (var116 - var132));
                }
                var86.score = score3 + -var100;
            }
        }
        return dh.getBest();
    }

    public override function getDookuPos(): h2d.col.IPoint {
        if (this.mob != null && this.mob.life > 0) {
            return super.getPlatformPointNextToTarget(this.mob);
        }
        return super.getDookuPos();
    }

    public override function getDookuDir(): Int {
        if (this.mob == null || this.mob.life <= 0) {
            return super.getDookuDir();
        }
        var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var mob2: en.Mob = this.mob;
        if (mob2 == null) {
            return parent2.dir;
        }
        var dookuX = (parent2.cx + parent2.xr) * 24.0;
        return (mob2.cx + mob2.xr) * 24.0 < dookuX ? -1 : 1;
    }
}
