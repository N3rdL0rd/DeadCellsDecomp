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
        var var19: Room;
        var var21: LevelMap;
        var var125: Int;
        var var140: Int;
        this.h = hero;
        var game: pr.Game = pr.Game.ME;
        this.boss = this.h._level.boss;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(this.h._level.entitiesByClass, 30847);
        this.boss.visible = false;
        this.boss.spr.set_visible(false);
        this.boss.setAffectS(21, 99999.0, 0.0, null);
        this.boss.setAffectS(18, 99999.0, 0.0, null);
        this.boss.setAffectS(5, 99999.0, 0.0, null);
        this.boss.ignoreDetection = true;
        var boss2: en.mob.Boss = this.boss;
        if (boss2._level == null) {
            var19 = null;
        } else {
            if (boss2._level == null) {
                var21 = null;
            } else {
                var21 = boss2._level.map;
            }
            var19 = var21.getRoomAt(boss2.cx, boss2.cy);
        }
        this.middleM = var19.getMarker("CustomSpot", "middle", false);
        var manager: en.DookuManager = (pr.Level.inlineL41(this.h._level.entitiesByClass, 23126) : Array<Dynamic>)[0];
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
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var125 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var125 = hxd.Window.getInstance().get_width();
            }
            var nameBossTxt2: Text = this.nameBossTxt;
            var var133: Int = Std.int(var125 - Std.int(nameBossTxt2.get_textWidth() * nameBossTxt2.scaleX)) >> 1;
            nameBossTxt3.posChanged = true;
            nameBossTxt3.x = var133;
            var nameBossTxt4: Text = this.nameBossTxt;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var140 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var140 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt4.posChanged = true;
            nameBossTxt4.y = var140 * 0.18;
            this.nameBossTxt.alpha = 0.0;
            this.nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var skipCine: Bool = false;
            bossDoors = pr.Level.inlineL41(this.h._level.entitiesByClass, 30847);
            HUD.ME.hide(null);
            if (bossDoors.length > 0) {
                for (e in bossDoors) {
                    e.closeAndLock(__anon_10780);
                }
            }
            this.boss._level.viewport.track(this.fakeDooku, null);
            var pickedCine: Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase = null;
            if (!game.isBossRush() && !game.isTraining()) {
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
            } else {
                pickedCine = new EDBR_BossRush(this);
            }
            if (pickedCine != null && pickedCine.canSkip()) {
                pickedCine.onSkip = this.killCine.bind(pickedCine);
            }
        }
    }

    public function killCine(cine_: Pkg_cine_EnterDookuBossRoom_EnterDookuBRCineBase): Void {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        var var154: (Void -> Float);
        var var156: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        cine_.onEnd();
        this.boss.visible = true;
        this.boss.spr.set_visible(true);
        if (this.nameBossTxt != null) {
            var tw2: Tweenie = pr.Game.ME.tw;
            var var11: (Void -> Dynamic) = () -> this.nameBossTxt.alpha;
            if (var11 == null) {
                var12 = null;
            } else {
                var12 = () -> cast(var11(), Float);
            }
            var var13: ((Dynamic) -> Void) = (_setV) -> this.nameBossTxt.alpha = cast(_setV, Float);
            var14 = var13;
            var _tween: Tween = Tweenie.inlineL357(tw2, var12, var14, null, 0.0, 600.0);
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
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; } = boss4._infos.props;
        if (props2.combatMusic != null && Audio.ME.getOverrideMusicPosition() == 0.0) {
            var var101: Audio = Audio.ME;
            var boss2: en.mob.Boss = this.boss;
            if (boss2._infos == null) {
                boss2._infos = Data.mob.byId.get(boss2.type);
            }
            var get2: hxd.res.Sound = tool.MusicManager.get(boss2._infos.props.combatMusic, null);
            var boss3: en.mob.Boss = this.boss;
            if (boss3._infos == null) {
                boss3._infos = Data.mob.byId.get(boss3.type);
            }
            var101.overrideMusic(get2, tool.MusicManager.get(boss3._infos.props.combatMusicIntro, null), null);
        }
        this.boss._level.viewport.track(this.h, false);
        var viewportCd: Cooldown = this.boss._level.viewport.cd;
        for (var53 in viewportCd.cdList) {
            if (var53.k == 226492416) {
                viewportCd.cdList.remove(var53);
                var53.frames = 0.0;
                var53.cb = null;
                viewportCd.fastCheck.remove(var53.k);
                break;
            }
        }
        HUD.ME.show(null);
        this.boss.setNemesisTarget(this.h);
        this.boss.unlockAi();
        var viewport2: Viewport = this.boss._level.viewport;
        var tw3: Tweenie = viewport2.tw;
        var var153: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var153 == null) {
            var154 = null;
        } else {
            var154 = () -> cast(var153(), Float);
        }
        var var155: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var156 = var155;
        tw3.create_(var154, var156, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        var bossCd: tool.Cooldown = this.boss.cd;
        var var173: Float = Math.ffloor(5.0 * this.boss.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = bossCd.fastCheck.get(1031798784);
        if (get3 == null || var173 >= get3.frames || !false) {
            if (var173 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    bossCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    bossCd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var173;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1031798784, var173);
                    bossCd.fastCheck.set(1031798784, cdInst);
                    bossCd.cdList.push(cdInst);
                }
            }
        }
        var bossCd2: tool.Cooldown = this.boss.cd;
        var get4: tool.Cooldown.CdInst = bossCd2.fastCheck.get(180355072);
        if (get4 != null) {
            bossCd2.cdList.remove(get4);
            get4.frames = 0.0;
            bossCd2.fastCheck.remove(get4.k);
        }
        var boss5: en.mob.Boss = this.boss;
        if (boss5.onDirChange != null && boss5.dir != 1) {
            boss5.onDirChange(1);
        }
        boss5.dir = 1;
        this.boss.setReady();
        cine_.destroyed = true;
    }

    public static function __anon_10780(): Void {
    }
}
