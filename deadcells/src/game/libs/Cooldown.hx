// This file has been completely decompiled.
package libs;

import cine.Credits.Section;
import cine.FakeKillDooku.SpawnTheBeast;
import level.GameplayMod;
import libs.RandDeck;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.misc.Tweenie.Tween;
import libs.tilemap.Rectangle;
import light.PointLight;
import ui.CustomGame.CGWidget;
import ui.FlowBox;
import ui.OptionsBase.OptionWidget;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;
import ui.icon.Icon;

import pr.ts.DlcPTitleScreenBg;
import cine.dlcp.DiscoverPurpleBridge;
import cine.GotoClockTower;
import cine.FakeKillDooku;
import cine.MajorItemFound;
import cine.EnterDualBehemoth;
import cine.kf.RevealedCinem;
import cine.EnterLighthouse;
import pr.ts.ClassicTitleScreenBg;
import ui.HUD;
import level.disp.Distillery;
import ui.Options;
import ui.Confirmation;
import level.disp.SwampHeart;
import ui.hud.LifeBar;
import ui.SaveChoice;
import level.disp.TopClockTower;
import cine.GiantDeath4;
import ui.ReplaceItem;
import ui.sel.GridSelector;
import ui.ForgeUnderground;
import ui.ReplaceItemWithDual;
import level.disp.Swamp;
import ui.OptionsBase;
import level.BiomeDisp;
import ui.CustomGame;
import cine.EnterTimeKeeperRoomFirst;
import ui.TierSelect;
import cine.EDBR_Any;
import cine.Credits;
import cine.EDBR_BossRush;
import cine.EDBR_Richter;
import ui.SaveWindow;
import cine.EDBR_Simon;
import cine.EDBR_Trevor;
import cine.EDBR_Dooku;
import cine.EDBR_Adele;
import cine.EDBR_HauntedArmor;
import cine.EDBR_Hector;
import cine.EDBR_Alucard;
import cine.EDBR_Sypha;
import cine.EDBR_Maria;

@indexes("propag", "alive", "delay", "chargeCast", "globalEliteAnnounce", "bumpFrict", "lockControl", "bounce", "lock", "skipBlock", "noChangeTrack", "suspendSmart", "animCells", "moveLock", "moveFast", "investLock", "investFast", "invest_sfx", "nopeEffect", "investErrorSfx", "aggrTeleportAreaLock", "recentSlowMo", "critFlash", "hammerStop", "bellowStop", "forgeHoverPuff", "biomeFrontFx", "bossFlag", "addFire", "heartHighlight", "showEndScoreMode", "pickCellSound", "pickMonySound", "pickSound", "eliteGrad", "eliteSL", "eliteL", "linearMovement", "slow", "collectorElectric", "fxSwitchPhase", "waitForGround", "chargeCell", "electricFx", "chargePunchGolem_", "fxArea", "shake", "arrow", "noValidationFeedback", "refusal", "fx", "noFailSafe", "fast", "curse", "turbo", "introspect", "entrance", "fxTick", "justDied", "vhs", "twitchBossAction", "bossLockError", "flamesLighted", "crow", "destroy", "moveLockH", "fastH", "initInter", "waitingForMapping", "listMoveLock", "setPad", "sliderMoveLock", "sliderFast", "firstTimeMod", "streamRefresh", "batWave", "dustParticlesFX", "flickerWindow", "leaves", "idle", "switchDir", "proxCheck", "picking", "lookingBack", "fleeSoundCrow", "onScreen", "lookBackLock", "pickLock", "step", "moving", "sitting", "panic", "check", "sitLock", "fogFx", "fogFx2", "spectreFx", "spectreFx2", "gear", "biomeFxUpdate", "queenArenaComets", "flamesLightUp", "thunder", "parallaxFlash", "lightningFlash", "cliffBigCuveBubbles", "cliffCuveBubbles", "pshhhht", "minute", "strictFocus", "spoutCellBoss", "drips", "exitDust", "bigChest", "collector", "purpleTpOrb", "touch", "tailDots", "selectLock", "sFast", "fadeOut", "heroElectric", "coming", "bossRunning", "takePortal", "execute", "fire", "jumping", "walking", "runningShield", "heroRolling", "heroSliding", "comingBack", "recentTilt", "recentTiltY", "lavaFx", "fireFx", "tickLightning", "skinnerDust", "creditsAlreadySeen", "stopRocks", "waitForFall", "fireThrowSmokeRight", "fireThrowSmokeLeft", "fireThrowDispRight", "fireThrowDispLeft", "applyFreezeState", "hydraSpellTail", "reachCbOnce", "retractStartCbOnce", "retractCompCbOnce", "extending", "maintaining", "tailFrost", "lockCtrl", "dissolveAllFallingObj", "thunderSoundDelay", "initFallingObjectWaitTime", "fallingRocks", "retract", "area", "checkDLC", "flies", "pollen", "waterFlies", "disp", "meatFlies", "chargeWeap", "chargeJavelinSnakeTP", "warningLancer", "holyFireDisp", "recentTiltX", "lowLifeWarning", "timeUpdate", "seedUpdate", "spawnMob", "spawnElite", "spawnEliteCD", "keyLock", "closing", "aoeFx", "aoeLight", "emitterTick", "emitterLife", "onionTrail", "shockDmg", "fxShock", "gshield", "heroFx", "preMove", "move", "tpFx", "end", "fade", "chargeExplosion", "speech", "charge360_", "charge", "dash", "heroDissolutionFX", "lightningBolt", "onion", "onEnd", "smash", "fxLightning", "pause", "fireWallPrepare", "particles", "tailBlood", "discTimeKeeperRadius", "blockedHit", "swap", "worldMapSwap", "heroSonar", "tpSonar", "smokeFx", "emitFlee", "fleeSound", "emitFleeLock") class Cooldown {
    public static var INDEXES: Array<String>;

