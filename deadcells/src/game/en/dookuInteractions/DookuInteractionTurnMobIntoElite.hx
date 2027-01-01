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
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT._("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_01");
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2._("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_02");
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3._("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_03");
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4._("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_04");
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5._("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_05");
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var possibleMobs: Array<en.Mob> = ([] : Array<en.Mob>);
        for (item in this.parent._level.getEntities(en.Mob)) {
            var canBeElite: Bool;
            canBeElite = item.isOnScreen && item.infos.canBeElite;
            if (canBeElite && !item.elite) {
                possibleMobs.push(item);
            }
        }
        this.possibleMobs = possibleMobs;
        return super.canTrigger() && this.possibleMobs.length > 0;
    }

    public override function onStartup(): Void {
        this.mob = this.getRandomMob();
        if (this.mob != null && this.mob.life > 0) {
            this.mob.interruptSkills();
            this.mob.setAffectS(28, Data.dookuInteraction.byId.get(this.type).startup.time + Data.dookuInteraction.byId.get(this.type).execute.time);
            this.mob.lockAiS(Data.dookuInteraction.byId.get(this.type).startup.time + Data.dookuInteraction.byId.get(this.type).execute.time);
            var mobCd: tool.Cooldown = this.mob.cd;
            var mobCd2: tool.Cooldown = this.mob.cd;
            mobCd.setF("risingEliteFx", Data.dookuInteraction.byId.get(this.type).startup.time * mobCd2.baseFps, false);
        } else {
            super.disable();
            return;
        }
        this.parent._level.fx.malaiseEliteSpawn(this.mob.getFootX(), this.mob.getFootY(), 8917265, Data.dookuInteraction.byId.get(this.type).startup.time, this.mob);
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
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this.possibleMobs : Array<en.Mob>));
        dh.score(function(element1) {
            var parentHero: en.Hero = this.parent.hero;
            var dist: Float;
            if (parentHero == null) {
                dist = 99999.0;
            } else {
                var elementX: Float = element1.getFootX();
                var elementCenterY: Float = element1.getCenterY();
                var parentHeroX: Float = parentHero.getFootX();
                var parentHeroCenterY: Float = parentHero.getCenterY();
                dist = Math.sqrt((elementX - parentHeroX) * (elementX - parentHeroX) + (elementCenterY - parentHeroCenterY) * (elementCenterY - parentHeroCenterY));
            }
            return dist > 3.0 ? -1000.0 : 0.0;
        });
        dh.score(function(element2) {
            var parentHero2: en.Hero = this.parent.hero;
            var dist: Float;
            if (parentHero2 == null) {
                dist = 99999.0;
            } else {
                var elementX: Float = element2.getFootX();
                var elementCenterY: Float = element2.getCenterY();
                var parentHeroX: Float = parentHero2.getFootX();
                var parentHeroCenterY: Float = parentHero2.getCenterY();
                dist = Math.sqrt((elementX - parentHeroX) * (elementX - parentHeroX) + (elementCenterY - parentHeroCenterY) * (elementCenterY - parentHeroCenterY));
            }
            return -dist;
        });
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
        var parent: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var mob: en.Mob = this.mob;
        if (mob == null) {
            return parent.dir;
        }
        var dookuX = parent.getFootX();
        return mob.getFootX() < dookuX ? -1 : 1;
    }
}
