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
            var visible: ((Float) -> Bool);
            visible = (r) -> this.bulletSprite.set_visible(false);
            var visible2: ((Float) -> Void);
            visible2 = visible;
            s.dynOnInterrupt = visible2;
        }
    }

    public override function onBowCharging(r: Float): Void {
        if (r > 0.57) {
            this.bulletSprite.set_visible(true);
            var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var bulletSprite2: HSprite = this.bulletSprite;
            var x: Float = this.get_shootX() + Math.cos(ang) * 15.0;
            var y: Float = this.get_shootY() + Math.sin(ang) * 15.0;
            bulletSprite2.x = x;
            bulletSprite2.y = y;
            var bulletSprite3: HSprite = this.bulletSprite;
            bulletSprite3.scaleX = this.owner.dir;
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        this.bulletSprite.set_visible(false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var owner: en.Hero = this.owner;
        var speed: Null<Float> = super.get_curSkillInf().props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner, atk, ang, speed, "smallArrow");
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
                var pivot: SpritePivot = bSpr.pivot;
                pivot.centerFactorX = bSpr.lib.defaultCenterX;
                pivot.centerFactorY = bSpr.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
            }
        }
        var groupKey = "heavyArrow";
        if (groupKey != bSpr.groupName) {
            bSpr.groupName = "heavyArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            bSpr.group = currentGroup;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var frame2: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[frame]);
            bSpr.frameData = frame2;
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
        bSpr2.scaleX *= 0.5;
        bSpr2.scaleY *= 0.5;
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        var value: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2, 5.0 * value, 0.35);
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
                    var value2: Float;
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var value3: Float;
                        value3 = b.cx + b.xr - (e.cx + e.xr);
                        var value4: Float;
                        value4 = b.cy + b.yr - half * b.hei - (e.cy + e.yr - half * e.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    dist = Math.sqrt(value2);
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
            var attachedEntity4: en.Mob = attachedEntity;
            if (attachedEntity4 != null) {
                var life: Int = attachedEntity.life;
                if (life > 0) {
                    var attachedEntity5: en.Mob;
                    attachedEntity5 = attachedEntity;
                    if (!attachedEntity5.destroyed) {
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
            var attachedEntity3: en.Mob = attachedEntity;
            if (attachedEntity3 != null) {
                if (attachedEntity.life <= 0 || attachedEntity.destroyed) {
                    attachedEntity = null;
                }
            }
            if (!b.cd.fastCheck.exists(702545920)) {
                var attachedEntity6: en.Mob = attachedEntity;
                if (attachedEntity6 == null && hitInfo.isSuccess() && Std.is(hitTarget, en.Mob) && hitTarget.life > 0 && !hitTarget.cd.fastCheck.exists(188743680)) {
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
                        var attachedEntity8: en.Mob;
                        attachedEntity8 = attachedEntity;
                        if (attachedEntity8._infos == null) {
                            attachedEntity8._infos = Data.mob.byId.get(attachedEntity8.type);
                        }
                        resistant = cast(attachedEntity8._infos.props.bumpResistance, Float) > 0.0;
                    } else {
                        resistant = false;
                    }
                    if (resistant) {
                        var baseTime: Float;
                        baseTime = cast(this.itemInf.props.range, Float) / (cast(this.get_curSkillInf().props.speed, Float) * 0.9) * 2.0;
                        var attachedEntity9: en.Mob;
                        attachedEntity9 = attachedEntity;
                        if (attachedEntity9._infos == null) {
                            attachedEntity9._infos = Data.mob.byId.get(attachedEntity9.type);
                        }
                        var value5: Float;
                        value5 = 1.0 - cast(attachedEntity9._infos.props.bumpResistance, Float) * 0.75;
                        var pct: Float;
                        pct = (value5 < 0.0 ? 0.0 : (value5 > 99999.0 ? 99999.0 : value5));
                        attachTimer = Std.int(baseTime * pct);
                    }
                    if (attachTimer == 0) {
                        if (Std.is(attachedEntity, en.mob.boss.MamaTick)) {
                            attachTimer = 4;
                        }
                    }
                    var cd3: tool.Cooldown;
                    cd3 = b.cd;
                    var frames: Float;
                    frames = Math.ffloor(attachTimer * 1000.0) / 1000.0;
                    var get3: tool.Cooldown.ToolCdInst;
                    get3 = cd3.fastCheck.get(1396703232);
                    if (!(get3 != null && frames < get3.frames && false)) {
                        if (frames <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = frames;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(1396703232, frames);
                                cd3.fastCheck.set(1396703232, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    var attachedEntity10: en.Mob;
                    attachedEntity10 = attachedEntity;
                    if (attachedEntity10 != null) {
                        var is2: Bool;
                        is2 = Std.is(hitTarget, en.Mob);
                        var onSecondHit2 = onSecondHit;
                        onSecondHit2(hitTarget, is2);
                    }
                }
            } else {
                hitTarget.bump(2 * b.dir, -0.25, null);
            }
        };
        b.onReachMaxDist = () -> {
            var cd2: tool.Cooldown;
            var get2: tool.Cooldown.ToolCdInst;
            var cd3: tool.Cooldown;
            var get3: tool.Cooldown.ToolCdInst;
            var atk: tool.atk.AttackData;
            var bSpr: Array<Dynamic>;
            var attachedEntity2: en.Mob = attachedEntity;
            if (attachedEntity2 != null) {
                var life: Int = attachedEntity.life;
                if (life > 0) {
                    var attachedEntity11: en.Mob = attachedEntity;
                    if (!attachedEntity11.destroyed) {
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
        var setPosFluid: ((Entity, Float, Float) -> Void) = function(e: Entity, x: Float, y: Float): Void {
            e.cx = Std.int(x / 24.0);
            e.cy = Std.int(y / 24.0);
            e.xr = (x - e.cx * 24) / 24.0;
            e.yr = (y - e.cy * 24) / 24.0;
        };
        b.onFixedUpdate = () -> {
            var cd2: tool.Cooldown;
            var get2: tool.Cooldown.ToolCdInst;
            var cd3: tool.Cooldown;
            var get3: tool.Cooldown.ToolCdInst;
            var attachedEntity2: en.Mob = attachedEntity;
            if (attachedEntity2 == null) {
                return;
            }
            var targetX: Float = (b.cx + b.xr) * 24.0;
            var targetY: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5 + attachedEntity.hei * 0.5;
            var cx: Int = Std.int(targetX / 24.0);
            var cy: Int = Std.int(targetY / 24.0);
            var map2: LevelMap = this.owner._level.map;
            var flag: Bool;
            if (map2.hasColl(cx, cy)) {
                var map3: LevelMap = this.owner._level.map;
                flag = !(map3.hasColl(cx, cy - 1));
            } else {
                flag = false;
            }
            if (flag) {
                targetY = (cy - 0.1) * 24.0;
                cy = Std.int(targetY / 24.0);
            }
            var map4: LevelMap = this.owner._level.map;
            if (!(map4.hasColl(cx, cy - 1))) {
                setPosFluid(attachedEntity, targetX, targetY);
            }
            attachedEntity.setAffectS(9, 0.016666666666666666);
            var life: Int = attachedEntity.life;
            if (life > 0) {
                var attachedEntity12: en.Mob = attachedEntity;
                if (!attachedEntity12.destroyed && !b.cd.fastCheck.exists(1396703232)) {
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
                var attachedEntity7: en.Mob = attachedEntity;
                if (attachedEntity7 != null) {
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
            var bulletSprite: HSprite = this.bulletSprite;
            if (bulletSprite != null && bulletSprite.parent != null) {
                bulletSprite.parent.removeChild(bulletSprite);
            }
            this.bulletSprite = null;
        }
    }
}
