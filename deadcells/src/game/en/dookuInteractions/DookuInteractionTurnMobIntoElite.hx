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
        nativeArray[0] = langT.get("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_01",null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2.get("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_02",null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3.get("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_03",null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4.get("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_04",null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5.get("DLCP_DOOKU_INTERACTION_TURNMOBINTOELITE_05",null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var possibleMobs: Array<en.Mob> = ([] : Array<en.Mob>);
        for (item in (cast this.parent._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            var canBeElite: Bool;
            if (item.isOnScreen) {
                if (item._infos == null) {
                    item._infos = Data.mob.byId.get(item.type);
                }
                canBeElite = item._infos.canBeElite;
            } else {
                canBeElite = false;
            }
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
            this.mob.setAffectS(28, (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.time);
            this.mob.lockAiS((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.time);
            var mobCd: tool.Cooldown = this.mob.cd;
            var mobCd2: tool.Cooldown = this.mob.cd;
            mobCd.setF("risingEliteFx", (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time * mobCd2.baseFps, false);
        } else {
            super.disable();
            return;
        }
        var mob3: en.Mob = this.mob;
        var mob2: en.Mob = this.mob;
        this.parent._level.fx.malaiseEliteSpawn((mob3.cx + mob3.xr) * 24.0, (mob2.cy + mob2.yr) * 24.0, 8917265, (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time, this.mob);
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
                var elementX: Float = (element1.cx + element1.xr) * 24.0;
                var elementCenterY: Float = (element1.cy + element1.yr) * 24.0 - element1.hei * 0.5;
                var parentHeroX: Float = (parentHero.cx + parentHero.xr) * 24.0;
                var parentHeroCenterY: Float = (parentHero.cy + parentHero.yr) * 24.0 - parentHero.hei * 0.5;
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
                var elementX: Float = (element2.cx + element2.xr) * 24.0;
                var elementCenterY: Float = (element2.cy + element2.yr) * 24.0 - element2.hei * 0.5;
                var parentHeroX: Float = (parentHero2.cx + parentHero2.xr) * 24.0;
                var parentHeroCenterY: Float = (parentHero2.cy + parentHero2.yr) * 24.0 - parentHero2.hei * 0.5;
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
        var dookuX = (parent.cx + parent.xr) * 24.0;
        return (mob.cx + mob.xr) * 24.0 < dookuX ? -1 : 1;
    }
}
