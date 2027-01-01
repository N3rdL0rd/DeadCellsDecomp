// This file has been completely decompiled.
package cine;

import en.mob.boss.death.DeathChain;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class EnterDeathArena extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var deathChain: DeathChain = new DeathChain(pr.Game.ME.curLevel, (hero.cx + hero.xr) * 24.0, (pr.Game.ME.curLevel.map.hei - 10) * 24, null, hero, this);
        deathChain.init();
        var heroAngToChain: Float = (deathChain == null ? 0.0 : Math.atan2((deathChain.cy + deathChain.yr) * 24.0 - deathChain.hei * 0.5 - ((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5), (deathChain.cx + deathChain.xr) * 24.0 - (hero.cx + hero.xr) * 24.0));
        var diveAttackData: Data.Hero_skills = this.getDiveAttackData();
        var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(pr.Game.ME.hero, pr.Game.ME, diveAttackData, false);
        var sfxChainLoop: Bool = true;
        this.cm.create({
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.purpleDLC_DeathChain_Release, null, null, null);
            pr.Game.ME.curLevel.lAudio.playEventOn(hxd.Res.sfx.env.purpleDLC_DeathChain_LoopChain, deathChain, null, null, null);
            deathChain.spr.rotation = -Math.PI / 2.0;
            deathChain.setPosPixel((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + 12.0);
            deathChain.chain.tense();
            deathChain.chain.straighten();
            hero.spr.get_anim().play("Choke", null, null).loop(null);
            200;
            diveSkill.prepare();
            1100;
            deathChain.active = false;
            deathChain.chainGrabSprite.remove();
            hero.spr.get_anim().stopWithStateAnims();
            this.tw.createMs(deathChain.dy, 0.5>0.5, 500.0);
            300;
            deathChain.destroy();
            this.destroyed = true;
        });
    }

    public function getDiveAttackData(): Data.Hero_skills {
        var rtBatchRecord = Data.hero.byId.get("Beheaded");
        var rtBatchList = rtBatchRecord.skills;
        var rtBatchPos = 0;
        while (rtBatchPos < rtBatchList.length) {
            var skill = rtBatchList[rtBatchPos++];
            if (skill.skillId == Data.HeroSkillKind.DiveAttack) {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/cine/EnterDeathArena.hx", lineNumber: 46, className: "cine.EnterDeathArena", methodName: "getDiveAttackData" });
        return null;
    }
}
