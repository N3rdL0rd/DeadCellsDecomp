// This file has been completely decompiled.
package en.inter;

import cine.kf.KillKingCinem;
import level.LevelMap;
import ui.LightTip;
import cine.kf.RevealedCinem;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Throne extends en.Interactive {
    public static var __eclids: Array<Int> = [7136, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Throne);

    public var fireSpots: Array<tool.CPoint>;
    public var glow: HSprite;
    public var isEndingState: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isEndingState = false;
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 84.0;
        this.radius = 36.0;
        this.onScreenPadding = 200;
        super.initLife(100000.0, null);
        super.set_targetable(!this.kingIsDead());
        super.set_team(this._level.teamMob);
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(26, 99999.0, 0.0, null);
        super.disableAllPhysics();
    }

    public function kingIsDead(): Bool {
        var var2: User;
        var var6: Null<Int>;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.game.user;
        }
        var story2: tool.StoryManager = var2.story;
        if (story2.counters.exists("kingKilled")) {
            var6 = story2.counters.get("kingKilled");
        } else {
            var6 = 0;
        }
        return var6 == 1;
    }

    public function inBossBattle(): Bool {
        var var9: en.mob.boss.KingsHand;
        if (!this._level.game.hasCinematic() && (pr.Level.inlineL41(this._level.entitiesByClass, 50208) : Array<Dynamic>).length > 0) {
            var9 = (pr.Level.inlineL41(this._level.entitiesByClass, 50208) : Array<Dynamic>)[0];
        } else {
            return false;
        }
        if (var9.life > 0) {
            return !var9.destroyed;
        }
        return false;
    }

    public override function initGfx(): Void {
        var var16: User;
        var var58: Null<Int>;
        var var59: Bool;
        var var90: User;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var40: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var128: LibGroup;
        var var44: FrameData;
        super.initGfx();
        super.initSprite(this._level.slib, (this.kingIsDead() ? "trhoneBroken" : "throne"), 0.42, 1.0, Const.DP_ROOM_BACK, null, null, null);
        if (!this.kingIsDead()) {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.game.user;
            }
            var story2: tool.StoryManager = var16.story;
            if (story2.counters.exists("kickedBackByBerserk")) {
                var58 = story2.counters.get("kickedBackByBerserk");
            } else {
                var58 = 0;
            }
            var59 = var58 == 1;
        } else {
            var59 = false;
        }
        if (var59) {
            super.setGlitch(true);
            var tmp: SpriteLib = Assets.lib.get("atlas/king.atlas");
        }
        var var62: Null<Int> = 0;
        var var64: Null<Float> = 0.42;
        var var66: Null<Float> = cast 1;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var64 == null) {
            var64 = 0.0;
        }
        if (var62 == null) {
            var62 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "trhoneBrokenGlow", var62, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var64, Float);
        pivot2.centerFactorY = cast(var66, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_BACK);
        this.glow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.under(this.glow);
        this._level.scroller.under(this.spr);
        if (this._level == null) {
            var90 = null;
        } else {
            var90 = this._level.game.user;
        }
        if (var90.itemMeta.hasUnlockedItem("KingDefault") || this._level.game.isBossRush()) {
            this.isEndingState = true;
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot3 = spr2.pivot;
                    pivot3.centerFactorX = spr2.lib.defaultCenterX;
                    pivot3.centerFactorY = spr2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (spr2.groupName != "throneEmpty") {
                spr2.groupName = "throneEmpty";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var40 = lib3.currentGroup;
                } else {
                    var40 = lib3.groups.get(groupName2);
                }
                spr2.group = var40;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var128 = lib2.currentGroup;
                } else {
                    var128 = lib2.groups.get(groupName3);
                }
                if (var128 == null) {
                    var44 = null;
                } else {
                    var44 = var128.frames[0];
                }
                spr2.frameData = var44;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
        }
    }

    public function setEndingRTCState(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var51: LibGroup;
        var var21: FrameData;
        this.isEndingState = true;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "throneEnding") {
            spr2.groupName = "throneEnding";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        var var9: Array<Dynamic>;
        if (super.canBeHitBy(by) && !this.kingIsDead()) {
            var9 = this.affects[28];
        } else {
            return false;
        }
        return var9.length > 0;
    }

    public function loseShield(): Void {
        var var77: Int;
        Boot.ME.slowMo(1.0, 0.4, true, null);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/king_shield_off.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.fx.throneShieldExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var var52: Null<Float> = 0.4;
        var var54: Null<Float> = 1.5;
        if (var54 == null) {
            var54 = 0.1;
        }
        if (var52 == null) {
            var52 = 0.35;
        }
        this._level.fx.customMask(16427525, cast(var52, Float), 0.04, cast(var54, Float), cast(var54, Float) * 1.5, null);
        this._level.viewport.shakeS(0.5, 0.5, 4.0);
        super.setGlitch(false);
        super.removeAllAffects(28);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (e == null) {
                var77 = this.dir;
            } else {
                var77 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            e.bump(var77 * 0.9, -0.1, null);
            e.setAffectS(8, 1.0, 0.0, null);
            e.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (this.affects[28].length > 0) {
                if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                    a.source.bump(-a.dirSourceToTarget() * 0.3, 0.0, null);
                }
                this._level.fx.globalShieldHit(this, 14436179);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (this.affects[28].length > 0) {
            this.loseShield();
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Tuer", null), null, null);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this.affects[28].length > 0) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Posséder", null), null, null);
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        var var11: Bool;
        if (!this.kingIsDead() && !this.isEndingState) {
            var11 = this._level.game.isTraining() && this._level.map.id != "TrainingDojo";
        } else {
            return false;
        }
        return !var11;
    }

    public override function dispose(): Void {
        super.dispose();
        var glow2: HSprite = this.glow;
        if (glow2 != null && glow2.parent != null) {
            glow2.parent.removeChild(glow2);
        }
        this.glow = null;
        this.fireSpots = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            if (this.affects[28].length <= 0 && !this.kingIsDead() && !this.isEndingState) {
                return !(this._level.game.isTraining() && this._level.map.id != "TrainingDojo");
            }
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this._level.viewport.stopTracking();
        by.cancelVelocities();
        by.cancelMainSkills(null);
        by.interruptHeroSkills();
        super.set_targetable(false);
        new KillKingCinem(() -> this.nextScene(by));
    }

    public override function onActivateHomunculus(hom: en.Homunculus): Void {
        super.onActivateHomunculus(hom);
        new RevealedCinem(() -> {
        var pivot2: SpritePivot;
        var var18: LibGroup;
        var var54: LibGroup;
        var var23: FrameData;
        hom.comeBack();
        this.isEndingState = true;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "throneEmpty") {
            spr2.groupName = "throneEmpty";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var18 = lib3.currentGroup;
            } else {
                var18 = lib3.groups.get(groupName2);
            }
            spr2.group = var18;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var54 = lib2.currentGroup;
            } else {
                var54 = lib2.groups.get(groupName3);
            }
            if (var54 == null) {
                var23 = null;
            } else {
                var23 = var54.frames[0];
            }
            spr2.frameData = var23;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        return;
    });
    }

    public function nextScene(by: en.Hero): Void {
        var var5: User;
        var pivot2: SpritePivot;
        var var23: LibGroup;
        var var66: LibGroup;
        var var27: FrameData;
        var var104: User;
        var var110: User;
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.game.user;
        }
        var5.story.counters.set("kingKilled", 1);
        var spr2: HSprite = this.spr;
        var slib2: SpriteLib = this._level.slib;
        if (slib2 != null) {
            if (slib2.pages == null || slib2.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = slib2;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "trhoneBroken") {
            spr2.groupName = "trhoneBroken";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var23 = lib3.currentGroup;
            } else {
                var23 = lib3.groups.get(groupName2);
            }
            spr2.group = var23;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var66 = lib2.currentGroup;
            } else {
                var66 = lib2.groups.get(groupName3);
            }
            if (var66 == null) {
                var27 = null;
            } else {
                var27 = var66.frames[0];
            }
            spr2.frameData = var27;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        if (this._level == null) {
            var104 = null;
        } else {
            var104 = this._level.game.user;
        }
        var hasPermanentItem2: Bool = var104.itemMeta.hasPermanentItem("HomKey");
        if (!hasPermanentItem2) {
            if (this._level == null) {
                var110 = null;
            } else {
                var110 = this._level.game.user;
            }
            var110.itemMeta.addPermanentItem("HomKey");
        }
        by.visible = false;
        by.setHeadMode(tool.HeadMode.None, 99999.0, null);
        var e: en.Homunculus = new en.Homunculus(this._level, by.cx, by.cy, false, false, null);
        e.init();
        e.hasMoveSounds = false;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (ignoreResist == null) {
            false;
        }
    }

    public override function globalShieldFx(): Void {
    }

    public override function postUpdate(): Void {
        var spr2: HSprite;
        var var65: Float;
        var var74: Float;
        var cd2: tool.Cooldown;
        var var84: Float;
        var var16: Bool;
        var var90: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var106: Bool;
        var fx2: Fx;
        var var111: Float;
        var var123: Float;
        var var28: LevelMap;
        var cd3: tool.Cooldown;
        var var139: Float;
        var var143: Bool;
        var var148: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var168: Bool;
        var xs: Array<Int>;
        var x: Int;
        var cd4: tool.Cooldown;
        var var377: Float;
        var var381: Bool;
        var var386: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var406: Bool;
        var fx3: Fx;
        var var421: Float;
        var var427: Float;
        var var429: LevelMap;
        var infosProps: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
        var wind2: Null<Float>;
        this.hitDistort = 0.0;
        super.postUpdate();
        if (!this.isEndingState) {
            if (this.kingIsDead()) {
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.x -= 24.0;
            }
            this.glow.set_visible(this.kingIsDead());
            var var58: Float = 0.1 * Math.cos(pr.Game.ME.ftime * 0.3 + Math.random() * 0.1 * (Std.random(2) * 2 - 1));
            this.glow.alpha = 0.9 + var58;
            var glow2: HSprite = this.glow;
            glow2.posChanged = true;
            if (this.spr != null) {
                var65 = this.spr.x;
            } else {
                var65 = (this.cx + this.xr) * 24.0;
            }
            glow2.x = var65;
            glow2.posChanged = true;
            if (this.spr != null) {
                var74 = this.spr.y;
            } else {
                var74 = (this.cy + this.yr) * 24.0;
            }
            glow2.y = var74;
            if (this.kingIsDead()) {
                cd2 = this.cd;
                var84 = (this.inBossBattle() ? 1.0 : 0.1) * this.cd.baseFps;
                if (cd2.fastCheck.exists(417333248)) {
                    var16 = true;
                } else {
                    var90 = Math.ffloor(var84 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(417333248);
                    if (get2 == null || var90 >= get2.frames || !false) {
                        if (var90 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var90;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(417333248, var90);
                                cd2.fastCheck.set(417333248, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var16 = false;
                }
                var106 = !var16;
            } else {
                var106 = false;
            }
            if (var106) {
                fx2 = this._level.fx;
                var111 = this.cx + this.xr;
                var123 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                fx2.throneSmoke(var111 * 24.0, var123, cast(var28.infos.props.wind, Float), 790036);
            }
            if (this.affects[28].length > 0) {
                cd3 = this.cd;
                var139 = 0.03 * this.cd.baseFps;
                if (cd3.fastCheck.exists(1176502272)) {
                    var143 = true;
                } else {
                    var148 = Math.ffloor(var139 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(1176502272);
                    if (get3 == null || var148 >= get3.frames || !false) {
                        if (var148 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var148;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1176502272, var148);
                                cd3.fastCheck.set(1176502272, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var143 = false;
                }
                var168 = !var143;
            } else {
                var168 = false;
            }
            if (var168) {
                this._level.fx.throneShield((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 15.0, 50.0, 70.0, 9263335);
            }
            if (this.fireSpots == null && this.kingIsDead()) {
                xs = ([] : Array<Int>);
                xs.push(this.cx + -6);
                xs.push(this.cx + -5);
                xs.push(this.cx + -4);
                xs.push(this.cx + -3);
                xs.push(this.cx + -2);
                xs.push(this.cx + -1);
                xs.push(this.cx);
                xs.push(this.cx + 1);
                xs.push(this.cx + 2);
                xs.push(this.cx + 3);
                xs.push(this.cx + 4);
                xs.push(this.cx + 5);
                xs.push(this.cx + 6);
                this.fireSpots = new Array();
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
            }
            if (this.fireSpots != null) {
                cd4 = this.cd;
                var377 = (this.inBossBattle() ? 0.5 : 0.1) * this.cd.baseFps;
                if (cd4.fastCheck.exists(1178599424)) {
                    var381 = true;
                } else {
                    var386 = Math.ffloor(var377 * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(1178599424);
                    if (get4 == null || var386 >= get4.frames || !false) {
                        if (var386 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var386;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(1178599424, var386);
                                cd4.fastCheck.set(1178599424, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var381 = false;
                }
                var406 = !var381;
            } else {
                var406 = false;
            }
            if (var406) {
                for (pt in this.fireSpots) {
                    fx3 = this._level.fx;
                    var421 = (pt.cx + 0.5) * 24.0;
                    var427 = (pt.cy + 0.5) * 24.0;
                    if (this._level == null) {
                        var429 = null;
                    } else {
                        var429 = this._level.map;
                    }
                    infosProps = var429.infos.props;
                    wind2 = infosProps.wind;
                    fx3.throneMinorSmoke(var421, var427, cast(infosProps.wind, Float), 790036);
                    this._level.fx.aoeFire((pt.cx + 0.5) * 24.0, (pt.cy + 1) * 24, false);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Throne.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Throne.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isEndingState ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isEndingState");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Throne.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isEndingState = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isEndingState = input2.get(inPos2) != 0;
    }
}
