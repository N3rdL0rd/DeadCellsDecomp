// This file has been completely decompiled.
package cine;

import cine.EnterDookuBossRoom.EnterDookuBRCineBase as Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Cooldown;
import cine.EnterDookuBossRoom.EDBR_Adele;
import cine.EnterDookuBossRoom.EDBR_Alucard;
import cine.EnterDookuBossRoom.EDBR_Any;
import cine.EnterDookuBossRoom.EDBR_BossRush;
import cine.EnterDookuBossRoom.EDBR_Dooku;
import cine.EnterDookuBossRoom.EDBR_HauntedArmor;
import cine.EnterDookuBossRoom.EDBR_Hector;
import cine.EnterDookuBossRoom.EDBR_Maria;
import cine.EnterDookuBossRoom.EDBR_Richter;
import cine.EnterDookuBossRoom.EDBR_Simon;
import cine.EnterDookuBossRoom.EDBR_Sypha;
import cine.EnterDookuBossRoom.EDBR_Trevor;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import ui.Text;
import cine.EnterDookuBossRoom.EnterDookuBRCineBase;
import libs.heaps.slib.AnimManager;
import Viewport;

class EnterDookuBRCineBase extends GameCinematic {
    public function new(parent: cine.EnterDookuBossRoom) {
        super();
    }

    public function canSkip(): Bool {
        return false;
    }

    public function onEnd(): Void {
    }
}

class EnterDookuBossRoom {
    public var boss: en.mob.Boss;
    public var fakeDooku: en.FakeDooku;
    public var h: en.Hero;
    public var nameBossTxt: Text;
    public var middleM: Marker;

