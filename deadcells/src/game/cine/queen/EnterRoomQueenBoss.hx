// This file has been completely decompiled.
package cine.queen;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class EnterRoomQueenBoss extends GameCinematic {
    public static var textboxXOffset: Int = -75;

    public var hero: en.Hero;
    public var queen: en.mob.boss.Queen;

    public function new() {
        super();
        this.hero = pr.Game.ME.hero;
        this.queen = (cast this.hero._level.boss : en.mob.boss.Queen);
        this.hero.cancelMainSkills(null);
        this.hero.cancelVelocities();
        this.hero.resetTpItems();
        var langT: GetText = Lang.t;
        var name: String = langT.get(this.queen.infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rpX2: Int = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        var rpX: Float = rpX2;
        nameBossTxt.x = rpX;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        nameBossTxt.y = customStageHeight * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var musicChanged = false;
        var counter: Null<Int>;
        this.onSkip = () -> {
        var musicChanged2: Bool = musicChanged;
        if (!musicChanged2) {
            var me: Audio = Audio.ME;
            var loop: hxd.res.Sound = tool.MusicManager.get(this.queen.infos.props.combatMusic, null);
            me.overrideMusic(loop, tool.MusicManager.get(this.queen.infos.props.combatMusicIntro, null), null);
            musicChanged = true;
        }
        this.queen.setHeadPosition(en.mob.boss.HeadPosition.Normal, 0.5);
        this.queen.setNemesisTarget(this.hero);
        this.queen.unlockAi();
        this.queen.setReady();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        HUD.ME.show(null);
        this.queen.closeSay();
        if (nameBossTxt != null && nameBossTxt != null && nameBossTxt.parent != null) {
            nameBossTxt.parent.removeChild(nameBossTxt);
        }
        if (pr.Game.ME.isScoring() && !pr.Game.ME.isTraining()) {
            this.triggerEliteScoring();
        }
        this.queen.spr.get_anim().stopWithStateAnims();
        return;
    };
        var skipCine: Bool = false;
        var queen4: en.mob.boss.Queen = this.queen;
        var roomAt: Room;
        if (queen4._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = queen4.getLevelMap();
            roomAt = levelMap.getRoomAt(queen4.cx, queen4.cy);
        }
        var queenCineMarker: tool.CRect = roomAt.getMarkerRect("CustomEntity", "queenCine");
        var dialogIntro1: String;
        var dialogIntro2: String;
        if (this.hero.hasSkin("king", null)) {
            var userStory: tool.StoryManager = pr.Game.ME.user.story;
            if (userStory.counters.exists("queenMetKing")) {
                counter = userStory.counters.get("queenMetKing");
            } else {
                counter = 0;
            }
            if (counter == 1) {
                dialogIntro1 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_1_KING || When seeing the queen again with the king skin");
                dialogIntro2 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_2_KING");
            } else {
                dialogIntro1 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_1_FIRST_KING || First encounter with the queen with the king skin");
                dialogIntro2 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_2_FIRST_KING");
            }
            pr.Game.ME.user.story.counters.set("queenMetKing", 1);
        } else {
            var userStory2: tool.StoryManager = pr.Game.ME.user.story;
            var counter2: Null<Int> = (userStory2.counters.exists("queenMetNormal") ? userStory2.counters.get("queenMetNormal") : 0);
            if (counter2 == 1) {
                dialogIntro1 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_1 || When seeing the queen again");
                dialogIntro2 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_2");
            } else {
                dialogIntro1 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_1_FIRST || First encounter with the queen");
                dialogIntro2 = Lang.t._("DLC3_QUEEN_INTRO_TEXT_2_FIRST");
            }
            pr.Game.ME.user.story.counters.set("queenMetNormal", 1);
        }
        var i: Int;
        if (!pr.Game.ME.isTraining()) {
            this.cm.create({
                this.queen.dir = 1;
                HUD.ME.hide(null);
                500;
            });
            if (!skipCine) {
                this.cm.chain({
                    @:step {
                        var arg0Queen: en.mob.boss.Queen = this.queen;
                        arg0Queen.dir = -1;
                    };
                    this.queen.setHeadPosition(en.mob.boss.HeadPosition.LookingUpRight, 0.0);
                    pr.Game.ME.curLevel.viewport.goTo(queenCineMarker.cx * 24, queenCineMarker.cy * 24, false);
                    1000;
                    this.queen.say(dialogIntro1, 16715828, EnterRoomQueenBoss.textboxXOffset, 10);
                    end;
                    this.queen.closeSay();
                    this.queen.spr.get_anim().play("introLoop0toLoop1", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop1", 99999, true);
                    this.queen.setHeadPosition(en.mob.boss.HeadPosition.LookingUpLeft, 0.5);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_queen_cutscene1, null, null, null);
                    end("anim");
                    1500;
                    this.queen.setHeadPosition(en.mob.boss.HeadPosition.LookingDownLeft, 0.5);
                    2000;
                    this.queen.spr.get_anim().play("introLoop1toLoop2", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop2", 99999, true);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_queen_cutscene2, null, null, null);
                    end("anim");
                    this.queen.say(dialogIntro2, 16715828, EnterRoomQueenBoss.textboxXOffset, 10);
                    end;
                    this.queen.closeSay();
                });
                var queen5: en.mob.boss.Queen = this.queen;
                this.cm.chain({
                    if (queen5.infos.props.combatMusic != null) {
                        @:step {
                            var me2: Audio = Audio.ME;
                            var loop: hxd.res.Sound = tool.MusicManager.get(this.queen.infos.props.combatMusic, null);
                            me2.overrideMusic(loop, tool.MusicManager.get(this.queen.infos.props.combatMusicIntro, null), null);
                        };
                        musicChanged = true;
                    }
                    2000;
                    this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
                    this.queen.setHeadPosition(en.mob.boss.HeadPosition.Normal, 0.5);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_queen_cutscene3, null, null, null);
                    this.queen.spr.get_anim().play("introLoop2toIdle", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
                    pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 3.0);
                });
                i = 0;
                while (i < 100) {
                    i++;
                    this.cm.chain({
                        @:step {
                            var arg0Queen: en.mob.boss.Queen = this.queen;
                            pr.Game.ME.curLevel.fx.khRaiseStones(this.queen, (arg0Queen.cx + arg0Queen.xr) * 24.0, (this.queen._level.map.getGroundY(this.queen.cx, this.queen.cy) + 1) * 24, 100.0, 10197186);
                        };
                        12;
                    });
                }
                this.cm.chain({
                    this.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
                    end("anim");
                    200;
                    if (pr.Game.ME.isScoring()) {
                        500;
                        this.triggerEliteScoring();
                    }
                });
            } else {
                var queen7: en.mob.boss.Queen = this.queen;
                this.cm.chain({
                    if (queen7.infos.props.combatMusic != null) {
                        @:step {
                            var me2: Audio = Audio.ME;
                            var loop: hxd.res.Sound = tool.MusicManager.get(this.queen.infos.props.combatMusic, null);
                            me2.overrideMusic(loop, tool.MusicManager.get(this.queen.infos.props.combatMusicIntro, null), null);
                        };
                        musicChanged = true;
                    }
                });
            }
            this.cm.chain({
                pr.Game.ME.curLevel.viewport.track(this.hero, false);
                HUD.ME.show(null);
                this.queen.setNemesisTarget(this.hero);
                this.queen.unlockAi();
                this.queen.setReady();
                this.destroyed = true;
            });
        } else {
            this.cm.create({
                this.queen.dir = 1;
                HUD.ME.hide(null);
                500;
                this.queen.dir = -1;
                pr.Game.ME.curLevel.viewport.goTo(queenCineMarker.cx * 24, queenCineMarker.cy * 24, false);
                this.queen.spr.get_anim().play("introLoop0toLoop1", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop1", 99999, true);
                end("anim");
                500;
                this.queen.spr.get_anim().play("introLoop1toLoop2", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop2", 99999, true);
                end("anim");
                if (this.queen.infos.props.combatMusic != null) {
                    Audio.ME.overrideMusic(tool.MusicManager.get(this.queen.infos.props.combatMusic, null), tool.MusicManager.get(this.queen.infos.props.combatMusicIntro, null), null);
                }
                500;
                this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
                this.queen.spr.get_anim().play("introLoop2toIdle", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
                pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 3.0);
            });
            i = 0;
            while (i < 100) {
                i++;
                this.cm.chain({
                    @:step {
                        var arg0Queen: en.mob.boss.Queen = this.queen;
                        pr.Game.ME.curLevel.fx.khRaiseStones(this.queen, (arg0Queen.cx + arg0Queen.xr) * 24.0, (this.queen._level.map.getGroundY(this.queen.cx, this.queen.cy) + 1) * 24, 100.0, 10197186);
                    };
                    12;
                });
            }
            this.cm.chain({
                this.tw.createMs(nameBossTxt.alpha, 0.0, 600.0).end(nameBossTxt.remove);
                end("anim");
                200;
                pr.Game.ME.curLevel.viewport.track(this.hero, false);
                HUD.ME.show(null);
                this.queen.setNemesisTarget(this.hero);
                this.queen.unlockAi();
                this.queen.setReady();
                this.destroyed = true;
            });
        }
    }

    public function triggerEliteScoring(): Void {
        for (es in pr.Game.ME.curLevel.getEntities(en.inter.EliteShrine)) {
            if (!es.used) {
                es.trigger(pr.Game.ME.hero);
            }
        }
    }
}
