// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class FrostBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function doTail(b: en.Bullet): Void {
        if (this.destroyed) {
            return;
        }
        this.owner._level.fx.tailFrost(b, Const.color("IceColor"));
        var bSpr: HSprite = b.spr;
        bSpr.scaleY *= -1.0;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var c: Int = Const.color("IceColor");
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast Const.value0("ShootRange"), null, null);
        var b: en.Bullet = en.Bullet.shoot(this.owner, atk, ang, 1.2, "smallArrow");
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast Const.value0("ShootRange")) * 24.0;
        b.tail = en.BulletTail.Line(c, 0.3, cast 1);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "ballArrow");
        b.sprScaleY = 0.4;
        b.spr.colorize(c);
        b.spr.blendMode = h2d.BlendMode.Add;
        var value3: Null<Float> = cast 2;
        if (value3 == null) {
            value3 = 1.0;
        }
        b.removeAllLights(true);
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(c, 1.2 * cast(value3, Float), 5.0 * rand, 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData): Void {
    var pickFlag: Bool = false;
    var pickLimit: Null<Int> = null;
                this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
                this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
                if (a.isSuccess()) {
                    var f: Float = e.getDiminishingFactor(27, 5, 30, null);
                    e.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                    var owner: en.Hero = this.owner;
                    var ee: tool.Team.TeamIterator;
                    if (owner._team == null) {
                        ee = null;
                    } else {
                        var team: tool.Team = owner._team;
                        ee = team.opponentsIterator.reset(team);
                    }
                    while (ee.hasNext()) {
                        var ee2: Entity = ee.next();
                        var inRange: Bool;
                        if (ee2 != e) {
                            var dist: Float;
                            if (ee2 == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (ee2 == null) {
                                    distSq = 99999.0;
                                } else {
                                    var bullet: en.Bullet = b;
                                    var cx3: Float = bullet.cx;
                                    var bullet2: en.Bullet = b;
                                    var value7: Float = cx3 + bullet2.xr;
                                    var ee1Cx2: Float = ee2.cx;
                                    var value8: Float = value7 - (ee1Cx2 + ee2.xr);
                                    var bullet3: en.Bullet = b;
                                    var cy3: Float = bullet3.cy;
                                    var bullet4: en.Bullet = b;
                                    var value9: Float = cy3 + bullet4.yr;
                                    var bullet5: en.Bullet = b;
                                    var value3: Float = value9 - 0.020833333333333332 * bullet5.hei;
                                    var ee1Cy2: Float = ee2.cy;
                                    var value10: Float = ee1Cy2 + ee2.yr;
                                    var value4: Float = value3 - (value10 - 0.020833333333333332 * ee2.hei);
                                    distSq = value8 * value8 + value4 * value4;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            inRange = dist <= cast(this.get_curSkillInf().props.range, Float);
                        } else {
                            inRange = false;
                        }
                        var sightCheckCase: Bool;
                        if (inRange) {
                            sightCheckCase = b.sightCheck(ee2, pickFlag);
                        } else {
                            sightCheckCase = false;
                        }
                        if (sightCheckCase) {
                            f = ee2.getDiminishingFactor(27, 5, 30, null);
                            ee2.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                        }
                    }
                    Bresenham.iterateDisc(b.cx, b.cy, 2, function(x2: Int, y: Int) {
                if (b.sightCheckCase(x2, y, (null : Null<Int>))) {
                    this.owner._level.addTickAreaAffectS(x2, y, 92, 4.0, 0.0);
                }
            });
                }
        };
        b.onBlock = function(e: Bool): Void {
            this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
            this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
        };
        b.doExtraTail = this.doTail.bind(b);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }
}
