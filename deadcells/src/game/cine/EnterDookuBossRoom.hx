// This file has been completely decompiled.
package cine;

import cine.EnterDookuBossRoom.EnterDookuBRCineBase as Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Cooldown;
import cine.EDBR_Adele;
import cine.EDBR_Alucard;
import cine.EDBR_Any;
import cine.EDBR_BossRush;
import cine.EDBR_Dooku;
import cine.EDBR_HauntedArmor;
import cine.EDBR_Hector;
import cine.EDBR_Maria;
import cine.EDBR_Richter;
import cine.EDBR_Simon;
import cine.EDBR_Sypha;
import cine.EDBR_Trevor;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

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
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(this.h._level.entitiesByClass, 30847);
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
        var manager: en.DookuManager = (pr.Level.inlineL41(this.h._level.entitiesByClass, 23126) : Array<en.DookuManager>)[0];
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
            bossDoors = pr.Level.inlineL41(this.h._level.entitiesByClass, 30847);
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

    public function killCine(cine_: Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase): Void {
        cine_.onEnd();
        this.boss.visible = true;
        this.boss.spr.set_visible(true);
        if (this.nameBossTxt != null) {
            var tw2: Tweenie = pr.Game.ME.tw;
            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.nameBossTxt.alpha; }, function(_setV: Dynamic): Void { this.nameBossTxt.alpha = cast(_setV, Float); }, null, 0.0, 600.0);
            _tween.end(this.nameBossTxt.remove);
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
        for (richter in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 40569) : Array<en.inter.npc.RichterNpc>)) {
            richter.destroy();
        }
        for (alucard in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 60421) : Array<en.inter.npc.AlucardNpc>)) {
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
            var get2: hxd.res.Sound = tool.MusicManager.get(boss2._infos.props.combatMusic, null);
            var boss3: en.mob.Boss = this.boss;
            if (boss3._infos == null) {
                boss3._infos = Data.mob.byId.get(boss3.type);
            }
            me.overrideMusic(get2, tool.MusicManager.get(boss3._infos.props.combatMusicIntro, null), null);
        }
        this.boss._level.viewport.track(this.h, false);
        var viewportCd: Cooldown = this.boss._level.viewport.cd;
        for (item in viewportCd.cdList) {
            if (item.k == 226492416) {
                viewportCd.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                viewportCd.fastCheck.remove(item.k);
                break;
            }
        }
        HUD.ME.show(null);
        this.boss.setNemesisTarget(this.h);
        this.boss.unlockAi();
        var viewport: Viewport = this.boss._level.viewport;
        var tw3: Tweenie = viewport.tw;
        tw3.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
        var bossCd: tool.Cooldown = this.boss.cd;
        bossCd._setF(1031798784, 5.0 * this.boss.cd.baseFps, false);
        var bossCd2: tool.Cooldown = this.boss.cd;
        bossCd2._unsetK(180355072);
        var boss5: en.mob.Boss = this.boss;
        if (boss5.onDirChange != null && boss5.dir != 1) {
            boss5.onDirChange(1);
        }
        @:bypassAccessor boss5.dir = 1;
        this.boss.setReady();
        cine_.destroyed = true;
    }
}