    public var cdList: Array<CdInst>;
    public var fastCheck: haxe.ds.IntMap<Dynamic>;
    public var baseFps: Float;

    public function new(fps: Float) {
        if (Cooldown.INDEXES == null && haxe.rtti.Meta.getType(Cooldown).indexes != null) {
            var indexes: Array<String> = ([] : Array<String>);
            for (str in (cast haxe.rtti.Meta.getType(Cooldown).indexes : Array<Dynamic>)) {
                indexes.push(Std.string(str));
            }
            Cooldown.INDEXES = indexes;
        }
        this.cdList = new Array();
        this.fastCheck = new haxe.ds.IntMap<Dynamic>();
        this.baseFps = fps;
    }

    public function destroy(): Void {
        this.cdList = null;
        this.fastCheck = null;
    }

    public function _getRatio(k: Int): Float {
        var getCdObject: CdInst = this._getCdObject(k);
        var max: Float = (getCdObject == null ? 0.0 : getCdObject.initial);
        if (max <= 0.0) {
            return 0.0;
        }
        var getCdObject2: CdInst = this._getCdObject(k);
        var frames: Float = (getCdObject2 == null ? 0.0 : getCdObject2.frames);
        return frames / max;
    }

    public inline function _setCd(k: Int, frames: Float, onlyIfLonger: Bool, cb: (Void -> Void)): Void {
        frames = Math.ffloor(frames * 1000.0) / 1000.0;
        var inst: CdInst = _getCdObject(k);
        if (inst != null && frames < inst.frames && onlyIfLonger) {
            return;
        }
        if (frames <= 0.0) {
            if (inst != null) {
                cdList.remove(inst);
                inst.frames = 0.0;
                inst.cb = null;
                fastCheck.remove(inst.k);
            }
        } else {
            fastCheck.set(k, true);
            if (inst != null) {
                inst.frames = frames;
            } else {
                cdList.push(new CdInst(k, frames));
            }
        }
        if (cb != null) {
            if (frames <= 0.0) {
                cb();
            } else {
                var inst2: CdInst = _getCdObject(k);
                if (inst2 == null) {
                    throw 'cannot bind onComplete(${k}): cooldown ${k} isn\'t running';
                }
                inst2.cb = cb;
            }
        }
    }

    extern public inline function _hasSetF(k: Int, frames: Float, onlyIfLonger: Bool): Bool {
        if (this.fastCheck.exists(k)) {
            return true;
        }
        this._setCd(k, frames, onlyIfLonger, null);
        return false;
    }

    extern public inline function _unsetK(k: Int): Void {
        for (cd in this.cdList) {
            if (cd.k == k) {
                this.cdList.remove(cd);
                cd.frames = 0.0;
                cd.cb = null;
                this.fastCheck.remove(cd.k);
                break;
            }
        }
    }

    public function _getCdObject(k: Int): CdInst {
        for (cd in this.cdList) {
            if (cd.k == k) {
                return cd;
            }
        }
        return null;
    }

    public function update(dt: Float): Void {
        var i: Int = 0;
        while (i < this.cdList.length) {
            var cd: CdInst;
            cd = this.cdList[i];
            cd.frames = Math.ffloor((cd.frames - dt) * 1000.0) / 1000.0;
            if (cd.frames <= 0.0) {
                var cb: (Void -> Void) = cd.cb;
                this.cdList.remove(cd);
                cd.frames = 0.0;
                cd.cb = null;
                this.fastCheck.remove(cd.k);
                if (cb != null) {
                    cb();
                }
            } else {
                i++;
            }
        }
    }

    public static inline function inlineL215(v0: Float, v1: Cooldown, v2: Int): Float {
        return v0 - v1._getRatio(v2);
    }
}

@:native("libs._Cooldown.CdInst")
class CdInst {
    public var k: Int;
    public var frames: Float;
    public var initial: Float;
    public var cb: (Void -> Void);

    public function new(k: Int, f: Float) {
        this.k = k;
        this.frames = f;
        this.initial = f;
    }
}

enum __ClosureCtx_24654 {
    Ctx(arg0: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }, arg1: GridSelector);
}

enum __ClosureCtx_23992 {
    Ctx(arg0: ForgeUnderground, arg1: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); });
}

enum __ClosureCtx_23668 {
    Ctx(arg0: { var h: Float; var l: Float; var s: Float; }, arg1: (Void -> Void));
}

enum __ClosureCtx_17685 {
    Ctx(arg0: Int, arg1: Array<Dynamic>, arg2: { var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }; var px: Int; }, arg3: BiomeDisp);
}

enum __ClosureCtx_17690 {
    Ctx(arg0: RandDeck, arg1: h2d.col.Point, arg2: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, arg3: BiomeDisp);
}

