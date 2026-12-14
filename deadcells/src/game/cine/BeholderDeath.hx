// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class BeholderDeath extends GameCinematic {
    public var b: en.mob.boss.Beholder;
    public var explode: Bool;
    public var ghostA: Bool;
    public var ghostB: Bool;
    public var ghostC: Bool;
    public var multGhost: Float;

    public function new(b: en.mob.boss.Beholder) {
        var var13: (Void -> Float);
        var var15: ((Float) -> Void);
        this.multGhost = 0.01;
        this.ghostC = false;
        this.ghostB = false;
        this.ghostA = false;
        this.explode = false;
        super();
        this.b = b;
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        var tw3: Tweenie = curLevelViewport2.tw;
        var var12: (Void -> Dynamic) = () -> curLevelViewport2.zoom;
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = () -> cast(var12(), Float);
        }
        var var14: ((Dynamic) -> Void) = (var1) -> curLevelViewport2.set_zoom(cast(var1, Float));
        var15 = var14;
        tw3.create_(var13, var15, null, 1.0, null, 500.0).update(curLevelViewport2.updateSizes);
        pr.Game.ME.curLevel.viewport.track(b, null);
        Boot.ME.slowMo(0.8, 0.3, true, false);
        b._level.scroller.decalAlpha = 0.15;
        this.cm.__beginNewQueue();
        this.cm.__add(__anon_10024, 1000, null);
        this.cm.__add(() -> this.eyeRolling(0), 0, null);
        this.cm.__add(__anon_10026, 150, null);
        this.cm.__add(() -> this.eyeRolling(1), 0, null);
        this.cm.__add(__anon_10028, 150, null);
        this.cm.__add(() -> this.eyeRolling(2), 0, null);
        this.cm.__add(__anon_10030, 150, null);
        this.cm.__add(() -> this.eyeRolling(3), 0, null);
        this.cm.__add(__anon_10032, 150, null);
        this.cm.__add(() -> this.eyeRolling(4), 0, null);
        this.cm.__add(__anon_10034, 150, null);
        this.cm.__add(__anon_10035, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_flashdeath.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> this.ghostA = true, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.2), 0, null);
        this.cm.__add(() -> this.eyeRolling(0), 0, null);
        this.cm.__add(__anon_10040, 100, null);
        this.cm.__add(() -> this.eyeRolling(1), 0, null);
        this.cm.__add(__anon_10042, 100, null);
        this.cm.__add(() -> this.eyeRolling(2), 0, null);
        this.cm.__add(__anon_10044, 100, null);
        this.cm.__add(() -> this.eyeRolling(3), 0, null);
        this.cm.__add(__anon_10046, 100, null);
        this.cm.__add(() -> this.eyeRolling(4), 0, null);
        this.cm.__add(__anon_10048, 100, null);
        this.cm.__add(() -> this.eyeRolling(5), 0, null);
        this.cm.__add(__anon_10050, 100, null);
        this.cm.__add(() -> this.eyeRolling(6), 0, null);
        this.cm.__add(__anon_10052, 100, null);
        this.cm.__add(() -> this.eyeRolling(7), 0, null);
        this.cm.__add(__anon_10054, 100, null);
        this.cm.__add(() -> this.eyeRolling(8), 0, null);
        this.cm.__add(__anon_10056, 100, null);
        this.cm.__add(() -> this.eyeRolling(9), 0, null);
        this.cm.__add(__anon_10058, 100, null);
        this.cm.__add(__anon_10059, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_flashdeath.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> this.ghostB = true, 0, null);
        this.cm.__add(() -> this.multGhost = 0.02, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.9, 0.2), 0, null);
        for (i in 0...15) {
            this.cm.__add(() -> this.eyeRolling(i), 0, null);
            this.cm.__add(__anon_10065, 50, null);
        }
        this.cm.__add(__anon_10066, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_flashdeath.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> this.ghostC = true, 0, null);
        this.cm.__add(() -> this.multGhost = 0.05, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.2, 0.2), 0, null);
        for (i1 in 0...25) {
            this.cm.__add(() -> this.eyeRolling(i1), 0, null);
            this.cm.__add(__anon_10072, 30, null);
        }
        this.cm.__add(() -> this.bodyExplosion(), 0, null);
        this.cm.__add(__anon_10074, 50, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.customMask(16777215, 1.0, 0.15, 0.1, 0.5, null), 0, null);
        this.cm.__add(__anon_10076, 200, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(() -> this.bodyPartExplosion(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.5, 2.0, 2.0), 0, null);
        this.cm.__add(__anon_10080, 200, null);
        this.cm.__add(() -> b.kill(), 0, null);
        this.cm.__add(() -> b._level.scroller.decalAlpha = 0.0, 0, null);
        this.cm.__add(__anon_10083, 2000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null), 0, null);
        this.cm.__add(__anon_10085, 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onSkip = () -> {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        if (!b.destroyed) {
            b.kill();
        }
        this.bodyExplosion();
        this.bodyPartExplosion();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var13: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = (__anon_6276).bind(var13);
        }
        var var15: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        if (var15 == null) {
            var16 = null;
        } else {
            var16 = (__anon_6278).bind(var15, _);
        }
        tw2.create_(var14, var16, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        this.destroyed = true;
        return;
    };
    }

    public function eyeRolling(i: Int): Void {
        var pivot2: SpritePivot;
        var var55: LibGroup;
        var var57: LibGroup;
        var var60: FrameData;
        var bEye: HSprite = this.b.eye;
        var var7: Int = i % 3;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                bEye.groupName = null;
                bEye.group = null;
                bEye.frameData = null;
            }
            if (bEye.allocated && bEye.lib != null) {
                bEye.lib.removeChild(bEye);
            }
            bEye.lib = null;
            if (bEye.allocated) {
                bEye.lib.addChild(bEye);
            }
            if (bEye.pivot.isUndefined) {
                pivot2 = bEye.pivot;
                pivot2.centerFactorX = bEye.lib.defaultCenterX;
                pivot2.centerFactorY = bEye.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (null != null && bEye.groupName != null) {
            bEye.groupName = null;
        }
        if (!bEye.destroyed && bEye.lib != null && bEye.groupName != null) {
            var lib3: SpriteLib = bEye.lib;
            var groupName2: String = bEye.groupName;
            if (groupName2 == null) {
                var55 = lib3.currentGroup;
            } else {
                var55 = lib3.groups.get(groupName2);
            }
            bEye.group = var55;
            var lib2: SpriteLib = bEye.lib;
            var groupName3: String = bEye.groupName;
            if (groupName3 == null) {
                var57 = lib2.currentGroup;
            } else {
                var57 = lib2.groups.get(groupName3);
            }
            if (var57 == null) {
                var60 = null;
            } else {
                var60 = var57.frames[var7];
            }
            bEye.frameData = var60;
            if (bEye.frameData == null) {
                throw 'Unknown frame: ${bEye.groupName}($var7)';
            }
            if (bEye.rawTile == null) {
                bEye.rawTile = bEye.lib.pages[bEye.frameData.page].clone();
            } else {
                bEye.rawTile.setTexture(bEye.lib.pages[bEye.frameData.page].innerTex);
            }
            if (bEye.lastPage != bEye.frameData.page && bEye.onPageChange != null) {
                bEye.onPageChange();
            }
            bEye.lastPage = bEye.frameData.page;
            bEye.setFrame(var7);
        } else {
            bEye.setEmptyTexture();
        }
        var ang: Float = Math.random() * 6.28;
        var bEye2: HSprite = this.b.eye;
        var var99: Float = Math.cos(ang) * 10.0;
        var var101: Float = Math.sin(ang) * 10.0;
        bEye2.posChanged = true;
        bEye2.x = var99;
        bEye2.posChanged = true;
        bEye2.y = var101;
    }

    public function bodyExplosion(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        var var38: (Void -> Float);
        var var40: ((Float) -> Void);
        var var49: (Void -> Float);
        var var51: ((Float) -> Void);
        var var60: (Void -> Float);
        var var62: ((Float) -> Void);
        var var71: (Void -> Float);
        var var73: ((Float) -> Void);
        var var82: (Void -> Float);
        var var84: ((Float) -> Void);
        var var93: (Void -> Float);
        var var95: ((Float) -> Void);
        var var104: (Void -> Float);
        var var106: ((Float) -> Void);
        this.b.canBreath = false;
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = function(): Dynamic {
        var arg0B: en.mob.boss.Beholder = this.b;
        return (arg0B.sprScaleX + arg0B.sprScaleY) * 0.5;
    };
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0B: en.mob.boss.Beholder = this.b;
        arg0B.sprScaleX = arg0B.sprScaleY = cast(_setV, Float);
    };
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, null, 2.0, TType.TBurnOut, 200.0);
        var tw3: Tweenie = this.tw;
        var var26: (Void -> Dynamic) = () -> this.b.cont.scaleX;
        if (var26 == null) {
            var27 = null;
        } else {
            var27 = () -> cast(var26(), Float);
        }
        var var28: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bCont: h2d.Layers = this.b.cont;
        bCont.posChanged = true;
        bCont.scaleX = cast(_setV, Float);
    };
        var29 = var28;
        _tween = tw3.create_(var27, var29, null, 2.5, TType.TBurnOut, 200.0);
        var tw4: Tweenie = this.tw;
        var var37: (Void -> Dynamic) = () -> this.b.cont.scaleY;
        if (var37 == null) {
            var38 = null;
        } else {
            var38 = () -> cast(var37(), Float);
        }
        var var39: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bCont: h2d.Layers = this.b.cont;
        bCont.posChanged = true;
        bCont.scaleY = cast(_setV, Float);
    };
        var40 = var39;
        _tween = tw4.create_(var38, var40, null, 2.5, TType.TBurnOut, 200.0);
        var tw5: Tweenie = this.tw;
        var var48: (Void -> Dynamic) = () -> this.b.contEye.x;
        if (var48 == null) {
            var49 = null;
        } else {
            var49 = () -> cast(var48(), Float);
        }
        var var50: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bContEye: h2d.Object<Dynamic> = this.b.contEye;
        bContEye.posChanged = true;
        bContEye.x = cast(_setV, Float);
    };
        var51 = var50;
        _tween = tw5.create_(var49, var51, null, 20.0, TType.TBurnOut, 200.0);
        var tw6: Tweenie = this.tw;
        var var59: (Void -> Dynamic) = () -> this.b.contEye.y;
        if (var59 == null) {
            var60 = null;
        } else {
            var60 = () -> cast(var59(), Float);
        }
        var var61: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bContEye: h2d.Object<Dynamic> = this.b.contEye;
        bContEye.posChanged = true;
        bContEye.y = cast(_setV, Float);
    };
        var62 = var61;
        _tween = tw6.create_(var60, var62, null, -20.0, TType.TBurnOut, 200.0);
        var tw7: Tweenie = this.tw;
        var var70: (Void -> Dynamic) = () -> this.b.eye.x;
        if (var70 == null) {
            var71 = null;
        } else {
            var71 = () -> cast(var70(), Float);
        }
        var var72: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bEye: HSprite = this.b.eye;
        bEye.posChanged = true;
        bEye.x = cast(_setV, Float);
    };
        var73 = var72;
        _tween = tw7.create_(var71, var73, null, 10.0, TType.TBurnOut, 200.0);
        var tw8: Tweenie = this.tw;
        var var81: (Void -> Dynamic) = () -> this.b.eye.y;
        if (var81 == null) {
            var82 = null;
        } else {
            var82 = () -> cast(var81(), Float);
        }
        var var83: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bEye: HSprite = this.b.eye;
        bEye.posChanged = true;
        bEye.y = cast(_setV, Float);
    };
        var84 = var83;
        _tween = tw8.create_(var82, var84, null, -10.0, TType.TBurnOut, 200.0);
        var tw9: Tweenie = this.tw;
        var var92: (Void -> Dynamic) = () -> this.b.contMandible.scaleX;
        if (var92 == null) {
            var93 = null;
        } else {
            var93 = () -> cast(var92(), Float);
        }
        var var94: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bContMandible: h2d.Layers = this.b.contMandible;
        bContMandible.posChanged = true;
        bContMandible.scaleX = cast(_setV, Float);
    };
        var95 = var94;
        _tween = tw9.create_(var93, var95, null, 2.0, TType.TBurnOut, 200.0);
        var tw10: Tweenie = this.tw;
        var var103: (Void -> Dynamic) = () -> this.b.contMandible.scaleY;
        if (var103 == null) {
            var104 = null;
        } else {
            var104 = () -> cast(var103(), Float);
        }
        var var105: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var bContMandible: h2d.Layers = this.b.contMandible;
        bContMandible.posChanged = true;
        bContMandible.scaleY = cast(_setV, Float);
    };
        var106 = var105;
        _tween = tw10.create_(var104, var106, null, 2.0, TType.TBurnOut, 200.0);
        this.b.hei = this.b.radius * 2.0;
        Splatter.explosion(this.b);
        this.explode = true;
    }

    public function bodyPartExplosion(): Void {
        var i: Int = 0;
        while (i < 50) {
            i++;
            var var4: pr.Level = this.b._level;
            var b4: en.mob.boss.Beholder = this.b;
            var cx3: Int = b4.cx;
            var cx2: Float = b4.cx;
            var xr2: Float = b4.xr;
            var var34: Float = cx2 + b4.xr;
            var b2: en.mob.boss.Beholder = this.b;
            var cy2: Int = b2.cy;
            var cy3: Float = b2.cy;
            var yr2: Float = b2.yr;
            var var39: Float = cy3 + b2.yr;
            var hei2: Float = b2.hei;
            var var43: Float = b2.hei * 0.5;
            var bReceivedAffixes: Array<Dynamic> = this.b.receivedAffixes;
            var b5: en.mob.boss.Beholder = this.b;
            if (b5._infos == null) {
                b5._infos = Data.mob.byId.get(b5.type);
            }
            var var47: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = b5._infos;
            var flesh12: Null<Int> = b5._infos.flesh1;
            var b3: en.mob.boss.Beholder = this.b;
            if (b3._infos == null) {
                b3._infos = Data.mob.byId.get(b3.type);
            }
            var var23: hl.NativeArray<Null<Int>> = new hl.NativeArray<Null<Int>>(2);
            var23[0] = flesh12;
            var var57: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = b3._infos;
            var23[1] = b3._infos.flesh2;
            var var22: Array<Null<Int>> = cast hl.types.ArrayObj.alloc(var23);
            var var61: Null<Int> = var22[Std.random(2)];
            var bodyPart: en.BodyPart = new en.BodyPart(var4, var34 * 24.0, var39 * 24.0 - var43, cast bReceivedAffixes, cast(var61, Int), 7278867, false, true, null, null);
            bodyPart.init();
            bodyPart.bump(Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 2.0 * (Std.random(2) * 2 - 1), null);
            var random2: Float = Math.random();
            bodyPart.sprScaleX = bodyPart.sprScaleY = 1.0 + random2;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.b._level.scroller.decalAlpha = 0.0;
    }

    public override function update(): Void {
        super.update();
        if (this.ghostA) {
            var var11: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalA.x = var11 * this.multGhost;
        }
        if (this.ghostB) {
            var var14: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalB.x = var14 * -this.multGhost;
            var var23: Float = Math.sin(this.ftime);
            this.b._level.scroller.decalB.y = var23 * -this.multGhost;
        }
        if (this.ghostC) {
            var var32: Float = Math.cos(this.ftime);
            this.b._level.scroller.decalC.x = var32 * this.multGhost;
            var var40: Float = Math.sin(this.ftime);
            this.b._level.scroller.decalC.y = var40 * this.multGhost;
        }
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_10024(): Void {
    }

    public static function __anon_10026(): Void {
    }

    public static function __anon_10028(): Void {
    }

    public static function __anon_10030(): Void {
    }

    public static function __anon_10032(): Void {
    }

    public static function __anon_10034(): Void {
    }

    public static function __anon_10035(): Void {
        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_10040(): Void {
    }

    public static function __anon_10042(): Void {
    }

    public static function __anon_10044(): Void {
    }

    public static function __anon_10046(): Void {
    }

    public static function __anon_10048(): Void {
    }

    public static function __anon_10050(): Void {
    }

    public static function __anon_10052(): Void {
    }

    public static function __anon_10054(): Void {
    }

    public static function __anon_10056(): Void {
    }

    public static function __anon_10058(): Void {
    }

    public static function __anon_10059(): Void {
        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_10065(): Void {
    }

    public static function __anon_10066(): Void {
        var var1: Null<Float> = 0.5;
        var var3: Null<Float> = 0.05;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16777215, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    }

    public static function __anon_10072(): Void {
    }

    public static function __anon_10074(): Void {
    }

    public static function __anon_10076(): Void {
    }

    public static function __anon_10080(): Void {
    }

    public static function __anon_10083(): Void {
    }

    public static function __anon_10085(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    }
}