    public function new(hero: en.Hero) {
        this.h = hero;
        var game: pr.Game = pr.Game.ME;
        this.boss = this.h._level.boss;
        var bossDoors: Array<en.inter.door.BossDoor> = cast this.h._level.entitiesByClass.get(30847);
        this.boss.visible = false;
        this.boss.spr.set_visible(false);
        this.boss.setAffectS(21, 99999.0);
        this.boss.setAffectS(18, 99999.0);
        this.boss.setAffectS(5, 99999.0);
        this.boss.ignoreDetection = true;
        var boss2: en.mob.Boss = this.boss;
        var roomAt: Room;
        if (boss2._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (boss2._level == null ? null : boss2._level.map);
            roomAt = levelMap.getRoomAt(boss2.cx, boss2.cy);
        }
        this.middleM = roomAt.getMarker("CustomSpot", "middle", false);
        var manager: en.DookuManager = (cast this.h._level.entitiesByClass.get(23126) : Array<en.DookuManager>)[0];
        this.fakeDooku = manager.fakeDooku;
        this.h.cancelMainSkills(null);
        this.h.cancelVelocities();
        this.h.resetTpItems();
        if (this.boss != null) {
            var langT: GetText = Lang.t;
            var boss3: en.mob.Boss = this.boss;
            if (boss3._infos == null) {
                boss3._infos = Data.mob.byId.get(boss3.type);
            }
            var name: String = langT.get(boss3._infos.name, null);
            this.nameBossTxt = Assets.makeMedievalText(name, true, null, { chars: Lang.getCurrentCharset(), font: "avril" });
            game.root.addChildAt(this.nameBossTxt, Const.ROOT_DP_CTX_UI);
            var nameBossTxt3: Text = this.nameBossTxt;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var nameBossTxt2: Text = this.nameBossTxt;
            var x: Int = Std.int(customStageWidth - Std.int(nameBossTxt2.get_textWidth() * nameBossTxt2.scaleX)) >> 1;
            nameBossTxt3.x = x;
            var nameBossTxt4: Text = this.nameBossTxt;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            nameBossTxt4.y = customStageHeight * 0.18;
            this.nameBossTxt.alpha = 0.0;
            this.nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var skipCine: Bool = false;
            bossDoors = (cast this.h._level.entitiesByClass.get(30847));
            HUD.ME.hide(null);
            if (bossDoors.length > 0) {
                for (e in bossDoors) {
                    e.closeAndLock(function(): Void {
        });
                }
            }
            this.boss._level.viewport.track(this.fakeDooku, null);
            var pickedCine: Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase;
            if (game.isBossRush() || game.isTraining()) {
                pickedCine = new EDBR_BossRush(this);
            } else {
                if (this.h.hasSkin("beheadedDooku", null)) {
                    pickedCine = new EDBR_Dooku(this);
                } else {
                    if (this.h.hasSkin("beheadedAdele", null)) {
                        pickedCine = new EDBR_Adele(this);
                    } else {
                        if (this.h.hasSkin(null, "RichterROB")) {
                            pickedCine = new EDBR_Richter(this);
                        } else {
                            if (this.h.hasSkin(null, "Simon")) {
                                pickedCine = new EDBR_Simon(this);
                            } else {
                                if (this.h.hasSkin(null, "Trevor")) {
                                    pickedCine = new EDBR_Trevor(this);
                                } else {
                                    if (this.h.hasSkin(null, "HauntedArmor")) {
                                        pickedCine = new EDBR_HauntedArmor(this);
                                    } else {
                                        if (this.h.hasSkin(null, "Sypha")) {
                                            pickedCine = new EDBR_Sypha(this);
                                        } else {
                                            if (this.h.hasSkin(null, "Maria")) {
                                                pickedCine = new EDBR_Maria(this);
                                            } else {
                                                if (this.h.hasSkin(null, "Hector")) {
                                                    pickedCine = new EDBR_Hector(this);
                                                } else {
                                                    if (this.h.hasSkin(null, "Alucard")) {
                                                        pickedCine = new EDBR_Alucard(this);
                                                    } else {
                                                        pickedCine = new EDBR_Any(this);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if (pickedCine != null && pickedCine.canSkip()) {
                pickedCine.onSkip = function(): Void {
                    this.killCine(pickedCine);
                };
            }
        }
    }

    public function killCine(cine: Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase): Void {
        cine.onEnd();
        this.boss.visible = true;
        this.boss.spr.set_visible(true);
        if (this.nameBossTxt != null) {
            pr.Game.ME.tw.createMs(this.nameBossTxt.alpha, 0.0, 600.0).end(this.nameBossTxt.remove);
        }
        if (!this.fakeDooku.destroyed) {
            this.fakeDooku.destroy();
        }
        this.boss.removeAllAffects(21);
        this.boss.removeAllAffects(18);
        this.boss.removeAllAffects(5);
        this.boss.ignoreDetection = false;
        this.h.spr.get_anim().stopWithStateAnims();
        this.h.closeSay();
        this.boss.closeSay();
        for (richter in (cast this.boss._level.entitiesByClass.get(40569) : Array<en.inter.npc.RichterNpc>)) {
            richter.destroy();
        }
        for (alucard in (cast this.boss._level.entitiesByClass.get(60421) : Array<en.inter.npc.AlucardNpc>)) {
            alucard.destroy();
        }
        var boss4: en.mob.Boss = this.boss;
        if (boss4._infos == null) {
            boss4._infos = Data.mob.byId.get(boss4.type);
        }
        var props: Rows.MobRowProps = boss4._infos.props;
        if (props.combatMusic != null && Audio.ME.getOverrideMusicPosition() == 0.0) {
            var me: Audio = Audio.ME;
            var boss2: en.mob.Boss = this.boss;
            if (boss2._infos == null) {
                boss2._infos = Data.mob.byId.get(boss2.type);
            }
            var loop: hxd.res.Sound = tool.MusicManager.get(boss2._infos.props.combatMusic, null);
            var boss3: en.mob.Boss = this.boss;
            if (boss3._infos == null) {
                boss3._infos = Data.mob.byId.get(boss3.type);
            }
            me.overrideMusic(loop, tool.MusicManager.get(boss3._infos.props.combatMusicIntro, null), null);
        }
        this.boss._level.viewport.track(this.h, false);
        this.boss._level.viewport.cd.unset("turbo");
        HUD.ME.show(null);
        this.boss.setNemesisTarget(this.h);
        this.boss.unlockAi();
        var viewport: Viewport = this.boss._level.viewport;
        viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
        var bossCd: tool.Cooldown = this.boss.cd;
        bossCd.setF("taunt", 5.0 * this.boss.cd.baseFps, false);
        var bossCd2: tool.Cooldown = this.boss.cd;
        bossCd2.unset("waitTime");
        var boss5: en.mob.Boss = this.boss;
        if (boss5.onDirChange != null && boss5.dir != 1) {
            boss5.onDirChange(1);
        }
        @:bypassAccessor boss5.dir = 1;
        this.boss.setReady();
        cine.destroyed = true;
    }
}

class EDBR_Adele extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_ADELE_INTRO_1 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_ADELE_INTRO_2 || I WAS CALLED HERE...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_ADELE_INTRO_3 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_ADELE_INTRO_4 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuAdeleCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuAdeleCine") ? userStory.counters.get("hasSeenDookuAdeleCine") : 0);
        return counter == 1;
    }
}

class EDBR_Alucard extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_2 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_3 || Tribute!?!",null), null, null, null);
                end;
                h.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_4 || You steal men's souls...",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_5 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_6 || Your words are as ...",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_7 || WHAT IS A MAN ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_8 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        h.say(Lang.t.get("DLCP_DOOKU_ALUCARD_INTRO_9",null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuAlucardCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuAlucardCine") ? userStory.counters.get("hasSeenDookuAlucardCine") : 0);
        return counter == 1;
    }
}

class EDBR_Any extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                if (pr.Game.ME.user.story.getNpcProgress(NpcId.RichterNpc) == 2) {
                    h.say(Lang.t.get("DLCP_DOOKU_INTRO_RICHTER_FREE_1",null), null, null, null);
                } else {
                    h.say(Lang.t.get("DLCP_DOOKU_INTRO_1 || DIE MONSTER",null), null, null, null);
                }
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_INTRO_2 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_INTRO_3 || I WAS CALLED HERE...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_INTRO_4 || Tribute!?!",null), null, null, null);
                end;
                h.say(Lang.t.get("DLCP_DOOKU_INTRO_5 || You steal men's souls...",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_INTRO_6 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                if (pr.Game.ME.user.story.getNpcProgress(NpcId.RichterNpc) == 2) {
                    h.say(Lang.t.get("DLCP_DOOKU_INTRO_RICHTER_FREE_2",null), null, null, null);
                } else {
                    h.say(Lang.t.get("DLCP_DOOKU_INTRO_7 || Your words are as ...",null), null, null, null);
                }
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_INTRO_8 || WHAT IS A MAN ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_INTRO_9 || But enough talk.. ",null), 0, 0, 40);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function() {
        var d: Int = 1;
        if (boss.onDirChange != null && boss.dir != d) {
            boss.onDirChange(d);
        }
        @:bypassAccessor boss.dir = d;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_INTRO_10 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        boss.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuCine") ? userStory.counters.get("hasSeenDookuCine") : 0);
        return counter == 1;
    }
}

class EDBR_BossRush extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next2"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next2");
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next3"));
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next3");
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function canSkip(): Bool {
        return true;
    }
}

class EDBR_Dooku extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_DOOKU_INTRO_1 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_DOOKU_INTRO_2 || Tribute!?!",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_DOOKU_INTRO_3 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_DOOKU_INTRO_4 || WHAT IS A MAN ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_DOOKU_INTRO_5 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuDookuCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuDookuCine") ? userStory.counters.get("hasSeenDookuDookuCine") : 0);
        return counter == 1;
    }
}

class EDBR_HauntedArmor extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_HM_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_HM_INTRO_2 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_HM_INTRO_3 || You steal men's souls...",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_HM_INTRO_4 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_HM_INTRO_5 || Your words are as ...",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_HM_INTRO_6 || WHAT IS A MAN ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_HM_INTRO_7 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuHMCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuHMCine") ? userStory.counters.get("hasSeenDookuHMCine") : 0);
        return counter == 1;
    }
}

