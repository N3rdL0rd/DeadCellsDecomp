// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_23391;
import tool.Cooldown.__ClosureCtx_23393;
import tool.Cooldown.__ClosureCtx_23398;
class HeavyBow extends tool.weap.BaseBow {
    public var touchGroundSfx: hxd.res.Sound;
    public var bulletSprite: HSprite;

    public function new(o: en.Hero, i: tool.InventItem) {
        var var28: ((Float) -> Bool);
        var var29: ((Float) -> Void);
        super(o, i);
        this.touchGroundSfx = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound);
        this.bulletSprite = new HSprite(Assets.gameElements, "heavyArrow", (null : Null<Int>), null);
        var bulletSpritePivot: SpritePivot = this.bulletSprite.pivot;
        bulletSpritePivot.centerFactorX = 0.5;
        bulletSpritePivot.centerFactorY = 0.5;
        bulletSpritePivot.usingFactor = true;
        bulletSpritePivot.isUndefined = false;
        this.owner._level.scroller.addChildAt(this.bulletSprite, Const.DP_ROOM_FRONT_HERO);
        this.bulletSprite.set_visible(false);
        for (s in this.skills) {
            var28 = (r) -> this.bulletSprite.set_visible(false);
            var29 = var28;
            s.dynOnInterrupt = var29;
        }
    }

    public override function onBowCharging(r: Float): Void {
        if (r > 0.57) {
            this.bulletSprite.set_visible(true);
            var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var bulletSprite2: HSprite = this.bulletSprite;
            var var17: Float = this.get_shootX() + Math.cos(ang) * 15.0;
            var var21: Float = this.get_shootY() + Math.sin(ang) * 15.0;
            bulletSprite2.posChanged = true;
            bulletSprite2.x = var17;
            bulletSprite2.posChanged = true;
            bulletSprite2.y = var21;
            var bulletSprite3: HSprite = this.bulletSprite;
            bulletSprite3.posChanged = true;
            bulletSprite3.scaleX = this.owner.dir;
        }
    }

    public override function shoot(bulletsOut: Array<Dynamic>): Void {
        var pivot2: SpritePivot;
        var var34: LibGroup;
        var var105: LibGroup;
        var var39: FrameData;
        super.shoot(cast bulletsOut);
        this.bulletSprite.set_visible(false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var owner2: en.Hero = this.owner;
        var var12: Null<Float> = super.get_curSkillInf().props.speed;
        if (var12 == null) {
            var12 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, atk, ang, var12, "smallArrow");
        b.init();
        b.enableHeroFalling(cast 10);
        b.shootFromWeapon(this);
        b.maxDist = cast(this.itemInf.props.range, Float) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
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
        if (bSpr.groupName != "heavyArrow") {
            bSpr.groupName = "heavyArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var34 = lib3.currentGroup;
            } else {
                var34 = lib3.groups.get(groupName2);
            }
            bSpr.group = var34;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var105 = lib2.currentGroup;
            } else {
                var105 = lib2.groups.get(groupName3);
            }
            if (var105 == null) {
                var39 = null;
            } else {
                var39 = var105.frames[0];
            }
            bSpr.frameData = var39;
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
        var bSpr2: HSprite = b.spr;
        bSpr2.posChanged = true;
        bSpr2.scaleX *= 0.5;
        bSpr2.posChanged = true;
        bSpr2.scaleY *= 0.5;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        var var157: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2, 5.0 * var157, 0.35);
        var attachedEntity: Array<en.Mob> = [null];
        var onSecondHit: ((Entity, ?Null<Bool>) -> Void) = (__lam0: Entity, __lam1: Bool = false) -> __anon_36332(__ClosureCtx_23391.Ctx(b, attachedEntity, this), __lam0, __lam1);
        b.pierceCount += 99999;
        b.switchToMagicOnPierce = false;
        b.onBulletHit = (__lam0: Entity, __lam1: tool.atk.AttackData) -> __anon_36333(__ClosureCtx_23393.Ctx(b, attachedEntity, onSecondHit, this), __lam0, __lam1);
        b.onReachMaxDist = () -> {
        var var30: en.Mob;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var atk: tool.atk.AttackData;
        var bSpr: Array<Dynamic>;
        var var5: en.Mob = attachedEntity[0];
        if (var5 != null) {
            var life2: Int = attachedEntity[0].life;
            if (life2 > 0) {
                var30 = attachedEntity[0];
                if (!var30.destroyed) {
                    cd2 = attachedEntity[0].cd;
                    get2 = cd2.fastCheck.get(713031680);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    cd3 = attachedEntity[0].cd;
                    get3 = cd3.fastCheck.get(1396703232);
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                    attachedEntity[0].bump(2 * b.dir, -0.25, null);
                    atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    tool.atk.AttackUtils.hit(atk, attachedEntity[0]);
                    bSpr = attachedEntity;
                    bSpr[0] = null;
                }
            }
        }
        return;
    };
        var setPosFluid: ((Entity, Float, Float) -> Void) = __anon_36335;
        b.onFixedUpdate = () -> {
        var var91: Bool;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var201: Array<Dynamic>;
        var var5: en.Mob = attachedEntity[0];
        if (var5 == null) {
            return;
        }
        var targetX: Float = (b.cx + b.xr) * 24.0;
        var targetY: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5 + attachedEntity[0].hei * 0.5;
        var cx: Int = Std.int(targetX / 24.0);
        var cy: Int = Std.int(targetY / 24.0);
        var map2: LevelMap = this.owner._level.map;
        if (cx < 0 || cx >= map2.wid || cy < 0 || cy >= map2.hei || map2.collisions[cx + cy * map2.wid] & 1 != 0) {
            var map3: LevelMap = this.owner._level.map;
            var91 = !(cx < 0 || cx >= map3.wid || cy - 1 < 0 || cy - 1 >= map3.hei || map3.collisions[cx + (cy - 1) * map3.wid] & 1 != 0);
        } else {
            var91 = false;
        }
        if (var91) {
            targetY = (cy - 0.1) * 24.0;
            cy = Std.int(targetY / 24.0);
        }
        var map4: LevelMap = this.owner._level.map;
        if (!(cx < 0 || cx >= map4.wid || cy - 1 < 0 || cy - 1 >= map4.hei || map4.collisions[cx + (cy - 1) * map4.wid] & 1 != 0)) {
            setPosFluid(attachedEntity[0], targetX, targetY);
        }
        attachedEntity[0].setAffectS(9, 0.016666666666666666);
        var life2: Int = attachedEntity[0].life;
        if (life2 > 0) {
            var var148: en.Mob = attachedEntity[0];
            if (!var148.destroyed && !b.cd.fastCheck.exists(1396703232)) {
                cd2 = attachedEntity[0].cd;
                get2 = cd2.fastCheck.get(713031680);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                cd3 = attachedEntity[0].cd;
                get3 = cd3.fastCheck.get(1396703232);
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
                attachedEntity[0].bump(2 * b.dir, -0.25, null);
                var201 = attachedEntity;
                var201[0] = null;
            }
        }
        return;
    };
        b.onBlock = (__lam0: Bool) -> __anon_36337(__ClosureCtx_23398.Ctx(attachedEntity, onSecondHit), __lam0);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }

    public function doWallShake(target: Entity, bullet: en.Bullet): Void {
        this.owner._level.viewport.bumpDir(bullet.dir, 1.2);
        this.owner._level.viewport.shakeS(0.2, 0.4, 0.3);
        this.owner._level.lAudio.playEventOn(this.touchGroundSfx, target, 1.0, 1.0, null);
        this.owner._level.fx.groundStones((target.cx + target.xr) * 24.0, (target.cy + target.yr) * 24.0 - target.hei * 0.5, null, 0.9);
    }

    public override function get_shootX(): Float {
        return this.owner.spr.x + this.owner.dir * 10 - this.owner.dir * 18;
    }

    public override function get_shootY(): Float {
        return this.owner.spr.y - (this.owner.affects[0].length > 0 ? 30 : 44);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.bulletSprite != null) {
            var bulletSprite2: HSprite = this.bulletSprite;
            if (bulletSprite2 != null && bulletSprite2.parent != null) {
                bulletSprite2.parent.removeChild(bulletSprite2);
            }
            this.bulletSprite = null;
        }
    }

    public static function __anon_36332(b: __ClosureCtx_23391, attachedEntity: Entity, this_: Bool = false): Void {
        var dist: Float;
        var var47: Float;
        var var54: Float;
        var var70: Float;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var range: Null<Float>;
        var var23: Float;
        var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var bump: Null<Float>;
        var var84: Float;
        var bumpDir: Int;
        var var89: Float;
        var var94: Float;
        var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsPower2: Dynamic;
        var owner2: en.Hero;
        var var112: tool.weap.bow.HeavyBow;
        var item2: tool.InventItem;
        var relevantTierFor: Int;
        var var131: en.Mob;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var171: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon((switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }), null);
        atk.addTag(2);
        if (this_) {
            atk.dmgMultiplier = cast((switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf().props.pct, Float);
        }
        atk.addTag(14);
        for (e in (cast pr.Level.inlineL41((switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e == null) {
                dist = 99999.0;
            } else {
                if (e == null) {
                    var47 = 99999.0;
                } else {
                    var54 = (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).cx + (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).xr - (e.cx + e.xr);
                    var70 = (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).cy + (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).yr - 0.020833333333333332 * (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var47 = var54 * var54 + var70 * var70;
                }
                dist = Math.sqrt(var47);
            }
            curSkillInf = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf();
            props2 = curSkillInf.props;
            range = curSkillInf.props.range;
            var23 = cast(range, Float);
            if (dist < var23 && e.life > 0 && !e.cd.fastCheck.exists(188743680)) {
                curSkillInf2 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf();
                props3 = curSkillInf2.props;
                bump = curSkillInf2.props.bump;
                var84 = cast(bump, Float);
                var23 = cast(range, Float);
                var23 -= dist;
                bump = var84 * var23 / cast(range, Float) + 0.5;
                bumpDir = (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).dir;
                var89 = cast(bump, Float);
                var23 = bumpDir;
                var94 = var89 * var23 * (0.9 + Math.random() * 0.29999999999999993);
                var23 = cast(bump, Float);
                var23 = -var23;
                var23 /= 4.0;
                var23 *= 0.95 + Math.random() * 0.15000000000000013;
                e.bump(var94, var23, null);
                e.setAffectS(65, 5.0);
                curSkillInf3 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf();
                props4 = curSkillInf3.props;
                propsPower2 = curSkillInf3.props.power2;
                owner2 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).owner;
                var112 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; });
                item2 = var112.item;
                relevantTierFor = owner2.getRelevantTierFor(var112.item);
                var23 = Const.scaleHeroValueToTier(propsPower2, relevantTierFor);
                e.setAffectS(104, 0.5, var23, null);
            }
        }
        var var20: en.Mob = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0];
        if (var20 != null) {
            var life2: Int = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].life;
            if (life2 > 0) {
                var131 = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0];
                if (!var131.destroyed) {
                    cd2 = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].cd;
                    get2 = cd2.fastCheck.get(713031680);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    cd3 = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].cd;
                    var171 = Math.ffloor(0.5 * (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(188743680);
                    if (get3 == null || !(var171 < get3.frames) || !false) {
                        if (var171 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var171;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(188743680, var171);
                                cd3.fastCheck.set(188743680, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
                    tool.atk.AttackUtils.hit(atk, (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0]);
                    if (atk.isSuccess()) {
                        (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).doWallShake((switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0], (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }));
                    }
                }
            }
        }
        if (attachedEntity != null && attachedEntity.life > 0 && !attachedEntity.destroyed) {
            var attachedEntityCd: tool.Cooldown = attachedEntity.cd;
            var var217: Float = Math.ffloor(0.5 * attachedEntity.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = attachedEntityCd.fastCheck.get(188743680);
            if (get4 == null || !(var217 < get4.frames) || !false) {
                if (var217 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        attachedEntityCd.cdList.remove(get4);
                        get4.frames = 0.0;
                        attachedEntityCd.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var217;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(188743680, var217);
                        attachedEntityCd.fastCheck.set(188743680, cdInst2);
                        attachedEntityCd.cdList.push(cdInst2);
                    }
                }
            }
            tool.atk.AttackUtils.hit(atk, attachedEntity);
            if (atk.isSuccess()) {
                (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).doWallShake(attachedEntity, (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }));
            }
        }
    }

    public static function __anon_36333(b: __ClosureCtx_23393, attachedEntity: Entity, onSecondHit: tool.atk.AttackData): Void {
        var var54: en.Mob;
        var var57: Array<Dynamic>;
        var var78: Array<Dynamic>;
        var cd2: tool.Cooldown;
        var var114: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var attachTimer: Int;
        var var142: en.Mob;
        var var31: Bool;
        var baseTime: Float;
        var var162: en.Mob;
        var var178: Float;
        var pct: Float;
        var cd3: tool.Cooldown;
        var var198: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var218: en.Mob;
        var is2: Bool;
        var var41: ((Entity, ?Null<Bool>) -> Void);
        var var42: hl.Ref<Bool>;
        var var7: en.Mob = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
        if (var7 != null) {
            var life2: Int = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].life;
            if (life2 > 0) {
                var54 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                if (var54.destroyed) {
                    var57 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; });
                    var57[0] = null;
                }
            } else {
                var57 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; });
                var57[0] = null;
            }
        }
        if (!(switch (b) { case __ClosureCtx_23393.Ctx(__param, _, _, _): __param; }).cd.fastCheck.exists(702545920)) {
            var var67: en.Mob = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
            if (var67 == null && onSecondHit.isSuccess() && Std.is(attachedEntity, en.Mob) && attachedEntity.life > 0 && !attachedEntity.cd.fastCheck.exists(188743680)) {
                var78 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; });
                var78[0] = (cast attachedEntity : en.Mob);
                if (!Std.is(attachedEntity, en.mob.Boss) && !Std.is(attachedEntity, en.mob.boss.giant.Hand)) {
                    (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].interruptSkills();
                }
                (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].setAffectS(8, 0.1);
                cd2 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].cd;
                var114 = Math.ffloor((switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(713031680);
                if (get2 == null || !(var114 < get2.frames) || !false) {
                    if (var114 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var114;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(713031680, var114);
                            cd2.fastCheck.set(713031680, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                attachTimer = 99999;
                if (Std.is((switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0], en.Mob)) {
                    var142 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                    if (var142._infos == null) {
                        var142._infos = Data.mob.byId.get(var142.type);
                    }
                    var31 = cast(var142._infos.props.bumpResistance, Float) > 0.0;
                } else {
                    var31 = false;
                }
                if (var31) {
                    baseTime = cast((switch (b) { case __ClosureCtx_23393.Ctx(_, _, _, __param): __param; }).itemInf.props.range, Float) / (cast((switch (b) { case __ClosureCtx_23393.Ctx(_, _, _, __param): __param; }).get_curSkillInf().props.speed, Float) * 0.9) * 2.0;
                    var162 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                    if (var162._infos == null) {
                        var162._infos = Data.mob.byId.get(var162.type);
                    }
                    var178 = 1.0 - cast(var162._infos.props.bumpResistance, Float) * 0.75;
                    pct = (var178 < 0.0 ? 0.0 : (var178 > 99999.0 ? 99999.0 : var178));
                    attachTimer = Std.int(baseTime * pct);
                }
                if (attachTimer == 0) {
                    var31 = Std.is((switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0], en.mob.boss.MamaTick);
                    if (var31) {
                        attachTimer = 4;
                    }
                }
                cd3 = (switch (b) { case __ClosureCtx_23393.Ctx(__param, _, _, _): __param; }).cd;
                var198 = Math.ffloor(attachTimer * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(1396703232);
                if (get3 == null || !(var198 < get3.frames) || !false) {
                    if (var198 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            var31 = cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            var31 = cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var198;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1396703232, var198);
                            cd3.fastCheck.set(1396703232, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
            } else {
                var218 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                if (var218 != null) {
                    is2 = Std.is(attachedEntity, en.Mob);
                    var41 = (switch (b) { case __ClosureCtx_23393.Ctx(_, _, __param, _): __param; });
                    var31 = is2;
                    var42 = new hl.Ref(var31);
                    var41(attachedEntity, var31);
                }
            }
        } else {
            attachedEntity.bump(2 * (switch (b) { case __ClosureCtx_23393.Ctx(__param, _, _, _): __param; }).dir, -0.25, null);
        }
    }

    public static function __anon_36335(e: Entity, x: Float, y: Float): Void {
        e.cx = Std.int(x / 24.0);
        e.cy = Std.int(y / 24.0);
        e.xr = (x - e.cx * 24) / 24.0;
        e.yr = (y - e.cy * 24) / 24.0;
    }

    public static function __anon_36337(attachedEntity: __ClosureCtx_23398, onSecondHit: Bool): Void {
        if (!onSecondHit) {
            var var6: en.Mob = (switch (attachedEntity) { case __ClosureCtx_23398.Ctx(__param, _): __param; })[0];
            if (var6 != null) {
                (switch (attachedEntity) { case __ClosureCtx_23398.Ctx(_, __param): __param; })(null);
            }
        }
    }
}
