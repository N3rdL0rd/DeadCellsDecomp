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
            var var16: Array<String> = ([] : Array<String>);
            for (str in (cast haxe.rtti.Meta.getType(Cooldown).indexes : Array<Dynamic>)) {
                var16.push(Std.string(str));
            }
            Cooldown.INDEXES = var16;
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
        var var2: CdInst = this._getCdObject(k);
        var max: Float = (var2 == null ? 0.0 : var2.initial);
        if (max <= 0.0) {
            return 0.0;
        }
        var var4: CdInst = this._getCdObject(k);
        var var7: Float = (var4 == null ? 0.0 : var4.frames);
        return var7 / max;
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




enum __ClosureCtx_20564 {
    Ctx(arg0: Array<Float>, arg1: HSprite, arg2: Float, arg3: Float, arg4: DlcPTitleScreenBg);
}

enum __ClosureCtx_8229 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float, arg3: Int);
}


enum __ClosureCtx_7278 {
    Ctx(arg0: Float, arg1: DiscoverPurpleBridge);
}





enum __ClosureCtx_6581 {
    Ctx(arg0: en.Hero, arg1: GotoClockTower);
}





enum __ClosureCtx_6498 {
    Ctx(arg0: SpawnTheBeast, arg1: FakeKillDooku);
}




enum __ClosureCtx_6751 {
    Ctx(arg0: en.Hero, arg1: MajorItemFound);
}


enum __ClosureCtx_6266 {
    Ctx(arg0: Text, arg1: EnterDualBehemoth);
}

enum __ClosureCtx_6270 {
    Ctx(arg0: pr.Game, arg1: Text);
}







enum __ClosureCtx_7351 {
    Ctx(arg0: (Void -> Void), arg1: RevealedCinem);
}




enum __ClosureCtx_6297 {
    Ctx(arg0: en.inter.Lustre, arg1: Array<Dynamic>, arg2: EnterLighthouse);
}

enum __ClosureCtx_6303 {
    Ctx(arg0: Text, arg1: EnterLighthouse);
}


enum __ClosureCtx_20547 {
    Ctx(arg0: ((Int, Float, Float, Int, Float, Float, Bool) -> Void), arg1: Float, arg2: Float, arg3: Float);
}

enum __ClosureCtx_20550 {
    Ctx(arg0: ((Int, Float, Float, Int, Float, Float, Bool) -> Void), arg1: Float, arg2: Float, arg3: Int, arg4: Float);
}

enum __ClosureCtx_20553 {
    Ctx(arg0: Array<Float>, arg1: HSprite, arg2: Float, arg3: Float, arg4: ClassicTitleScreenBg);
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




enum __ClosureCtx_24049 {
    Ctx(arg0: tool.InventItem, arg1: Icon, arg2: Skill, arg3: Tween, arg4: HUD);
}

enum __ClosureCtx_24051 {
    Ctx(arg0: tool.InventItem, arg1: Icon, arg2: Skill, arg3: HUD);
}




enum __ClosureCtx_18513 {
    Ctx(arg0: Int, arg1: Int, arg2: Array<Int>, arg3: Array<Int>, arg4: Distillery);
}

enum __ClosureCtx_18515 {
    Ctx(arg0: ((h2d.SpriteBatch, h2d.SpriteBatch, Float, Float, Float, Float) -> Void), arg1: h2d.SpriteBatch, arg2: h2d.SpriteBatch, arg3: Float, arg4: Float, arg5: Float, arg6: Float);
}

enum __ClosureCtx_18525 {
    Ctx(arg0: Rectangle, arg1: hxd.Perlin, arg2: Float, arg3: Distillery);
}

enum __ClosureCtx_18527 {
    Ctx(arg0: Distillery, arg1: Float, arg2: Array<Int>);
}

enum __ClosureCtx_18536 {
    Ctx(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Distillery);
}

enum __ClosureCtx_9109 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float);
}





enum __ClosureCtx_24168 {
    Ctx(arg0: Options, arg1: Array<Dynamic>);
}

enum __ClosureCtx_24180 {
    Ctx(arg0: h2d.Flow, arg1: Options);
}

enum __ClosureCtx_24182 {
    Ctx(arg0: Options, arg1: OptionWidget);
}



enum __ClosureCtx_23768 {
    Ctx(arg0: (Void -> Void), arg1: Confirmation);
}


enum __ClosureCtx_18919 {
    Ctx(arg0: ParallaxGroup, arg1: Array<Dynamic>, arg2: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, arg3: SwampHeart);
}






enum __ClosureCtx_24504 {
    Ctx(arg0: Float, arg1: Float, arg2: Int, arg3: Bool, arg4: Array<Dynamic>, arg5: HSpriteBE, arg6: HSpriteBE, arg7: Float, arg8: LifeBar);
}





enum __ClosureCtx_18936 {
    Ctx(arg0: h2d.Bitmap, arg1: Array<Float>, arg2: TopClockTower);
}







enum __ClosureCtx_6565 {
    Ctx(arg0: en.Hero, arg1: Float, arg2: GiantDeath4);
}