class EDBR_Hector extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_2 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_3 || Tribute!?!",null), null, null, null);
                end;
                h.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_4 || You steal men's souls...",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_5 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_6 || Your words are as ...",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_7 || WHAT IS A MAN ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_8 || But enough talk.. ",null), 0, 0, 40);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_HECTOR_INTRO_9 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuHectorCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuHectorCine") ? userStory.counters.get("hasSeenDookuHectorCine") : 0);
        return counter == 1;
    }
}

class EDBR_Maria extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_MARIA_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_MARIA_INTRO_2 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuMariaCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuMariaCine") ? userStory.counters.get("hasSeenDookuMariaCine") : 0);
        return counter == 1;
    }
}

class EDBR_Richter extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_2 || IT WAS NOT BY...",null), 0, null, null);
                end;
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_3 || I WAS CALLED HERE...",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_4 || Tribute!?!",null), null, null, null);
                end;
                h.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_5 || You steal men's souls...",null), null, null, null);
                end;
                h.closeSay();
                fakeDooku.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_6 || Religions",null), 0, null, null);
                end;
                fakeDooku.closeSay();
                h.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_7 || Your words are as ...",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_8 || WHAT IS A MAN ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_9 || But enough talk.. ",null), 0, 0, 40);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_RICHTER_INTRO_10 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuRichterCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuRichterCine") ? userStory.counters.get("hasSeenDookuRichterCine") : 0);
        return counter == 1;
    }
}

