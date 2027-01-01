// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MagicBow extends tool.weap.BaseBow {
    public var hitEntityIds: Array<Int>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitEntityIds = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var arrowCount: Int = (cast(this.itemInf.props.count, Int) : Int) * (this.item.hasAffix("DoubleBullets") ? 2 : 1);
        var range: Null<Float> = this.itemInf.props.range;
        var dist: Null<Float> = this.itemInf.props.distance;
        var speed: Null<Float> = this.itemInf.props.speed;
        var homingAngle: Null<Float> = this.itemInf.props.limit;
        var comboBuffMultiplier: Null<Float> = this.itemInf.props.buff;
        var spreadAngle: Null<Float> = this.itemInf.props.ang;
        var spreadPosOffset: Null<Float> = this.itemInf.props.offsetY;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var i: Int = 0;
        var hitEntityIds: Array<Int> = this.hitEntityIds;
        (cast hitEntityIds.splice(0, hitEntityIds.length) : Array<Int>);
        var arrowsToShoot: Float = (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo ? arrowCount : Math.min(arrowCount, this.item.ammo));
        while (i < arrowsToShoot) {
            if (!super.consumeAmmo()) {
                break;
            }
            var spreadStartAngle: Float = (arrowsToShoot - 1.0) * cast(spreadAngle, Float) / 2.0;
            var speed2: Null<Float> = speed;
            if (speed == null) {
                speed2 = 1.0;
            }
            var bullet: en.bu.MagicBowArrow = new en.bu.MagicBowArrow(this.owner, atk, (this.owner.dir == 1 ? 0.0 : 3.14) - spreadStartAngle + cast(spreadAngle, Float) * i, cast(range, Float), cast(dist, Float), cast(homingAngle, Float), speed2);
            bullet.init();
            var spreadStartPos: Float = (arrowsToShoot - 1.0) * cast(spreadPosOffset, Float) / 2.0;
            bullet.shootFromWeapon(this, 0.0, (-spreadStartPos + cast(spreadPosOffset, Float) * i) * this.owner.dir);
            bullet.maxDist = (cast 11) * 24.0;
            var curSkillInf: Data.Weapon_strikeChain = super.get_curSkillInf();
            var line: en.BulletTail = en.BulletTail.Line((cast(curSkillInf.glowColor, Int)), 0.3, null);
            bullet.tail = line;
            var bulletSpr: HSprite = bullet.spr;
            var rtVisualLibrary:SpriteLib = null;
            var rtVisualFrame:Int = 0;
            if (rtVisualLibrary != null) {
                if (rtVisualLibrary.pages == null || rtVisualLibrary.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bulletSpr.allocated && bulletSpr.lib != null) {
                    bulletSpr.lib.removeChild(bulletSpr);
                }
                bulletSpr.lib = rtVisualLibrary;
                if (bulletSpr.allocated) {
                    bulletSpr.lib.addChild(bulletSpr);
                }
                if (bulletSpr.pivot.isUndefined) {
                    var pivot: SpritePivot = bulletSpr.pivot;
                    pivot.centerFactorX = bulletSpr.lib.defaultCenterX;
                    pivot.centerFactorY = bulletSpr.lib.defaultCenterY;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                }
            }
            if ("magicalArrow" != bulletSpr.groupName) {
                bulletSpr.groupName = "magicalArrow";
            }
            if (!bulletSpr.destroyed && bulletSpr.lib != null && bulletSpr.groupName != null) {
                var lib3: SpriteLib = bulletSpr.lib;
                var groupName2: String = bulletSpr.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bulletSpr.group = currentGroup;
                var lib2: SpriteLib = bulletSpr.lib;
                var groupName3: String = bulletSpr.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame]);
                bulletSpr.frameData = frame;
                if (bulletSpr.frameData == null) {
                    throw 'Unknown frame: ${bulletSpr.groupName}(${rtVisualFrame})';
                }
                if (bulletSpr.rawTile == null) {
                    bulletSpr.rawTile = bulletSpr.lib.pages[bulletSpr.frameData.page].clone();
                } else {
                    bulletSpr.rawTile.setTexture(bulletSpr.lib.pages[bulletSpr.frameData.page].innerTex);
                }
                if (bulletSpr.lastPage != bulletSpr.frameData.page && bulletSpr.onPageChange != null) {
                    bulletSpr.onPageChange();
                }
                bulletSpr.lastPage = bulletSpr.frameData.page;
                bulletSpr.setFrame(rtVisualFrame);
            } else {
                bulletSpr.setEmptyTexture();
            }
            var curSkillInf2: Data.Weapon_strikeChain = super.get_curSkillInf();
            var glowColor: Int = cast(curSkillInf2.glowColor, Int);
            var value: Null<Float> = cast 2;
            if (value == null) {
                value = 1.0;
            }
            bullet.removeAllLights(true);
            var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
            bullet.createLight(glowColor, 1.2 * cast(value, Float), 5.0 * rand, 0.35);
            bullet.hitLightIntensity = 1.0 / arrowCount;
            var curSkillInf3: Data.Weapon_strikeChain = super.get_curSkillInf();
            bullet.setGlowColor(cast(curSkillInf3.glowColor, Int), null, null, null);
            bullet.beforeHit = (entity2, atk) -> {
        var dmgPower2: Float;
        var value3: Float;
        var hitCount: Int = 0;
        for (id in this.hitEntityIds) {
            if (id == entity2.__uid) {
                var propsCount: Int = cast(this.itemInf.props.count, Int);
                if (propsCount >= hitCount) {
                    hitCount++;
                }
            }
        }
        var dmgPower: Dynamic = atk.baseDmg;
        var dmgRng: libs.Rand = null;
        var dmgDet: Bool = false;
        var dmgPower2: Float;
        if (dmgPower == null) {
            dmgPower2 = 0.0;
        } else {
            switch (Type.typeof(dmgPower)) {
                case TInt, TFloat:
                    dmgPower2 = cast(dmgPower, Float);
                case TBool:
                    dmgPower2 = (cast(dmgPower, Bool) == true ? 1.0 : 0.0);
                case TClass(dmgCls):
                    if (dmgCls != hl.types.ArrayBase) {
                        if (dmgCls != String) {
                            dmgPower2 = 0.0;
                        } else {
                            dmgPower2 = cast(Std.parseInt("0x" + ((dmgPower == null ? null : Std.string(dmgPower))).substr(1, 999)), Int);
                        }
                    } else {
                        var dmgArr: Array<Float> = dmgPower;
                        if (dmgArr.length == 1) {
                            if (dmgDet || Cdb.NO_RANDOM) {
                                dmgPower2 = dmgArr[0];
                            } else {
                                var dmgBase: Float = dmgArr[0];
                                var dmgFactor: Float;
                                if (dmgRng == null) {
                                    dmgFactor = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    dmgFactor = 0.9 + dmgRng.rand() * 0.20000000000000007;
                                }
                                var dmgVal: Float;
                                dmgVal = dmgBase * dmgFactor;
                                dmgPower2 = ((Type.typeof(dmgArr[0]) == Type.ValueType.TInt ? Std.int((dmgVal > 0.0 ? dmgVal + 0.5 : (dmgVal < 0.0 ? dmgVal - 0.5 : 0.0))) : dmgVal));
                            }
                        } else {
                            if (dmgDet) {
                                dmgPower2 = (dmgArr[0] + dmgArr[1]) * 0.5;
                            } else {
                                if (dmgRng == null) {
                                    var dmgLo: Float;
                                    dmgLo = dmgArr[0];
                                    var dmgHi: Float = dmgArr[1];
                                    dmgPower2 = dmgLo + Math.random() * (dmgHi - dmgLo);
                                } else {
                                    var dmgLow: Float;
                                    dmgLow = dmgArr[0];
                                    dmgPower2 = dmgLow + dmgRng.rand() * (dmgArr[1] - dmgLow);
                                }
                            }
                        }
                    }
                default:
                    dmgPower2 = 0.0;
            }
        }
        atk.overrideBaseDamage(dmgPower2 * Math.pow(cast(comboBuffMultiplier, Float), hitCount));
        return;
    };
            var onBulletHit: ((Entity, tool.atk.AttackData) -> Void) = (entity2, atk) -> {
        this.hitEntityIds.push(entity2.__uid);
        if (atk != null && atk.hitResult == HitResult.Miss) {
            bullet.disableTracking();
        }
        return;
    };
            bullet.onBulletHit = onBulletHit;
            if (bulletsOut != null) {
                bulletsOut.push(bullet);
            }
            var fx2: Fx = this.owner._level.fx;
            fx2.shoot((super.get_shootX()), (super.get_shootY()), ((this.owner.dir == 1 ? 0.0 : 3.14)), (bullet.getTailColor()));
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
