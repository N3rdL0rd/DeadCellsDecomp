// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

enum __ClosureCtx_23366 {
    Ctx(arg0: en.Bullet, arg1: tool.weap.bow.FrostBow);
}

class FrostBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function doTail(b: en.Bullet): Void {
        if (this.destroyed) {
            return;
        }
        this.owner._level.fx.tailFrost(b, 8747717);
        var bSpr: HSprite = b.spr;
        bSpr.posChanged = true;
        bSpr.scaleY *= -1.0;
    }

    public override function shoot(bulletsOut: Array<Dynamic>): Void {
        var pivot2: SpritePivot;
        var var31: LibGroup;
        var var94: LibGroup;
        var var36: FrameData;
        super.shoot(cast bulletsOut);
        var c: Int = 8747717;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var var61: Null<Float> = 1.2;
        if (var61 == null) {
            var61 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var61, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(c, 0.3, cast 1);
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "ballArrow") {
            bSpr.groupName = "ballArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var31 = lib3.currentGroup;
            } else {
                var31 = lib3.groups.get(groupName2);
            }
            bSpr.group = var31;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var94 = lib2.currentGroup;
            } else {
                var94 = lib2.groups.get(groupName3);
            }
            if (var94 == null) {
                var36 = null;
            } else {
                var36 = var94.frames[0];
            }
            bSpr.frameData = var36;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        b.sprScaleY = 0.4;
        var sprColor: h3d.Vector = b.spr.color;
        var var134: Null<Float> = 1.0;
        if (var134 == null) {
            var134 = 1.0;
        }
        var var142: Int = Std.int(cast(var134, Float) * 255.0) << 24 | c;
        sprColor.x = (var142 >> 16 & 255) / 255.0;
        sprColor.y = (var142 >> 8 & 255) / 255.0;
        sprColor.z = (var142 & 255) / 255.0;
        sprColor.w = (var142 >>> 24) / 255.0;
        b.spr.blendMode = h2d.BlendMode.Add;
        var var170: Null<Float> = cast 2;
        if (var170 == null) {
            var170 = 1.0;
        }
        b.removeAllLights(true);
        var var177: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(c, 1.2 * cast(var170, Float), 5.0 * var177, 0.35);
        b.onBulletHit = (__lam0: Entity, __lam1: tool.atk.AttackData) -> __anon_36324(__ClosureCtx_23366.Ctx(b, this), __lam0, __lam1);
        b.onBlock = (__lam0: Bool) -> __anon_36326(__ClosureCtx_23366.Ctx(b, this), __lam0);
        b.doExtraTail = () -> this.doTail(b);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }

    public static function __anon_36324(b: __ClosureCtx_23366, this_: Entity, e: tool.atk.AttackData): Void {
        var ee: tool.Team.TeamIterator;
        var var144: tool.Team;
        var ee1: Entity;
        var var149: Float;
        var var151: Float;
        var var153: en.Bullet;
        var cx2: Int;
        var cx3: Float;
        var var156: en.Bullet;
        var xr2: Float;
        var var157: Float;
        var ee1Cx: Int;
        var ee1Cx2: Float;
        var ee1Xr: Float;
        var var161: Float;
        var var162: en.Bullet;
        var cy2: Int;
        var cy3: Float;
        var var165: en.Bullet;
        var yr2: Float;
        var var167: Float;
        var var168: en.Bullet;
        var hei2: Float;
        var var170: Float;
        var ee1Cy: Int;
        var ee1Cy2: Float;
        var ee1Yr: Float;
        var var174: Float;
        var ee1Hei: Float;
        var var177: Float;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var32: Bool;
        var var27: Entity;
        var var38: Bool;
        var var37: LevelMap;
        var ee1Cx3: Int;
        var ee1Cy3: Int;
        var wid2: Int;
        var var208: en.Bullet;
        var ee1Cx4: Int;
        var var211: Int;
        var ee1Cy4: Int;
        var sightCheckCase2: Bool;
        var var213: en.Bullet;
        var ee1Cx5: Int;
        var var216: Int;
        var ee1Cy5: Int;
        var var221: Bool;
        var var222: Bool;
        var var223: en.Bullet;
        var cx4: Int;
        var cx5: Float;
        var var226: en.Bullet;
        var xr3: Float;
        var var233: Int;
        var var234: en.Bullet;
        var cy4: Int;
        var cy5: Float;
        var var237: en.Bullet;
        var yr3: Float;
        var var241: Float;
        var var242: en.Bullet;
        var hei3: Float;
        var var249: Int;
        var ee1Cx6: Int;
        var ee1Cx7: Float;
        var ee1Xr2: Float;
        var var258: Int;
        var ee1Cy6: Int;
        var ee1Cy7: Float;
        var ee1Yr2: Float;
        var var264: Float;
        var ee1Hei2: Float;
        var var271: Int;
        var var272: Int;
        var var47: Int;
        var var48: Int;
        var var49: Int;
        var var274: LevelMap;
        var wid3: Int;
        var var293: Bool;
        var wid5: Int;
        var var40: LevelMap;
        var var55: Bool;
        var var360: LevelMap;
        var var362: Int;
        var wid6: Int;
        var var365: Int;
        var var58: Bool;
        var var59: SpotFlags;
        var var370: Int;
        var var376: LevelMap;
        var wid7: Int;
        var var398: Bool;
        var wid8: Int;
        var var53: LevelMap;
        var var62: Bool;
        var var467: LevelMap;
        var var469: Int;
        var wid9: Int;
        var var472: Int;
        var var63: Bool;
        var var477: SpotFlags;
        var var481: Int;
        var var486: Bool;
        var var489: Int;
        var var490: Int;
        var var492: Int;
        var var494: Int;
        var var495: Bool;
        var var496: Int;
        var var497: Int;
        var var498: Int;
        var var499: Int;
        var var501: Int;
        var var505: Int;
        var var67: Int;
        var var68: Int;
        var var506: Bool;
        var var70: Int;
        var var509: LevelMap;
        var wid4: Int;
        var var528: Bool;
        var wid10: Int;
        var var542: LevelMap;
        var var76: Bool;
        var var596: LevelMap;
        var var598: Int;
        var wid11: Int;
        var var601: Int;
        var var78: Bool;
        var var606: SpotFlags;
        var var610: Int;
        var var616: Int;
        var var622: Int;
        var var625: LevelMap;
        var wid12: Int;
        var var647: Bool;
        var wid13: Int;
        var var661: LevelMap;
        var var716: Bool;
        var var718: LevelMap;
        var var720: Int;
        var wid14: Int;
        var var723: Int;
        var var726: Bool;
        var var729: SpotFlags;
        var var733: Int;
        var var739: Int;
        var var743: Int;
        var var744: Int;
        var var745: Int;
        var var746: Int;
        var var79: ((Int, Int) -> Bool);
        var var752: Int;
        var var753: Int;
        var var755: Int;
        var var757: Int;
        var var758: Bool;
        var var759: Int;
        var var760: Int;
        var var761: Int;
        var var762: Int;
        var var766: Int;
        var var770: Int;
        var var771: Int;
        var var772: Int;
        var var773: Bool;
        var var776: Int;
        var var780: Int;
        var var786: Int;
        var var790: Int;
        var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.bulletHit(((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, Math.atan2((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dy + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdy, (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dx + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdx), (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor(), null);
        (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.smallIceExplosion(((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor());
        if (e.isSuccess()) {
            var f: Float = this_.getDiminishingFactor(27, 5, 30, null);
            this_.setAffectS(23, cast((switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).get_curSkillInf().props.duration, Float) * f);
            var owner2: en.Hero = (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner;
            if (owner2._team == null) {
                ee = null;
            } else {
                var144 = owner2._team;
                ee = var144.opponentsIterator.reset(var144);
            }
            while (ee.hasNext()) {
                ee1 = ee.next();
                if (ee1 != this_) {
                    if (ee1 == null) {
                        var149 = 99999.0;
                    } else {
                        if (ee1 == null) {
                            var151 = 99999.0;
                        } else {
                            var153 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            cx2 = var153.cx;
                            cx3 = var153.cx;
                            var156 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            xr2 = var156.xr;
                            var157 = cx3 + var156.xr;
                            ee1Cx = ee1.cx;
                            ee1Cx2 = ee1.cx;
                            ee1Xr = ee1.xr;
                            var161 = var157 - (ee1Cx2 + ee1.xr);
                            var162 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            cy2 = var162.cy;
                            cy3 = var162.cy;
                            var165 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            yr2 = var165.yr;
                            var167 = cy3 + var165.yr;
                            var168 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            hei2 = var168.hei;
                            var170 = var167 - 0.020833333333333332 * var168.hei;
                            ee1Cy = ee1.cy;
                            ee1Cy2 = ee1.cy;
                            ee1Yr = ee1.yr;
                            var174 = ee1Cy2 + ee1.yr;
                            ee1Hei = ee1.hei;
                            var177 = var170 - (var174 - 0.020833333333333332 * ee1.hei);
                            var151 = var161 * var161 + var177 * var177;
                        }
                        var149 = Math.sqrt(var151);
                    }
                    curSkillInf = (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).get_curSkillInf();
                    props2 = curSkillInf.props;
                    var32 = var149 <= cast(curSkillInf.props.range, Float);
                } else {
                    var32 = false;
                }
                if (var32) {
                    var27 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                    if (!Std.is(ee1, en.inter.Door) && !Std.is(ee1, en.active.EtheralDoorSocle)) {
                        var38 = false;
                    } else {
                        if ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; })._level == null) {
                            var37 = null;
                        } else {
                            var37 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; })._level.map;
                        }
                        ee1Cx3 = ee1.cx;
                        ee1Cy3 = ee1.cy;
                        if (ee1Cx3 >= 0 && ee1Cx3 < var37.wid && ee1Cy3 >= 0 && ee1Cy3 < var37.hei) {
                            wid2 = var37.wid;
                            var38 = var37.collisions[ee1Cx3 + ee1Cy3 * var37.wid] & 1 != 0;
                        } else {
                            var38 = true;
                        }
                    }
                    if (var38) {
                        var208 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        ee1Cx4 = ee1.cx;
                        var211 = ee1.cx - 1;
                        ee1Cy4 = ee1.cy;
                        sightCheckCase2 = var208.sightCheckCase(var211, ee1.cy, false, null);
                        if (!sightCheckCase2) {
                            var213 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            ee1Cx5 = ee1.cx;
                            var216 = ee1.cx + 1;
                            ee1Cy5 = ee1.cy;
                            var221 = var213.sightCheckCase(var216, ee1.cy, false, null);
                        } else {
                            var221 = true;
                        }
                        var222 = var221;
                    } else {
                        var223 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        cx4 = var223.cx;
                        cx5 = var223.cx;
                        var226 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        xr3 = var226.xr;
                        var233 = Std.int((cx5 + var226.xr) * 24.0 / 24.0);
                        var234 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        cy4 = var234.cy;
                        cy5 = var234.cy;
                        var237 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        yr3 = var237.yr;
                        var241 = (cy5 + var237.yr) * 24.0;
                        var242 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        hei3 = var242.hei;
                        var249 = Std.int((var241 - var242.hei * 0.5) / 24.0);
                        ee1Cx6 = ee1.cx;
                        ee1Cx7 = ee1.cx;
                        ee1Xr2 = ee1.xr;
                        var258 = Std.int((ee1Cx7 + ee1.xr) * 24.0 / 24.0);
                        ee1Cy6 = ee1.cy;
                        ee1Cy7 = ee1.cy;
                        ee1Yr2 = ee1.yr;
                        var264 = (ee1Cy7 + ee1.yr) * 24.0;
                        ee1Hei2 = ee1.hei;
                        var271 = Std.int((var264 - ee1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var272 = var233;
                            var47 = var249;
                            var48 = var258;
                            var49 = var271;
                            if (var27._level == null) {
                                var274 = null;
                            } else {
                                var274 = var27._level.map;
                            }
                            if (var233 >= 0 && var233 < var274.wid && var249 >= 0 && var249 < var274.hei) {
                                if (var233 >= 0 && var233 < var274.wid && var249 >= 0 && var249 < var274.hei) {
                                    wid3 = var274.wid;
                                    var293 = var274.collisions[var233 + var249 * var274.wid] & 1 != 0;
                                } else {
                                    var293 = true;
                                }
                                if (var293) {
                                    wid5 = var274.wid;
                                    if (var274.collisions[var233 + var249 * var274.wid] & 4 == 0) {
                                        if (false) {
                                            if (var27._level == null) {
                                                var40 = null;
                                            } else {
                                                var40 = var27._level.map;
                                            }
                                            if (var233 >= 0 && var233 < var40.wid && var249 >= 0 && var249 < var40.hei) {
                                                if (var40.collisions[var233 + var249 * var40.wid] & 8 != 0) {
                                                    if (var233 < 0 || var233 >= var40.wid || var249 + 1 < 0 || var249 + 1 >= var40.hei || var40.collisions[var233 + (var249 + 1) * var40.wid] & 1 != 0) {
                                                        var55 = var233 >= 0 && var233 < var40.wid && var249 - 1 >= 0 && var249 - 1 < var40.hei && var40.collisions[var233 + (var249 - 1) * var40.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (var27._level == null) {
                                        var40 = null;
                                    } else {
                                        var40 = var27._level.map;
                                    }
                                    if (var233 >= 0 && var233 < var40.wid && var249 >= 0 && var249 < var40.hei) {
                                        if (var40.collisions[var233 + var249 * var40.wid] & 8 != 0) {
                                            if (var233 < 0 || var233 >= var40.wid || var249 + 1 < 0 || var249 + 1 >= var40.hei || var40.collisions[var233 + (var249 + 1) * var40.wid] & 1 != 0) {
                                                var55 = var233 >= 0 && var233 < var40.wid && var249 - 1 >= 0 && var249 - 1 < var40.hei && var40.collisions[var233 + (var249 - 1) * var40.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            if (!var55) {
                                if (var27._level == null) {
                                    var360 = null;
                                } else {
                                    var360 = var27._level.map;
                                }
                                var362 = cast(null, Int);
                                wid6 = var360.wid;
                                var365 = var233 + var249 * var360.wid;
                                if (var365 >= var360.fastSpots.length) {
                                    var58 = false;
                                } else {
                                    var59 = var360.fastSpots[var365];
                                    if (var59 != null) {
                                        if (var362 > 31) {
                                            var370 = var59.high;
                                        } else {
                                            var370 = var59.low;
                                        }
                                        var58 = var370 & 1 << var362 != 0;
                                    } else {
                                        var58 = false;
                                    }
                                }
                            } else {
                                var58 = true;
                            }
                            if (var58) {
                                if (var27._level == null) {
                                    var376 = null;
                                } else {
                                    var376 = var27._level.map;
                                }
                                if (var258 >= 0 && var258 < var376.wid && var271 >= 0 && var271 < var376.hei) {
                                    if (var258 >= 0 && var258 < var376.wid && var271 >= 0 && var271 < var376.hei) {
                                        wid7 = var376.wid;
                                        var398 = var376.collisions[var258 + var271 * var376.wid] & 1 != 0;
                                    } else {
                                        var398 = true;
                                    }
                                    if (var398) {
                                        wid8 = var376.wid;
                                        if (var376.collisions[var258 + var271 * var376.wid] & 4 == 0) {
                                            if (false) {
                                                if (var27._level == null) {
                                                    var53 = null;
                                                } else {
                                                    var53 = var27._level.map;
                                                }
                                                if (var258 >= 0 && var258 < var53.wid && var271 >= 0 && var271 < var53.hei) {
                                                    if (var53.collisions[var258 + var271 * var53.wid] & 8 != 0) {
                                                        if (var258 < 0 || var258 >= var53.wid || var271 + 1 < 0 || var271 + 1 >= var53.hei || var53.collisions[var258 + (var271 + 1) * var53.wid] & 1 != 0) {
                                                            var62 = var258 >= 0 && var258 < var53.wid && var271 - 1 >= 0 && var271 - 1 < var53.hei && var53.collisions[var258 + (var271 - 1) * var53.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var27._level == null) {
                                            var53 = null;
                                        } else {
                                            var53 = var27._level.map;
                                        }
                                        if (var258 >= 0 && var258 < var53.wid && var271 >= 0 && var271 < var53.hei) {
                                            if (var53.collisions[var258 + var271 * var53.wid] & 8 != 0) {
                                                if (var258 < 0 || var258 >= var53.wid || var271 + 1 < 0 || var271 + 1 >= var53.hei || var53.collisions[var258 + (var271 + 1) * var53.wid] & 1 != 0) {
                                                    var62 = var258 >= 0 && var258 < var53.wid && var271 - 1 >= 0 && var271 - 1 < var53.hei && var53.collisions[var258 + (var271 - 1) * var53.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (var27._level == null) {
                                        var467 = null;
                                    } else {
                                        var467 = var27._level.map;
                                    }
                                    var469 = cast(null, Int);
                                    wid9 = var467.wid;
                                    var472 = var258 + var271 * var467.wid;
                                    if (var472 >= var467.fastSpots.length) {
                                        var63 = false;
                                    } else {
                                        var477 = var467.fastSpots[var472];
                                        if (var477 != null) {
                                            if (var469 > 31) {
                                                var481 = var477.high;
                                            } else {
                                                var481 = var477.low;
                                            }
                                            var63 = var481 & 1 << var469 != 0;
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                } else {
                                    var63 = true;
                                }
                                var486 = !var63;
                            } else {
                                var486 = true;
                            }
                            if (var486) {
                                var222 = false;
                            } else {
                                var489 = var271 - var249;
                                var490 = var258 - var233;
                                var492 = (var489 < 0 ? -var489 : var489);
                                var494 = (var490 < 0 ? -var490 : var490);
                                var495 = var492 > var494;
                                if (var492 > var494) {
                                    var272 = var249;
                                    var47 = var233;
                                    var48 = var271;
                                    var49 = var258;
                                }
                                if (var48 < var272) {
                                    var496 = var272;
                                    var272 = var48;
                                    var48 = var496;
                                    var497 = var47;
                                    var47 = var49;
                                    var49 = var497;
                                }
                                var498 = var48 - var272;
                                var499 = var49 - var47;
                                var501 = Math.floor((var49 - var47 < 0 ? -var499 : var499));
                                var505 = Math.floor(var498 / 2.0);
                                var67 = var47;
                                var68 = (var47 < var49 ? 1 : -1);
                                var506 = true;
                                if (var495) {
                                    var70 = var48 + 1;
                                    for (var507 in var272...var70) {
                                        if (var27._level == null) {
                                            var509 = null;
                                        } else {
                                            var509 = var27._level.map;
                                        }
                                        if (var67 >= 0 && var67 < var509.wid && var507 >= 0 && var507 < var509.hei) {
                                            if (var67 >= 0 && var67 < var509.wid && var507 >= 0 && var507 < var509.hei) {
                                                wid4 = var509.wid;
                                                var528 = var509.collisions[var67 + var507 * var509.wid] & 1 != 0;
                                            } else {
                                                var528 = true;
                                            }
                                            if (var528) {
                                                wid10 = var509.wid;
                                                if (var509.collisions[var67 + var507 * var509.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var27._level == null) {
                                                            var542 = null;
                                                        } else {
                                                            var542 = var27._level.map;
                                                        }
                                                        if (var67 >= 0 && var67 < var542.wid && var507 >= 0 && var507 < var542.hei) {
                                                            if (var542.collisions[var67 + var507 * var542.wid] & 8 != 0) {
                                                                if (var67 < 0 || var67 >= var542.wid || var507 + 1 < 0 || var507 + 1 >= var542.hei || var542.collisions[var67 + (var507 + 1) * var542.wid] & 1 != 0) {
                                                                    var76 = var67 >= 0 && var67 < var542.wid && var507 - 1 >= 0 && var507 - 1 < var542.hei && var542.collisions[var67 + (var507 - 1) * var542.wid] & 512 != 0;
                                                                } else {
                                                                    var76 = true;
                                                                }
                                                            } else {
                                                                var76 = false;
                                                            }
                                                        } else {
                                                            var76 = false;
                                                        }
                                                    } else {
                                                        var76 = false;
                                                    }
                                                } else {
                                                    var76 = true;
                                                }
                                            } else {
                                                var76 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var27._level == null) {
                                                    var542 = null;
                                                } else {
                                                    var542 = var27._level.map;
                                                }
                                                if (var67 >= 0 && var67 < var542.wid && var507 >= 0 && var507 < var542.hei) {
                                                    if (var542.collisions[var67 + var507 * var542.wid] & 8 != 0) {
                                                        if (var67 < 0 || var67 >= var542.wid || var507 + 1 < 0 || var507 + 1 >= var542.hei || var542.collisions[var67 + (var507 + 1) * var542.wid] & 1 != 0) {
                                                            var76 = var67 >= 0 && var67 < var542.wid && var507 - 1 >= 0 && var507 - 1 < var542.hei && var542.collisions[var67 + (var507 - 1) * var542.wid] & 512 != 0;
                                                        } else {
                                                            var76 = true;
                                                        }
                                                    } else {
                                                        var76 = false;
                                                    }
                                                } else {
                                                    var76 = false;
                                                }
                                            } else {
                                                var76 = false;
                                            }
                                        }
                                        if (!var76) {
                                            if (var27._level == null) {
                                                var596 = null;
                                            } else {
                                                var596 = var27._level.map;
                                            }
                                            var598 = cast(null, Int);
                                            wid11 = var596.wid;
                                            var601 = var67 + var507 * var596.wid;
                                            if (var601 >= var596.fastSpots.length) {
                                                var78 = false;
                                            } else {
                                                var606 = var596.fastSpots[var601];
                                                if (var606 != null) {
                                                    if (var598 > 31) {
                                                        var610 = var606.high;
                                                    } else {
                                                        var610 = var606.low;
                                                    }
                                                    var78 = var610 & 1 << var598 != 0;
                                                } else {
                                                    var78 = false;
                                                }
                                            }
                                        } else {
                                            var78 = true;
                                        }
                                        if (!var78) {
                                            var506 = false;
                                            break;
                                        }
                                        var616 = var505 - var501;
                                        var505 = var616;
                                        if (var616 < 0) {
                                            var67 += var68;
                                            var505 += var498;
                                        }
                                    }
                                } else {
                                    var622 = var48 + 1;
                                    for (var623 in var272...var622) {
                                        if (var27._level == null) {
                                            var625 = null;
                                        } else {
                                            var625 = var27._level.map;
                                        }
                                        if (var623 >= 0 && var623 < var625.wid && var67 >= 0 && var67 < var625.hei) {
                                            if (var623 >= 0 && var623 < var625.wid && var67 >= 0 && var67 < var625.hei) {
                                                wid12 = var625.wid;
                                                var647 = var625.collisions[var623 + var67 * var625.wid] & 1 != 0;
                                            } else {
                                                var647 = true;
                                            }
                                            if (var647) {
                                                wid13 = var625.wid;
                                                if (var625.collisions[var623 + var67 * var625.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var27._level == null) {
                                                            var661 = null;
                                                        } else {
                                                            var661 = var27._level.map;
                                                        }
                                                        if (var623 >= 0 && var623 < var661.wid && var67 >= 0 && var67 < var661.hei) {
                                                            if (var661.collisions[var623 + var67 * var661.wid] & 8 != 0) {
                                                                if (var623 < 0 || var623 >= var661.wid || var67 + 1 < 0 || var67 + 1 >= var661.hei || var661.collisions[var623 + (var67 + 1) * var661.wid] & 1 != 0) {
                                                                    var716 = var623 >= 0 && var623 < var661.wid && var67 - 1 >= 0 && var67 - 1 < var661.hei && var661.collisions[var623 + (var67 - 1) * var661.wid] & 512 != 0;
                                                                } else {
                                                                    var716 = true;
                                                                }
                                                            } else {
                                                                var716 = false;
                                                            }
                                                        } else {
                                                            var716 = false;
                                                        }
                                                    } else {
                                                        var716 = false;
                                                    }
                                                } else {
                                                    var716 = true;
                                                }
                                            } else {
                                                var716 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var27._level == null) {
                                                    var661 = null;
                                                } else {
                                                    var661 = var27._level.map;
                                                }
                                                if (var623 >= 0 && var623 < var661.wid && var67 >= 0 && var67 < var661.hei) {
                                                    if (var661.collisions[var623 + var67 * var661.wid] & 8 != 0) {
                                                        if (var623 < 0 || var623 >= var661.wid || var67 + 1 < 0 || var67 + 1 >= var661.hei || var661.collisions[var623 + (var67 + 1) * var661.wid] & 1 != 0) {
                                                            var716 = var623 >= 0 && var623 < var661.wid && var67 - 1 >= 0 && var67 - 1 < var661.hei && var661.collisions[var623 + (var67 - 1) * var661.wid] & 512 != 0;
                                                        } else {
                                                            var716 = true;
                                                        }
                                                    } else {
                                                        var716 = false;
                                                    }
                                                } else {
                                                    var716 = false;
                                                }
                                            } else {
                                                var716 = false;
                                            }
                                        }
                                        if (!var716) {
                                            if (var27._level == null) {
                                                var718 = null;
                                            } else {
                                                var718 = var27._level.map;
                                            }
                                            var720 = cast(null, Int);
                                            wid14 = var718.wid;
                                            var723 = var623 + var67 * var718.wid;
                                            if (var723 >= var718.fastSpots.length) {
                                                var726 = false;
                                            } else {
                                                var729 = var718.fastSpots[var723];
                                                if (var729 != null) {
                                                    if (var720 > 31) {
                                                        var733 = var729.high;
                                                    } else {
                                                        var733 = var729.low;
                                                    }
                                                    var726 = var733 & 1 << var720 != 0;
                                                } else {
                                                    var726 = false;
                                                }
                                            }
                                        } else {
                                            var726 = true;
                                        }
                                        if (!var726) {
                                            var506 = false;
                                            break;
                                        }
                                        var739 = var505 - var501;
                                        var505 = var739;
                                        if (var739 < 0) {
                                            var67 += var68;
                                            var505 += var498;
                                        }
                                    }
                                }
                                var222 = var506;
                            }
                        } else {
                            var743 = var233;
                            var744 = var249;
                            var745 = var258;
                            var746 = var271;
                            if (false) {
                                var79 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).isPositionEmptyWithoutOneWay;
                            } else {
                                var79 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).isPositionEmpty;
                            }
                            if (var79(var233, var249) && var79(var258, var271)) {
                                var752 = var271 - var249;
                                var753 = var258 - var233;
                                var755 = (var752 < 0 ? -var752 : var752);
                                var757 = (var753 < 0 ? -var753 : var753);
                                var758 = var755 > var757;
                                if (var755 > var757) {
                                    var743 = var249;
                                    var744 = var233;
                                    var745 = var271;
                                    var746 = var258;
                                }
                                if (var745 < var743) {
                                    var759 = var743;
                                    var743 = var745;
                                    var745 = var759;
                                    var760 = var744;
                                    var744 = var746;
                                    var746 = var760;
                                }
                                var761 = var745 - var743;
                                var762 = var746 - var744;
                                var766 = Math.floor((var746 - var744 < 0 ? -var762 : var762));
                                var770 = Math.floor(var761 / 2.0);
                                var771 = var744;
                                var772 = (var744 < var746 ? 1 : -1);
                                var773 = true;
                                if (var758) {
                                    var776 = var745 + 1;
                                    for (var777 in var743...var776) {
                                        if (!var79(var771, var777)) {
                                            var773 = false;
                                            break;
                                        }
                                        var780 = var770 - var766;
                                        var770 = var780;
                                        if (var780 < 0) {
                                            var771 += var772;
                                            var770 += var761;
                                        }
                                    }
                                } else {
                                    var786 = var745 + 1;
                                    for (var787 in var743...var786) {
                                        if (!var79(var787, var771)) {
                                            var773 = false;
                                            break;
                                        }
                                        var790 = var770 - var766;
                                        var770 = var790;
                                        if (var790 < 0) {
                                            var771 += var772;
                                            var770 += var761;
                                        }
                                    }
                                }
                                var222 = var773;
                            } else {
                                var222 = false;
                            }
                        }
                    }
                } else {
                    var222 = false;
                }
                if (var222) {
                    f = ee1.getDiminishingFactor(27, 5, 30, null);
                    curSkillInf2 = (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).get_curSkillInf();
                    props3 = curSkillInf2.props;
                    ee1.setAffectS(23, cast(curSkillInf2.props.duration, Float) * f);
                }
            }
            Bresenham.iterateDisc((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx, (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy, 2, function(this_: Int, x: Int) {
        if ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).sightCheckCase(this_, x, false, null)) {
            (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.addTickAreaAffectS(this_, x, 92, 4.0, 0.0);
        }
    });
        }
    }

    public static function __anon_36326(byEnt: __ClosureCtx_23366, b: Bool): Void {
        (switch (byEnt) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.bulletHit(((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, Math.atan2((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dy + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdy, (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dx + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdx), (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor(), null);
        (switch (byEnt) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.smallIceExplosion(((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor());
    }
}
