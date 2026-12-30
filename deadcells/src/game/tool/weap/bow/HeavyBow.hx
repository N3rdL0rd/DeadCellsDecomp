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
        super(o, i);
        this.touchGroundSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.bulletSprite = new HSprite(Assets.gameElements, "heavyArrow");
        var bulletSpritePivot: SpritePivot = this.bulletSprite.pivot;
        bulletSpritePivot.centerFactorX = 0.5;
        bulletSpritePivot.centerFactorY = 0.5;
        bulletSpritePivot.usingFactor = true;
        bulletSpritePivot.isUndefined = false;
        this.owner._level.scroller.addChildAt(this.bulletSprite, Const.DP_ROOM_FRONT_HERO);
        this.bulletSprite.set_visible(false);
        for (s in this.skills) {
            var var28: ((Float) -> Bool);
            var28 = (r) -> this.bulletSprite.set_visible(false);
            var var29: ((Float) -> Void);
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

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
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
        var pageLib:SpriteLib = null;
        var frame:Int = 0;
        if (pageLib != null) {
            if (pageLib.pages == null || pageLib.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = pageLib;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                var pivot2: SpritePivot = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        var groupKey = "heavyArrow";
        if (groupKey != bSpr.groupName) {
            bSpr.groupName = "heavyArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var34: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            bSpr.group = var34;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var105: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var var39: FrameData = (var105 == null ? null : var105.frames[frame]);
            bSpr.frameData = var39;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${frame})';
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
            bSpr.setFrame(frame);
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
        var attachedEntity:en.Mob = null;
        function onSecondHit(hitTarget:Entity, this_:Bool=false):Void {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(2);
            if (this_) {
                atk.dmgMultiplier = cast(this.get_curSkillInf().props.pct, Float);
            }
            atk.addTag(14);
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var var47: Float;
                    if (e == null) {
                        var47 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var var54: Float;
                        var54 = b.cx + b.xr - (e.cx + e.xr);
                        var var70: Float;
                        var70 = b.cy + b.yr - half * b.hei - (e.cy + e.yr - half * e.hei);
                        var47 = var54 * var54 + var70 * var70;
                    }
                    dist = Math.sqrt(var47);
                }
                var range = this.get_curSkillInf().props.range;
                if (dist < cast(range,Float) && e.life > 0 && !e.cd.fastCheck.exists(188743680)) {
                    var bump:Null<Float> = cast(this.get_curSkillInf().props.bump,Float) * (cast(range,Float)-dist) / cast(range,Float) + 0.5;
                    var bumpDir = b.dir;
                    e.bump(cast(bump,Float)*bumpDir*(0.9+Math.random()*0.29999999999999993),-cast(bump,Float)/4.0*(0.95+Math.random()*0.15000000000000013),null);
                    e.setAffectS(65, 5.0);
                    e.setAffectS(104, 0.5, Const.scaleHeroValueToTier(this.get_curSkillInf().props.power2,this.owner.getRelevantTierFor(this.item)), null);
                }
            }
            var var20: en.Mob = attachedEntity;
            if (var20 != null) {
                var life2: Int = attachedEntity.life;
                if (life2 > 0) {
                    var var131: en.Mob;
                    var131 = attachedEntity;
                    if (!var131.destroyed) {
                        var cd2: tool.Cooldown;
                        cd2 = attachedEntity.cd;
                        cd2._unsetK(713031680);
                        var cd3: tool.Cooldown;
                        cd3 = attachedEntity.cd;
                        cd3._setF(188743680, 0.5 * attachedEntity.cd.baseFps, false);
                        tool.atk.AttackUtils.hit(atk, attachedEntity);
                        if (atk.isSuccess()) {
                            this.doWallShake(attachedEntity, b);
                        }
                    }
                }
            }
            if (hitTarget != null && hitTarget.life > 0 && !hitTarget.destroyed) {
                var attachedEntityCd: tool.Cooldown = hitTarget.cd;
                attachedEntityCd._setF(188743680, 0.5 * hitTarget.cd.baseFps, false);
                tool.atk.AttackUtils.hit(atk, hitTarget);
                if (atk.isSuccess()) {
                    this.doWallShake(hitTarget, b);
                }
            }
        }
        b.pierceCount += 99999;
        b.switchToMagicOnPierce = false;
        b.onBulletHit = function(hitTarget:Entity, hitInfo:tool.atk.AttackData):Void {
            var var7: en.Mob = attachedEntity;
            if (var7 != null) {
                if (attachedEntity.life <= 0 || attachedEntity.destroyed) {
                    attachedEntity = null;
                }
            }
            if (!b.cd.fastCheck.exists(702545920)) {
                var var67: en.Mob = attachedEntity;
                if (var67 == null && hitInfo.isSuccess() && Std.is(hitTarget, en.Mob) && hitTarget.life > 0 && !hitTarget.cd.fastCheck.exists(188743680)) {
                    attachedEntity = (cast hitTarget : en.Mob);
                    if (!Std.is(hitTarget, en.mob.Boss) && !Std.is(hitTarget, en.mob.boss.giant.Hand)) {
                        attachedEntity.interruptSkills();
                    }
                    attachedEntity.setAffectS(8, 0.1);
                    var cd2: tool.Cooldown;
                    cd2 = attachedEntity.cd;
                    cd2._setF(713031680, attachedEntity.cd.baseFps, false);
                    var attachTimer: Int;
                    attachTimer = 99999;
                    var resistant: Bool;
                    if (Std.is(attachedEntity, en.Mob)) {
                        var var142: en.Mob;
                        var142 = attachedEntity;
                        if (var142._infos == null) {
                            var142._infos = Data.mob.byId.get(var142.type);
                        }
                        resistant = cast(var142._infos.props.bumpResistance, Float) > 0.0;
                    } else {
                        resistant = false;
                    }
                    if (resistant) {
                        var baseTime: Float;
                        baseTime = cast(this.itemInf.props.range, Float) / (cast(this.get_curSkillInf().props.speed, Float) * 0.9) * 2.0;
                        var var162: en.Mob;
                        var162 = attachedEntity;
                        if (var162._infos == null) {
                            var162._infos = Data.mob.byId.get(var162.type);
                        }
                        var var178: Float;
                        var178 = 1.0 - cast(var162._infos.props.bumpResistance, Float) * 0.75;
                        var pct: Float;
                        pct = (var178 < 0.0 ? 0.0 : (var178 > 99999.0 ? 99999.0 : var178));
                        attachTimer = Std.int(baseTime * pct);
                    }
                    if (attachTimer == 0) {
                        if (Std.is(attachedEntity, en.mob.boss.MamaTick)) {
                            attachTimer = 4;
                        }
                    }
                    var cd3: tool.Cooldown;
                    cd3 = b.cd;
                    var var198: Float;
                    var198 = Math.ffloor(attachTimer * 1000.0) / 1000.0;
                    var get3: tool.Cooldown.CdInst;
                    get3 = cd3.fastCheck.get(1396703232);
                    if (!(get3 != null && var198 < get3.frames && false)) {
                        if (var198 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var198;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(1396703232, var198);
                                cd3.fastCheck.set(1396703232, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                } else {
                    var var218: en.Mob;
                    var218 = attachedEntity;
                    if (var218 != null) {
                        var is2: Bool;
                        is2 = Std.is(hitTarget, en.Mob);
                        var var41 = onSecondHit;
                        var41(hitTarget, is2);
                    }
                }
            } else {
                hitTarget.bump(2 * b.dir, -0.25, null);
            }
        };
        b.onReachMaxDist = () -> {
            var cd2: tool.Cooldown;
            var get2: tool.Cooldown.CdInst;
            var cd3: tool.Cooldown;
            var get3: tool.Cooldown.CdInst;
            var atk: tool.atk.AttackData;
            var bSpr: Array<Dynamic>;
            var var5: en.Mob = attachedEntity;
            if (var5 != null) {
                var life2: Int = attachedEntity.life;
                if (life2 > 0) {
                    var var30: en.Mob = attachedEntity;
                    if (!var30.destroyed) {
                        cd2 = attachedEntity.cd;
                        get2 = cd2.fastCheck.get(713031680);
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                        cd3 = attachedEntity.cd;
                        get3 = cd3.fastCheck.get(1396703232);
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                        attachedEntity.bump(2 * b.dir, -0.25, null);
                        atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(atk, attachedEntity);
                        attachedEntity = null;
                    }
                }
            }
            return;
        };
        var setPosFluid: ((Entity, Float, Float) -> Void) = __anon_36335;
        b.onFixedUpdate = () -> {
            var cd2: tool.Cooldown;
            var get2: tool.Cooldown.CdInst;
            var cd3: tool.Cooldown;
            var get3: tool.Cooldown.CdInst;
            var var5: en.Mob = attachedEntity;
            if (var5 == null) {
                return;
            }
            var targetX: Float = (b.cx + b.xr) * 24.0;
            var targetY: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5 + attachedEntity.hei * 0.5;
            var cx: Int = Std.int(targetX / 24.0);
            var cy: Int = Std.int(targetY / 24.0);
            var map2: LevelMap = this.owner._level.map;
            var var91: Bool;
            if (map2.hasColl(cx, cy)) {
                var map3: LevelMap = this.owner._level.map;
                var91 = !(map3.hasColl(cx, cy - 1));
            } else {
                var91 = false;
            }
            if (var91) {
                targetY = (cy - 0.1) * 24.0;
                cy = Std.int(targetY / 24.0);
            }
            var map4: LevelMap = this.owner._level.map;
            if (!(map4.hasColl(cx, cy - 1))) {
                setPosFluid(attachedEntity, targetX, targetY);
            }
            attachedEntity.setAffectS(9, 0.016666666666666666);
            var life2: Int = attachedEntity.life;
            if (life2 > 0) {
                var var148: en.Mob = attachedEntity;
                if (!var148.destroyed && !b.cd.fastCheck.exists(1396703232)) {
                    cd2 = attachedEntity.cd;
                    cd2._unsetK(713031680);
                    cd3 = attachedEntity.cd;
                    cd3._unsetK(1396703232);
                    attachedEntity.bump(2 * b.dir, -0.25, null);
                    attachedEntity = null;
                }
            }
            return;
        };
        b.onBlock = function(hitInfo:Bool):Void {
            if (!hitInfo) {
                var var6: en.Mob = attachedEntity;
                if (var6 != null) {
                    onSecondHit(null);
                }
            }
        };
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
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon((switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }), null);
        atk.addTag(2);
        if (this_) {
            atk.dmgMultiplier = cast((switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf().props.pct, Float);
        }
        atk.addTag(14);
        for (e in (cast pr.Level.inlineL41((switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var var47: Float;
                if (e == null) {
                    var47 = 99999.0;
                } else {
                    var var54: Float;
                    var54 = (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).cx + (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).xr - (e.cx + e.xr);
                    var var70: Float;
                    var70 = (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).cy + (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).yr - 0.020833333333333332 * (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var47 = var54 * var54 + var70 * var70;
                }
                dist = Math.sqrt(var47);
            }
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf();
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props2 = curSkillInf.props;
            var range: Null<Float>;
            range = curSkillInf.props.range;
            var var23: Float;
            var23 = cast(range, Float);
            if (dist < var23 && e.life > 0 && !e.cd.fastCheck.exists(188743680)) {
                var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                curSkillInf2 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf();
                var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                props3 = curSkillInf2.props;
                var bump: Null<Float>;
                bump = curSkillInf2.props.bump;
                var var84: Float;
                var84 = cast(bump, Float);
                var23 = cast(range, Float);
                var23 -= dist;
                bump = var84 * var23 / cast(range, Float) + 0.5;
                var bumpDir: Int;
                bumpDir = (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }).dir;
                var var89: Float;
                var89 = cast(bump, Float);
                var23 = bumpDir;
                var var94: Float;
                var94 = var89 * var23 * (0.9 + Math.random() * 0.29999999999999993);
                var23 = cast(bump, Float);
                var23 = -var23;
                var23 /= 4.0;
                var23 *= 0.95 + Math.random() * 0.15000000000000013;
                e.bump(var94, var23, null);
                e.setAffectS(65, 5.0);
                var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                curSkillInf3 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).get_curSkillInf();
                var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                props4 = curSkillInf3.props;
                var propsPower2: Dynamic;
                propsPower2 = curSkillInf3.props.power2;
                var owner2: en.Hero;
                owner2 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).owner;
                var var112: tool.weap.bow.HeavyBow;
                var112 = (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; });
                var item2: tool.InventItem;
                item2 = var112.item;
                var relevantTierFor: Int;
                relevantTierFor = owner2.getRelevantTierFor(var112.item);
                var23 = Const.scaleHeroValueToTier(propsPower2, relevantTierFor);
                e.setAffectS(104, 0.5, var23, null);
            }
        }
        var var20: en.Mob = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0];
        if (var20 != null) {
            var life2: Int = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].life;
            if (life2 > 0) {
                var var131: en.Mob;
                var131 = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0];
                if (!var131.destroyed) {
                    var cd2: tool.Cooldown;
                    cd2 = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].cd;
                    cd2._unsetK(713031680);
                    var cd3: tool.Cooldown;
                    cd3 = (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].cd;
                    cd3._setF(188743680, 0.5 * (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0].cd.baseFps, false);
                    tool.atk.AttackUtils.hit(atk, (switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0]);
                    if (atk.isSuccess()) {
                        (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).doWallShake((switch (b) { case __ClosureCtx_23391.Ctx(_, __param, _): __param; })[0], (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }));
                    }
                }
            }
        }
        if (attachedEntity != null && attachedEntity.life > 0 && !attachedEntity.destroyed) {
            var attachedEntityCd: tool.Cooldown = attachedEntity.cd;
            attachedEntityCd._setF(188743680, 0.5 * attachedEntity.cd.baseFps, false);
            tool.atk.AttackUtils.hit(atk, attachedEntity);
            if (atk.isSuccess()) {
                (switch (b) { case __ClosureCtx_23391.Ctx(_, _, __param): __param; }).doWallShake(attachedEntity, (switch (b) { case __ClosureCtx_23391.Ctx(__param, _, _): __param; }));
            }
        }
    }

    public static function __anon_36333(b: __ClosureCtx_23393, attachedEntity: Entity, onSecondHit: tool.atk.AttackData): Void {
        var var7: en.Mob = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
        if (var7 != null) {
            var life2: Int = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].life;
            var var57: Array<Dynamic>;
            if (life2 > 0) {
                var var54: en.Mob;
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
            var var31: Bool;
            if (var67 == null && onSecondHit.isSuccess() && Std.is(attachedEntity, en.Mob) && attachedEntity.life > 0 && !attachedEntity.cd.fastCheck.exists(188743680)) {
                var var78: Array<Dynamic>;
                var78 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; });
                var78[0] = (cast attachedEntity : en.Mob);
                if (!Std.is(attachedEntity, en.mob.Boss) && !Std.is(attachedEntity, en.mob.boss.giant.Hand)) {
                    (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].interruptSkills();
                }
                (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].setAffectS(8, 0.1);
                var cd2: tool.Cooldown;
                cd2 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].cd;
                cd2._setF(713031680, (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0].cd.baseFps, false);
                var attachTimer: Int;
                attachTimer = 99999;
                if (Std.is((switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0], en.Mob)) {
                    var var142: en.Mob;
                    var142 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                    if (var142._infos == null) {
                        var142._infos = Data.mob.byId.get(var142.type);
                    }
                    var31 = cast(var142._infos.props.bumpResistance, Float) > 0.0;
                } else {
                    var31 = false;
                }
                if (var31) {
                    var baseTime: Float;
                    baseTime = cast((switch (b) { case __ClosureCtx_23393.Ctx(_, _, _, __param): __param; }).itemInf.props.range, Float) / (cast((switch (b) { case __ClosureCtx_23393.Ctx(_, _, _, __param): __param; }).get_curSkillInf().props.speed, Float) * 0.9) * 2.0;
                    var var162: en.Mob;
                    var162 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                    if (var162._infos == null) {
                        var162._infos = Data.mob.byId.get(var162.type);
                    }
                    var var178: Float;
                    var178 = 1.0 - cast(var162._infos.props.bumpResistance, Float) * 0.75;
                    var pct: Float;
                    pct = (var178 < 0.0 ? 0.0 : (var178 > 99999.0 ? 99999.0 : var178));
                    attachTimer = Std.int(baseTime * pct);
                }
                if (attachTimer == 0) {
                    var31 = Std.is((switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0], en.mob.boss.MamaTick);
                    if (var31) {
                        attachTimer = 4;
                    }
                }
                var cd3: tool.Cooldown;
                cd3 = (switch (b) { case __ClosureCtx_23393.Ctx(__param, _, _, _): __param; }).cd;
                var var198: Float;
                var198 = Math.ffloor(attachTimer * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst;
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
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(1396703232, var198);
                            cd3.fastCheck.set(1396703232, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
            } else {
                var var218: en.Mob;
                var218 = (switch (b) { case __ClosureCtx_23393.Ctx(_, __param, _, _): __param; })[0];
                if (var218 != null) {
                    var is2: Bool;
                    is2 = Std.is(attachedEntity, en.Mob);
                    var var41: ((Entity, ?Null<Bool>) -> Void);
                    var41 = (switch (b) { case __ClosureCtx_23393.Ctx(_, _, __param, _): __param; });
                    var31 = is2;
                    var var42: hl.Ref<Bool>;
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
