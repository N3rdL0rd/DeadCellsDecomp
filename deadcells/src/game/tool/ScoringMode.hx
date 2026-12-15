// This file has been completely decompiled.
package tool;

import libs.VarSecure;
import libs.data.GetText;
import ui.ScoringInfo;
import libs.Cooldown;
import ui.ModalPopUp;
import libs.Cooldown.CdInst;
import ui.EndScoreMode;
class ScoringMode {
    public var game: pr.Game;
    public var exploScore: VarSecure;
    public var initialTimeS: Float;
    public var started: Bool;
    public var endOpened: Bool;
    public var isSuccess: Bool;
    public var curseMult: Int;
    public var isBossBattle: Bool;
    public var isFail: Bool;
    public var startedWithAssistMode: Bool;

    public function new(game: pr.Game) {
        this.startedWithAssistMode = false;
        this.game = game;
        this.exploScore = new VarSecure(0);
    }

    public static function getLevel(index: Int): String {
        var levels: Array<String> = ["S_PrisonStart", "S_SewerShort", "S_PrisonDepths", "S_AncientTemple", "S_Ossuary", "S_SewerDepths", "S_Castle", "S_AncientTempleAlt"];
        return levels[index % (levels.length : Int)];
    }

    public function initScore(): Void {
        this.isFail = false;
        if (Main.ME.options != null && Main.ME.options.assistMode.enabled) {
            this.startedWithAssistMode = true;
            this.game.delayer.addS(null, function() {
        this.game.pause();
        this.game.hud.hide(null);
        var mp: ModalPopUp = new ModalPopUp(true, null);
        mp.text(GetText.inlineL113(Lang.t, "Avertissement", null), 15843890, true);
        mp.text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE_LOCK_SCORE", null), null, true);
        mp.onClose = function() {
        this.game.hud.show(null);
        this.game.resume();
        };
    }, 0.1);
        } else {
            this.startedWithAssistMode = false;
        }
        this.initialTimeS = 270.0;
    }

    public function startBossBattle(): Void {
        this.isBossBattle = true;
        ScoringInfo.ME.onResize();
        for (m in (cast pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (m._infos == null) {
                m._infos = Data.mob.byId.get(m.type);
            }
            if (m._infos.genTags & (cast(1, Int) << cast(2, Int)) == 0) {
                m.destroy();
            }
        }
    }

    public function addScore(v: Int): Int {
        v += this.getBonusPoints();
        this.exploScore.addValue(v);
        return v;
    }

    public function getBonusPoints(): Int {
        var bonus: Int = 0;
        if (this.game.hero.countAffect(103) > 0) {
            bonus = this.game.hero.countAffect(103) * Std.int(cast 5);
        }
        return bonus;
    }

    public function hasBonusPoints(): Bool {
        return this.getBonusPoints() > 0;
    }

    public function endScoring(): Void {
        var var64: CdInst;
        Audio.ME.playJingle(tool.MusicManager.get("daily_victory", null));
        Audio.ME.stopMusic(cast 0);
        Boot.ME.slowMo(1.5, 0.35, true, null);
        this.isSuccess = true;
        ScoringInfo.ME.onResize();
        var gameCd: Cooldown = this.game.cd;
        var var46: Float = Math.ffloor(3.0 * this.game.cd.baseFps * 1000.0) / 1000.0;
        var var27: CdInst = gameCd._getCdObject(125829120);
        if (var27 == null || !(var46 < var27.frames) || !false) {
            if (var46 <= 0.0) {
                if (var27 != null) {
                    gameCd.cdList.remove(var27);
                    var27.frames = 0.0;
                    var27.cb = null;
                    gameCd.fastCheck.remove(var27.k);
                }
            } else {
                gameCd.fastCheck.set(125829120, true);
                if (var27 != null) {
                    var27.frames = var46;
                } else {
                    gameCd.cdList.push(new CdInst(125829120, var46));
                }
            }
            if (null != null) {
                if (var46 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var64 = gameCd._getCdObject(125829120);
                    if (var64 == null) {
                        throw 'cannot bind onComplete(${125829120}): cooldown ${125829120} isn\'t running';
                    }
                    var64.cb = null;
                }
            }
        }
    }

    public function getTimeLeftS(): Float {
        if (this.game != null) {
            return this.initialTimeS - this.game.data.gameTimeS;
        }
        return 0.0;
    }

    public function update(): Void {
        var var11: Bool;
        var var34: Float;
        var var15: CdInst;
        var var53: CdInst;
        if (!this.isSuccess) {
            if (this.getTimeLeftS() < 1.0) {
                this.isFail = true;
                new EndScoreMode();
            }
        } else {
            var gameCd: Cooldown = this.game.cd;
            var var30: Float = 3.0 * this.game.cd.baseFps;
            if (gameCd.fastCheck.exists(125829120)) {
                var11 = true;
            } else {
                var34 = Math.ffloor(var30 * 1000.0) / 1000.0;
                var15 = gameCd._getCdObject(125829120);
                if (var15 == null || !(var34 < var15.frames) || !false) {
                    if (var34 <= 0.0) {
                        if (var15 != null) {
                            gameCd.cdList.remove(var15);
                            var15.frames = 0.0;
                            var15.cb = null;
                            gameCd.fastCheck.remove(var15.k);
                        }
                    } else {
                        gameCd.fastCheck.set(125829120, true);
                        if (var15 != null) {
                            var15.frames = var34;
                        } else {
                            gameCd.cdList.push(new CdInst(125829120, var34));
                        }
                    }
                    if (null != null) {
                        if (var34 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var53 = gameCd._getCdObject(125829120);
                            if (var53 == null) {
                                throw 'cannot bind onComplete(${125829120}): cooldown ${125829120} isn\'t running';
                            }
                            var53.cb = null;
                        }
                    }
                }
                var11 = false;
            }
            if (!var11 && (pr.Level.inlineL41(this.game.curLevel.entitiesByClass, 60887) : Array<Dynamic>).length == 0) {
                new EndScoreMode();
            }
        }
    }
}