enum __ClosureCtx_24240 {
    Ctx(arg0: ReplaceItem, arg1: HSprite, arg2: HSprite);
}

enum __ClosureCtx_24242 {
    Ctx(arg0: HSprite, arg1: HSprite);
}


enum __ClosureCtx_24652 {
    Ctx(arg0: h2d.Object<Dynamic>, arg1: GridSelector);
}

enum __ClosureCtx_24654 {
    Ctx(arg0: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }, arg1: GridSelector);
}

enum __ClosureCtx_24660 {
    Ctx(arg0: Array<Int>, arg1: Bool, arg2: Array<Int>, arg3: Array<Int>, arg4: GridSelector);
}



enum __ClosureCtx_23992 {
    Ctx(arg0: ForgeUnderground, arg1: { var canBeUsed: (Void -> Bool); var cb: (Void -> Void); var f: FlowBox; var isDisabled: Bool; var onSelect: (Void -> Void); });
}


enum __ClosureCtx_24252 {
    Ctx(arg0: ReplaceItemWithDual, arg1: HSprite, arg2: HSprite);
}




enum __ClosureCtx_18895 {
    Ctx(arg0: ParallaxGroup, arg1: Array<Dynamic>, arg2: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, arg3: Swamp);
}




enum __ClosureCtx_23611 {
    Ctx(arg0: ((Int, ?Null<Bool>) -> Void), arg1: Int);
}

enum __ClosureCtx_23645 {
    Ctx(arg0: OptionWidget, arg1: Int, arg2: Array<Dynamic>, arg3: OptionsBase);
}

enum __ClosureCtx_23660 {
    Ctx(arg0: Float, arg1: Float, arg2: Int, arg3: Array<Float>, arg4: OptionWidget, arg5: UIBox, arg6: (Void -> Void), arg7: OptionsBase, arg8: Array<Dynamic>);
}

enum __ClosureCtx_23662 {
    Ctx(arg0: Float, arg1: Float, arg2: Int, arg3: Array<Float>, arg4: UIBox, arg5: (Void -> Void), arg6: Array<Dynamic>);
}

enum __ClosureCtx_23668 {
    Ctx(arg0: { var h: Float; var l: Float; var s: Float; }, arg1: (Void -> Void));
}

enum __ClosureCtx_23679 {
    Ctx(arg0: Int, arg1: Array<Int>, arg2: OptionsBase, arg3: (Void -> Void));
}

enum __ClosureCtx_23683 {
    Ctx(arg0: h2d.Flow, arg1: h2d.Flow, arg2: OptionsBase, arg3: (Void -> Void), arg4: ((Bool) -> Void));
}


enum __ClosureCtx_17604 {
    Ctx(arg0: String, arg1: Array<Dynamic>, arg2: BiomeDisp);
}

enum __ClosureCtx_17670 {
    Ctx(arg0: Int, arg1: Int, arg2: Int, arg3: Array<Dynamic>, arg4: Array<Dynamic>, arg5: HSprite, arg6: HSprite, arg7: HSprite, arg8: Array<Dynamic>, arg9: Array<Dynamic>, arg10: Int, arg11: Int, arg12: Int, arg13: PointLight, arg14: Float, arg15: Float, arg16: Array<Float>, arg17: Array<Float>, arg18: Array<Dynamic>, arg19: BiomeDisp);
}

enum __ClosureCtx_17676 {
    Ctx(arg0: Int, arg1: Int, arg2: Int, arg3: BiomeDisp, arg4: HSprite, arg5: PointLight, arg6: PointLight, arg7: HSprite, arg8: HSprite, arg9: Array<Dynamic>, arg10: Array<Float>, arg11: Array<Float>, arg12: Float, arg13: Array<Dynamic>, arg14: Array<Dynamic>);
}

enum __ClosureCtx_17678 {
    Ctx(arg0: Array<Dynamic>, arg1: HSprite);
}

enum __ClosureCtx_17685 {
    Ctx(arg0: Int, arg1: Array<Dynamic>, arg2: { var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }; var px: Int; }, arg3: BiomeDisp);
}

enum __ClosureCtx_17690 {
    Ctx(arg0: RandDeck, arg1: h2d.col.Point, arg2: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, arg3: BiomeDisp);
}


enum __ClosureCtx_23812 {
    Ctx(arg0: CustomGame, arg1: Int);
}

enum __ClosureCtx_23816 {
    Ctx(arg0: CustomGame, arg1: GameplayMod);
}

enum __ClosureCtx_23828 {
    Ctx(arg0: CGPreset, arg1: Null<Int>, arg2: CustomGame);
}

enum __ClosureCtx_23835 {
    Ctx(arg0: Int, arg1: ((Int) -> Void), arg2: CGWidget, arg3: Array<Int>, arg4: Array<Dynamic>, arg5: h2d.Bitmap, arg6: CustomGame);
}

enum __ClosureCtx_23843 {
    Ctx(arg0: CGWidget, arg1: HSprite);
}

