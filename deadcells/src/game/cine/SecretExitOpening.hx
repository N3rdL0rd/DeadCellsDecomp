// This file has been completely decompiled.
package cine;

import level.GameplayMod;
import level.LevelMap;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class SecretExitOpening extends GameCinematic {
    public function new(hero: en.Hero, lever: en.inter.SecretLever, portal: en.inter.Portal) {
        super();
        var c: Int = (portal.isExit ? 16301458 : 8450041);
        var oc: Int = (!portal.isExit ? 16301458 : 8450041);
        var userUserStats: UserStats = pr.Game.ME.user.userStats;
        userUserStats.secretPortalOpened++;
        this.cm.create({
            hero.lookAt(lever);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.5, 500.0);
            100;
            hero.spr.get_anim().play("secretPortal", null, null).stopOnLastFrame();
            Audio.ME.playUIEvent(hxd.Res.sfx.cine.rune_summon, null);
            750 >> pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
            1170;
            pr.Game.ME.curLevel.fx.secretLeverGround((lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0, c, 0.6);
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.8, 0.1);
            lever.runeShake = 1.0;
            this.tw.createMs(lever.runeScale, 1.2>2.0, 600);
        });
        var i: Int = 0;
        while (i < 20) {
            i++;
            this.cm.chain({
                pr.Game.ME.curLevel.fx.electricGround((lever.cx + lever.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1), (lever.cy + lever.yr) * 24.0, 2399195);
            });
        }
        this.cm.chain({
            600;
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.7, 1.0);
            pr.Game.ME.curLevel.fx.secretLeverActivated((lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0, c);
            pr.Game.ME.curLevel.fx.flashMask(c, 0.25, 0.2);
            lever.isUsed = true;
            lever.runeShake = 0.0;
            FlashLight.create(pr.Game.ME.curLevel, (lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0 - 30.0, 33023, 144.0, null, null, null);
            500;
            pr.Game.ME.curLevel.fx.lightningBolt((lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0 - 96.0, (portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, Math.random() * 15.0 * (Std.random(2) * 2 - 1), c, 12526114, null, null, null);
            150 >> pr.Game.ME.curLevel.viewport.track(portal, null);
            100;
            pr.Game.ME.curLevel.fx.portalStart((portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, c, oc);
            portal.lightVisible = true;
            1000;
            pr.Game.ME.curLevel.fx.flashMask(c, 0.25, 0.5);
            pr.Game.ME.curLevel.fx.portalEnd((portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, c);
            pr.Game.ME.curLevel.fx.dispShockWave((portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, 96.0, null, null);
            pr.Game.ME.curLevel.viewport.shakeS(0.3, 0.3, 1.0);
            pr.Game.ME.log.text(Lang.t.get("Faille de défi découverte", null), 16777215, null, 0.6);
        });
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var rtGen: Null<Int> = null;
        var rtLoot: Null<Int> = null;
        var n: Null<Int> = 3;
        var rtMeta: Null<Int> = null;
        var rtVisual: Null<Int> = null;
        var infosFlagsProps: Data.Level_flagsProps = curLevelMap.infos.flagsProps;
        var hasFlag: Bool = rtGen != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(rtGen, Int) != 0 : rtLoot != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(rtLoot, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : rtMeta != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(rtMeta, Int) != 0 : rtVisual == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(rtVisual, Int) != 0;
        this.cm.chain({
            if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && curLevelMap.infos.group != Data.Level_group.Challenge && curLevelMap.infos.group != Data.Level_group.Transition) {
                en.inter.DarknessRemover.spawn(pr.Game.ME.curLevel, lever.cx, lever.cy, cast 5, true);
            }
            100;
            hero.spr.get_anim().play("rise", null, null);
            portal.show();
            lever.destroy();
            1000;
            pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
            pr.Game.ME.curLevel.viewport.track(hero, null);
            this.destroyed = true;
        });
    }
}
