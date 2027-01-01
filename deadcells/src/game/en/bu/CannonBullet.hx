// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class CannonBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [133, 1428, 38538];

    public var reflectLight: HSprite;
    public var weaponProps: Data.Item_props;

    public function new(from: Entity, a: tool.atk.AttackData, ang: Float, weaponProps: Data.Item_props, spd: Null<Float> = 1.0) {
        super(from, a, ang, spd, null);
        this.parent = from;
        this.weaponProps = weaponProps;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr.set(assetsGameElements, "cannonballAlly");
        this.spr.setCenterRatio(0.5, 0.5);
        var hSprite: HSprite = Assets.gameElements.h_get("cannonballAllyLight", 0.5, 0.5);
        this.reflectLight = hSprite;
        this._level.scroller.addChildAt(this.reflectLight, Const.DP_FOREGROUND);
        super.set_easeSpritePos(true);
    }

    public override function dispose(): Void {
        super.dispose();
        var reflectLight: HSprite = this.reflectLight;
        if (reflectLight != null && reflectLight.parent != null) {
            reflectLight.parent.removeChild(reflectLight);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var reflectLight: HSprite = this.reflectLight;
        reflectLight.x = this.spr.x;
        reflectLight.y = this.spr.y;
    }

    public function explode(bomb: Entity, a: tool.atk.AttackData): Void {
        this._level.fx.deflagration(bomb.getFootX(), bomb.getCenterY(), 24.0 * cast(this.weaponProps.distance, Float), 16701503, 9717936);
        this._level.viewport.shakeS(0.6, 0.2, 0.5);
        this._level.lAudio.playEventAt(hxd.Res.sfx.env.explosive_crossbow_hit, bomb.getFootX(), bomb.getCenterY(), 0.5, null, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var distCase: Float;
            if (e2 == null) {
                distCase = 99999.0;
            } else {
                var distSq: Float;
                if (e2 == null) {
                    distSq = 99999.0;
                } else {
                    var value2: Float = bomb.cx + bomb.xr;
                    var value3: Float = value2 - (e2.cx + e2.xr);
                    var value4: Float = bomb.cy + bomb.yr;
                    var value5: Float = value4 - 0.020833333333333332 * bomb.hei;
                    var value6: Float = e2.cy + e2.yr;
                    var value7: Float = value6 - 0.020833333333333332 * e2.hei;
                    distSq = value3 * value3 + (value5 - value7) * (value5 - value7);
                }
                distCase = Math.sqrt(distSq);
            }
            var canBeHitByThis: Bool = e2.canBeHitBy(bomb.parent);
            var flag: Bool;
            if (e2.life > 0 && !e2.destroyed && canBeHitByThis && cast(this.weaponProps.distance, Float) >= distCase) {
                flag = bomb.sightCheck(e2);
            } else {
                flag = false;
            }
            if (flag) {
                a.carrier = bomb;
                a.overrideBaseDamage(this.weaponProps.dps2);
                tool.atk.AttackUtils.hit(a, e2);
                e2.bump((e2 == null ? this.dir : (e2.getFootX() < this.getFootX() ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996) * cast(this.weaponProps.bump, Float), -(0.1 + Math.random() * 0.1) * cast(this.weaponProps.bump, Float), null);
                if (a.isSuccess()) {
                    e2.setAffectS(8, cast(this.weaponProps.duration, Float) * e2.getDiminishingFactor(14, 1, 3, null));
                }
            }
        }
        var flag15: Bool;
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n52: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            flag15 = genBit != null ? this._level.map.infos.flagsProps.genFlags.toInt() & 1 << cast(genBit, Int) != 0 : lootBit != null ? this._level.map.infos.flagsProps.lootFlags.toInt() & 1 << cast(lootBit, Int) != 0 : n52 != null ? this._level.map.infos.flagsProps.gameplayFlags.toInt() & 1 << cast(n52, Int) != 0 : metaBit != null ? this._level.map.infos.flagsProps.metaFlags.toInt() & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? this._level.map.infos.flagsProps.visualFlags.toInt() & 1 << cast(visualBit, Int) != 0 : true);
        } else {
            flag15 = false;
        }
        if (flag15) {
            for (entity in this._level.listCurrentQuadElements) {
                var dist: Float;
                if (entity == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (entity == null) {
                        distSq = 99999.0;
                    } else {
                        var cellX: Float = this.cx + this.xr;
                        var value13: Float = cellX - (entity.cx + entity.xr);
                        var cellY: Float = this.cy + this.yr;
                        var value15: Float = cellY - 0.020833333333333332 * this.hei;
                        var value16: Float = entity.cy + entity.yr;
                        var value17: Float = value16 - 0.020833333333333332 * entity.hei;
                        distSq = value13 * value13 + (value15 - value17) * (value15 - value17);
                    }
                    dist = Math.sqrt(distSq);
                }
                if (dist < cast(this.weaponProps.distance, Float)) {
                    tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, a.baseDmg, null, entity);
                }
            }
        }
    }

    public function transitionToGrenade(): Void {
        var isFromHero: Null<Bool> = true;
        var dx: Null<Float> = this.dx;
        var frict: Null<Float> = this.weaponProps.frict;
        if (frict == null) {
            frict = cast 1;
        }
        if (dx == null) {
            dx = 0.25;
        }
        if (isFromHero == null) {
            isFromHero = false;
        }
        var g: en.gr.RollingBomb = new en.gr.RollingBomb(this.parent, cast(this.weaponProps.duration2, Float), isFromHero, dx, frict);
        g.init();
        g.dir = this.dir;
        g.spr.pivot.copyFrom(this.spr.pivot);
        g.setPosPixel(this.spr.x, this.spr.y + 12.0);
        g.spr.rotation = this.spr.rotation;
        g.cd.unset("tailLock");
        g.onTrigger = () -> this.explode(g, this.atk);
        g.color = 11567312;
        g.updatePositionXY();
        super.destroy();
    }

    public override function reachMaxDist(): Void {
        this.transitionToGrenade();
    }

    public override function onStep(): Void {
        super.onStep();
        var hasColl: Bool;
        if (this.yr > 0.45) {
            var levelMap: LevelMap = this.getLevelMap();
            var cx2: Int = this.cx;
            var belowCy: Int = this.cy + 1;
            hasColl = levelMap.hasColl(cx2, belowCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            this.transitionToGrenade();
        }
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        e.setAffectS(8, cast(this.weaponProps.duration, Float) * e.getDiminishingFactor(13, 1, 3, null));
        e.bump(this.dir * 0.3 * e.getDiminishingFactor(63, 10, 30, null), 0.0, null);
        this.explode(this, this.atk);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.CannonBullet.__eclids;
    }
}