enum __ClosureCtx_23859 {
    Ctx(arg0: Int, arg1: Int, arg2: Int, arg3: Array<Int>, arg4: (Void -> Void), arg5: Array<Dynamic>);
}

enum __ClosureCtx_23870 {
    Ctx(arg0: String, arg1: Bool, arg2: h2d.Drawable, arg3: CustomGame);
}

enum __ClosureCtx_23873 {
    Ctx(arg0: CGWidget, arg1: Array<Dynamic>, arg2: Array<Int>, arg3: h2d.TileGroup.ScaleGrid, arg4: HSprite, arg5: HSprite, arg6: Text, arg7: CustomGame);
}



enum __ClosureCtx_6398 {
    Ctx(arg0: EnterTimeKeeperRoomFirst, arg1: en.inter.door.BossDoor);
}

enum __ClosureCtx_6409 {
    Ctx(arg0: pr.Game, arg1: EnterTimeKeeperRoomFirst);
}


enum __ClosureCtx_24360 {
    Ctx(arg0: Bool, arg1: Bool, arg2: Bool, arg3: TierSelect);
}


enum __ClosureCtx_6078 {
    Ctx(arg0: en.Hero, arg1: EDBR_Any);
}

enum __ClosureCtx_6081 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Any);
}

enum __ClosureCtx_6088 {
    Ctx(arg0: Text, arg1: EDBR_Any);
}



enum __ClosureCtx_5987 {
    Ctx(arg0: User, arg1: String);
}

enum __ClosureCtx_5995 {
    Ctx(arg0: Section, arg1: Credits);
}




enum __ClosureCtx_6099 {
    Ctx(arg0: en.Hero, arg1: EDBR_BossRush);
}

enum __ClosureCtx_6101 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_BossRush);
}

enum __ClosureCtx_6103 {
    Ctx(arg0: Text, arg1: EDBR_BossRush);
}


enum __ClosureCtx_6113 {
    Ctx(arg0: en.Hero, arg1: EDBR_Richter);
}

enum __ClosureCtx_6115 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Richter);
}

enum __ClosureCtx_6117 {
    Ctx(arg0: Text, arg1: EDBR_Richter);
}


enum __ClosureCtx_24281 {
    Ctx(arg0: SaveChoice, arg1: h2d.Interactive, arg2: SaveWindow);
}


enum __ClosureCtx_6128 {
    Ctx(arg0: en.Hero, arg1: EDBR_Simon);
}

enum __ClosureCtx_6130 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Simon);
}

enum __ClosureCtx_6132 {
    Ctx(arg0: Text, arg1: EDBR_Simon);
}


enum __ClosureCtx_6143 {
    Ctx(arg0: en.Hero, arg1: EDBR_Trevor);
}

enum __ClosureCtx_6145 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Trevor);
}

enum __ClosureCtx_6147 {
    Ctx(arg0: Text, arg1: EDBR_Trevor);
}


enum __ClosureCtx_6158 {
    Ctx(arg0: en.Hero, arg1: EDBR_Dooku);
}

enum __ClosureCtx_6160 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Dooku);
}

enum __ClosureCtx_6162 {
    Ctx(arg0: Text, arg1: EDBR_Dooku);
}


enum __ClosureCtx_6173 {
    Ctx(arg0: en.Hero, arg1: EDBR_Adele);
}

enum __ClosureCtx_6175 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Adele);
}

enum __ClosureCtx_6177 {
    Ctx(arg0: Text, arg1: EDBR_Adele);
}


enum __ClosureCtx_6188 {
    Ctx(arg0: en.Hero, arg1: EDBR_HauntedArmor);
}

enum __ClosureCtx_6190 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_HauntedArmor);
}

enum __ClosureCtx_6192 {
    Ctx(arg0: Text, arg1: EDBR_HauntedArmor);
}


enum __ClosureCtx_6203 {
    Ctx(arg0: en.Hero, arg1: EDBR_Hector);
}

enum __ClosureCtx_6205 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Hector);
}

enum __ClosureCtx_6207 {
    Ctx(arg0: Text, arg1: EDBR_Hector);
}


enum __ClosureCtx_6218 {
    Ctx(arg0: en.Hero, arg1: EDBR_Alucard);
}

enum __ClosureCtx_6220 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Alucard);
}

enum __ClosureCtx_6222 {
    Ctx(arg0: Text, arg1: EDBR_Alucard);
}


enum __ClosureCtx_6233 {
    Ctx(arg0: en.Hero, arg1: EDBR_Sypha);
}

enum __ClosureCtx_6235 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Sypha);
}

enum __ClosureCtx_6237 {
    Ctx(arg0: Text, arg1: EDBR_Sypha);
}


enum __ClosureCtx_6248 {
    Ctx(arg0: en.Hero, arg1: EDBR_Maria);
}

enum __ClosureCtx_6250 {
    Ctx(arg0: en.FakeDooku, arg1: EDBR_Maria);
}

enum __ClosureCtx_6252 {
    Ctx(arg0: Text, arg1: EDBR_Maria);
}

