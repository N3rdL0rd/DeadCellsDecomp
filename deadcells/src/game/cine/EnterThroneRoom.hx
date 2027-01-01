// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class EnterThroneRoom extends GameCinematic {
    public var boss: en.mob.boss.KingsHand;
    public var throne: en.inter.Throne;

    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        var forceFields: Array<en.inter.ForceField> = hero._level.getEntities(en.inter.ForceField);
        var boss2: en.mob.Boss = hero._level.boss;
        this.boss = (cast boss2 : en.mob.boss.KingsHand);
        this.throne = pr.Game.ME.curLevel.getEntities(en.inter.Throne)[0];
        hero.cancelVelocities();
        hero.resetTpItems();
        for (e in this.boss._level.getEntities(en.Bullet)) {
            e.destroy();
        }
        var langT: GetText = Lang.t;
        var nameBossTxt: Text = Assets.makeMedievalText(langT.get(this.boss.infos.name, null), true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.x = x;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        nameBossTxt.y = customStageHeight * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        this.cm.create({
            this.boss.dir = 1;
            this.boss.spr.get_anim().play("land", null, null).loop(null);
            hero.lookAt(this.boss);
            HUD.ME.hide(null);
            500;
            if (this.boss.infos.props.combatMusic != null) {
                Audio.ME.overrideMusic(tool.MusicManager.get(this.boss.infos.props.combatMusic, null), tool.MusicManager.get(this.boss.infos.props.combatMusicIntro, null), null);
            }
            pr.Game.ME.curLevel.viewport.tweenZoom(1.3, 300.0);
            if (this.throne == null) {
                pr.Game.ME.curLevel.viewport.track(this.boss, false);
            } else {
                pr.Game.ME.curLevel.viewport.goTo((this.boss.getFootX() + this.throne.getFootX() * 1.5) / 2.5, this.boss.getCenterY() - 30.0, null);
            }
            900;
            this.boss.spr.get_anim().stopWithStateAnims();
            600;
            if (this.throne != null) {
                if (this.throne.kingIsDead()) {
                    500;
                    this.boss.spr.get_anim().play("idleCastBombLoad", null, null).play("castBombLoad", 99999, true);
                    400;
                    this.boss.spr.get_anim().play("castBomb", null, null).stopOnLastFrame();
                    200;
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.explo_stereo, null, null, null);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_hit_floor, 0.6, null, null);
                    pr.Game.ME.curLevel.fx.flashMask(16762368, 0.25, 1.5);
                    pr.Game.ME.curLevel.viewport.shakeS(0.2, 0.5, 3.0);
                    1000;
                } else {
                    this.boss.spr.get_anim().play("shieldKing", null, null).onEnd(() -> this.cm.signal("anim"));
                    200 >> @:step {
                        var arg0Boss: en.mob.boss.KingsHand = (this).boss;
                        var arg0Boss2: en.mob.boss.KingsHand = (this).boss;
                        var arg0Throne: en.inter.Throne = (this).throne;
                        var arg0Throne2: en.inter.Throne = (this).throne;
                        pr.Game.ME.curLevel.fx.throneShieldStartCharge(0.3, (arg0Boss.cx + arg0Boss.xr) * 24.0 + 72 * (this).boss.dir, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5 - 48.0, (arg0Throne.cx + arg0Throne.xr) * 24.0, (arg0Throne2.cy + arg0Throne2.yr) * 24.0 - arg0Throne2.hei * 0.5 - 15.0);
                    };
                    500;
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_hit_floor, 0.6, null, null);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_hand_shieldTheKing, null, null, null);
                    pr.Game.ME.curLevel.fx.flashMask(16762368, 0.4, 0.5);
                    400 >> pr.Game.ME.curLevel.fx.flashMask(16762368, 0.25, 1.5);
                    pr.Game.ME.curLevel.viewport.shakeS(0.2, 0.5, 3.0);
                    300;
                    @:step {
                        var arg0Throne: en.inter.Throne = this.throne;
                        var arg0Throne2: en.inter.Throne = this.throne;
                        pr.Game.ME.curLevel.fx.throneShieldStart((arg0Throne.cx + arg0Throne.xr) * 24.0, (arg0Throne2.cy + arg0Throne2.yr) * 24.0 - arg0Throne2.hei * 0.5 - 15.0, 50.0, 70.0);
                    };
                    this.throne.setAffectS(28, 99999.0);
                    1100;
                }
            }
            this.boss.spr.get_anim().play("volte", null, null).stopOnLastFrame().onEnd(() -> this.cm.signal("anim"));
            end("anim");
            this.boss.spr.get_anim().play("volteCrouch", null, null).stopOnLastFrame().onEnd(() -> this.cm.signal("anim"));
            end("anim");
            this.boss.lookAt(hero);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
            pr.Game.ME.curLevel.viewport.goTo((this.boss.playZone.left + this.boss.playZone.wid * 0.5) * 24.0, this.boss.playZone.walkY * 24 - 30, null);
            this.boss.spr.get_anim().play("stomp", null, null).setSpeed(2.1).stopOnLastFrame();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_hand_jump, null, null, null);
            50;
            pr.Game.ME.curLevel.fx.flashMask(7308232, 0.15, 0.3);
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("jumping", 0.72 * this.cd.baseFps, true, null);
            };
            620;
            pr.Game.ME.curLevel.viewport.tweenZoom(1.2, 100.0);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.explo_stereo, null, null, null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.stomp_floorbreak, 0.7, null, null);
            pr.Game.ME.curLevel.fx.flashMask(5561314, 0.28, 1);
            @:step {
                var arg0Boss: en.mob.boss.KingsHand = this.boss;
                var arg0Boss2: en.mob.boss.KingsHand = this.boss;
                pr.Game.ME.curLevel.fx.khStompCore((arg0Boss.cx + arg0Boss.xr) * 24.0 + this.boss.dir * 15, (arg0Boss2.cy + arg0Boss2.yr) * 24.0, 11446152, 3670010);
            };
            200 >> @:step {
                var arg0Boss: en.mob.boss.KingsHand = (this).boss;
                var arg0Boss2: en.mob.boss.KingsHand = (this).boss;
                pr.Game.ME.curLevel.fx.khStompCore((arg0Boss.cx + arg0Boss.xr) * 24.0 + (this).boss.dir * 50, (arg0Boss2.cy + arg0Boss2.yr) * 24.0, 11446152, 3670010);
            };
            200 >> pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.stomp_floorbreak, 0.7, null, null);
            @:step {
                var arg0Boss: en.mob.boss.KingsHand = this.boss;
                var arg0Boss2: en.mob.boss.KingsHand = this.boss;
                pr.Game.ME.curLevel.fx.khIntroJump((arg0Boss.cx + arg0Boss.xr) * 24.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - 10.0, this.boss.dir);
            };
            pr.Game.ME.curLevel.viewport.shakeS(0.2, 2.5, 3.0);
            pr.Game.ME.curLevel.viewport.bumpAng(-1.57, cast 3);
            this.boss.setSideFloorState(false);
            400;
            for (e in forceFields) {
                e.close(null);
            }
            1000;
            this.boss.spr.get_anim().play("stompIdle", null, null).setSpeed(0.66).onEnd(() -> this.cm.signal("anim"));
            end("anim");
            350;
            @:step {
                var arg0Boss: en.mob.boss.KingsHand = this.boss;
                var arg0Boss2: en.mob.boss.KingsHand = this.boss;
                pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 50.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5 - 15.0, null);
            };
            200;
            this.boss.lookAt(hero);
            this.boss.spr.get_anim().play("taunt", null, null);
            500;
            this.tw.createMs(nameBossTxt.alpha, 1.0, 200.0);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_hand_introTaunt, null, null, null);
            pr.Game.ME.curLevel.fx.flashMask(16762368, 0.15, 1.5);
            pr.Game.ME.curLevel.viewport.shakeS(0.3, 0.3, 3.0);
            1400;
            game.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
            pr.Game.ME.curLevel.viewport.track(hero, false);
            HUD.ME.show(null);
            this.boss.setNemesisTarget(hero);
            this.boss.unlockAi();
            this.boss._level.viewport.tweenZoom(1.0, 500.0);
            this.boss.setReady();
            @:step {
                var bossCd: tool.Cooldown = this.boss.cd;
                bossCd.unset("introWait");
            };
            this.destroyed = true;
        });
    }

    public override function update(): Void {
        super.update();
        if (this.cd.has("jumping")) {
            var value: Float = 0.67 * this.boss.dir;
            var value2: Float = 0.6 + 0.4 * this.cd._getRatio(libs.Cooldown.getKey("jumping"));
            this.boss.dx = value * value2;
        }
    }
}