class EDBR_Simon extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_SIMON_INTRO_1 || Your words are as ...",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        fakeDooku.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_SIMON_INTRO_2 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuSimonCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuSimonCine") ? userStory.counters.get("hasSeenDookuSimonCine") : 0);
        return counter == 1;
    }
}

class EDBR_Sypha extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_SYPHA_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        var dir:Int = 1;
        if (boss.onDirChange != null && boss.dir != dir) {
            boss.onDirChange(dir);
        }
        @:bypassAccessor boss.dir = dir;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function() {
        var text: String = Lang.t.get("DLCP_DOOKU_SYPHA_INTRO_2 || After tp text ",null);
        boss.say(text, 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuSyphaCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuSyphaCine") ? userStory.counters.get("hasSeenDookuSyphaCine") : 0);
        return counter == 1;
    }
}

class EDBR_Trevor extends EnterDookuBRCineBase {
    public function new(parent: cine.EnterDookuBossRoom) {
        super(parent);
        var boss: en.mob.Boss = parent.boss;
        var fakeDooku: en.FakeDooku = parent.fakeDooku;
        var h: en.Hero = parent.h;
        var nameBossTxt: Text = parent.nameBossTxt;
        var middleM: Marker = parent.middleM;
        var dooku: en.mob.boss.Dooku = (cast pr.Game.ME.curLevel.entitiesByClass.get(35699) : Array<en.mob.boss.Dooku>)[0];
        if (boss != null) {
            this.cm.create({
                Audio.ME.fadeMainMusicToVolume(0.0, 1.3, null);
                this.heroWalkUntil(h, (boss.getRoom().x + middleM.cx + 5) * 24, -1, (null : (Void -> Void)));
                1000;
                pr.Game.ME.curLevel.viewport.turbo(3.0);
                h.spr.get_anim().play("idleToLookInZ", null, null).onEnd(() -> this.cm.signal("start")).play("lookInZ", 99999, true);
                end("start");
                h.say(Lang.t.get("DLCP_DOOKU_TREVOR_INTRO_1 || DIE MONSTER",null), null, null, null);
                end;
                h.closeSay();
            });
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroDrinking", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_drink, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2700, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_break_glass, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next");
            this.cm.__add(function(): Void {
        fakeDooku.say(Lang.t.get("DLCP_DOOKU_TREVOR_INTRO_2 || After tp text ",null), 0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "");
            this.cm.__add(function(): Void {
        h.closeSay();
    }, 0, null);
            this.cm.__add(function() {
        var loop: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroMadLoop", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroGetup", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
        play.onEnd(() -> this.cm.signal("next1"));
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_stand_up, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "next1");
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroStandingLoop", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd;
        }
    }, 0, null);
            this.cm.__add(function() {
        if (boss.onDirChange != null && boss.dir != 1) {
            boss.onDirChange(1);
        }
        @:bypassAccessor boss.dir = 1;
    }, 0, null);
            this.cm.__add(function() {
        var play: AnimManager = fakeDooku.spr.get_anim().play("dookuIntroTeleport", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = fakeDooku.animSpd + 0.1;
        }
        play.onEnd(() -> fakeDooku.destroy());
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_dracula_teleport, cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 2500, null);
            if (boss.infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        var loop: hxd.res.Sound = tool.MusicManager.get(boss.infos.props.combatMusic, null);
        me.overrideMusic(loop, tool.MusicManager.get(boss.infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        h.spr.get_anim().play("lookInZToIdle", null, null).onEnd(() -> h.spr.get_anim().stopWithStateAnims());
    }, 0, null);
            this.cm.__add(function(): Void {
        h.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.playDookuAnim(dooku.sbDookuFx, "fxDookuTPRevert", (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0, boss.dir, false, 1.0, cast 1);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 700, null);
            this.cm.__add(function(): Void {
        this.tw.createMs(nameBossTxt.alpha, 1.0, 400.0);
        }, 0, null);
            this.cm.__add(function(): Void {
        FlashLight.create(h._level, (boss.cx + boss.xr) * 24.0, (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5, 16777215, 432.0, cast 4, 0.4, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1500, null);
            this.cm.__add(function(): Void {
        parent.killCine(this);
    }, 0, null);
        }
    }

    public override function onEnd(): Void {
        pr.Game.ME.user.story.counters.set("hasSeenDookuTrevorCine", 1);
    }

    public override function canSkip(): Bool {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var counter: Null<Int> = (userStory.counters.exists("hasSeenDookuTrevorCine") ? userStory.counters.get("hasSeenDookuTrevorCine") : 0);
        return counter == 1;
    }
}
