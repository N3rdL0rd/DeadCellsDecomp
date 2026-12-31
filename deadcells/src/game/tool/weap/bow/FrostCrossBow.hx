// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class FrostCrossBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.autoFireTickS = cast(this.wInfos.strikeChain[0].props.tick, Float);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 22, this.get_shootY(), 20.0, r, 3127504, null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        if (!super.consumeAmmo()) {
            return;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var owner: Entity = this.owner;
        var value: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var speed: Null<Float> = super.get_curSkillInf().props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner, atk, value, speed, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = super.get_curSkillInf().area.width * 24.0;
        b.tail = en.BulletTail.Line(767893, 0.1 + Math.random() * 0.30000000000000004, null);
        var bSpr: HSprite = b.spr;
        var rtLib:SpriteLib = null;
        var rtRandom = Std.random;
        var lib: SpriteLib = bSpr.lib;
        var rtFrame = 0;
        if (rtFrame < 0 || !lib.groups.exists("iceArrow") || (lib.groups.get("iceArrow") : LibGroup).frames.length <= rtFrame) {
            throw "Unknown group " + "iceArrow";
        }
        var n: Int = (rtRandom == null ? Std.random : rtRandom)((lib.groups.get("iceArrow") : LibGroup).frames.length);
                bSpr.set(rtLib, "iceArrow", n);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        var value3: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(65497, 1.2 * cast(value2, Float), 5.0 * value3, 0.35);
        b.onFixedUpdate = function() {
        b._level.addTickAreaAffectS(b.cx, b.cy + -1, 92, 4.0, 0.0);
        b._level.addTickAreaAffectS(b.cx, b.cy, 92, 4.0, 0.0);
        b._level.addTickAreaAffectS(b.cx, b.cy + 1, 92, 4.0, 0.0);
    };
        b.onBulletHit = function(e: Entity, atk: tool.atk.AttackData) {
        if (atk.isSuccess()) {
            e.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(39, 4, 9, null));
        }
    };
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null, (null : Null<Float>), null);
        }
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), (this.owner.dir == 1 ? 0.0 : 3.14), 767893);
        super.executeAffixes();
        this.affixesDone = false;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.6);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}

class FrostCrossBowOffHand extends tool.weap.dual.OffHandRanged {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        if (super.getMainWeapon() == null || super.getMainWeapon().item.ammo <= 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo)) {
            super.interrupt();
        }
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 22, this.get_shootY(), 20.0, r, super.get_curSkillInf().fxProps.fxInnerColor, null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        if (!super.consumeAmmo()) {
            return;
        }
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!super.canHit(e1, null)) {
                continue;
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(14);
            atk.setTag(2, e1.affects[23].length > 0);
            atk.onHit = function(b: Entity, e: Entity) {
        var flag: Bool;
        var flag2: Bool;
        e.setAffectS(9, e.getDiminishingFactor(29, 10, 30, null) * 0.06);
        if (e._level != null && (e._level == null ? null : e._level.map) != null) {
            if (!(((e._level == null ? null : e._level.map)).hasColl(e.cx, (e.cy + 1)) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0)) {
                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                    var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                    var cx: Int = e.cx;
                    var cy: Int = e.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            e.bump((b.dir * (0.02 + Math.random() * 0.06999999999999999)), (Math.random() * 0.02 * (Std.random(2) * 2 - 1)), null);
        } else {
            e.bump((b.dir * (0.01 + Math.random() * 0.03)), 0.0, null);
        }
        if (atk.hasTag(2)) {
            for (ammo in (cast pr.Level.inlineL41(e._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (ammo.snappedEnt != null) {
                    var ammoSnappedEnt: Entity = ammo.snappedEnt;
                    flag2 = ammoSnappedEnt.life > 0 && !ammoSnappedEnt.destroyed;
                } else {
                    flag2 = false;
                }
                if (flag2 && (e == null || ammo.snappedEnt == e)) {
                    ammo.fallFromEntity(true);
                }
            }
        }
    };
            tool.atk.AttackUtils.hit(atk, e1);
        }
        super.executeAffixes();
        this.affixesDone = false;
        this.owner.bump(-this.owner.dir * 0.3, 0.0, null);
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var curCx: Int = this.owner.cx;
        while (true) {
            var owner3: en.Hero = this.owner;
            var levelMap2: LevelMap;
            if (owner3._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = owner3._level.map;
            }
            var flag3: Bool;
            if (!(levelMap2.hasColl(curCx, (this.owner.cy - 1)))) {
                var n: Int = curCx - this.owner.cx;
                var area: tool.Area;
                if (this.areas != null) {
                    area = this.areas[super.get_cycle()];
                } else {
                    area = null;
                }
                flag3 = (((n < 0 ? -n : n))) < area.widPx / 24.0;
            } else {
                flag3 = false;
            }
            if (!flag3) {
                break;
            }
            curCx += this.owner.dir;
        }
        var curPx: Float = (curCx + 0.5 - 0.4 * this.owner.dir) * 24.0;
        var emptyAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        emptyAtk.overrideBaseDamage(0);
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, emptyAtk, ang, value, "smallArrow");
        b.init();
        b.maxDist = 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 0.3 + Math.random() * 0.3, null);
        {
        var glow: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glow, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        }
        var bSpr: HSprite = b.spr;
        var rtLib:SpriteLib = null;
        var rtRandom = Std.random;
        var lib2: SpriteLib = bSpr.lib;
        var rtFrame = 0;
        if (rtFrame < 0 || !lib2.groups.exists("iceArrow") || (lib2.groups.get("iceArrow") : LibGroup).frames.length <= rtFrame) {
            throw "Unknown group " + "iceArrow";
        }
        var n2: Int = (rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("iceArrow") : LibGroup).frames.length);
        if (rtLib != null) {
            if (rtLib.pages == null || rtLib.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = rtLib;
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
        if ("iceArrow" != bSpr.groupName) {
            bSpr.groupName = "iceArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib4: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var currentGroup: LibGroup;
            if (groupName2 == null) {
                currentGroup = lib4.currentGroup;
            } else {
                currentGroup = lib4.groups.get(groupName2);
            }
            bSpr.group = currentGroup;
            var lib3: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var currentGroup2: LibGroup;
            if (groupName3 == null) {
                currentGroup2 = lib3.currentGroup;
            } else {
                currentGroup2 = lib3.groups.get(groupName3);
            }
            var frame: FrameData;
            if (currentGroup2 == null) {
                frame = null;
            } else {
                frame = currentGroup2.frames[n2];
            }
            bSpr.frameData = frame;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($n2)';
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
            bSpr.setFrame(n2);
        } else {
            bSpr.setEmptyTexture();
        }
        b.shootFromWeapon(super.getMainWeapon(), (cast 0 : Float));
        b.setPosPixel(curPx, (this.get_shootY()));
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        var startX: Float = super.get_shootX() + this.owner.dir * 15;
        var value3: Float = startX - curPx;
        var dist: Float = (value3 < 0.0 ? -value3 : value3);
        dist /= 1.5;
        var tailX: Float = curPx - this.owner.dir * dist;
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        this.owner._level.fx.railgunLine(startX, this.get_shootY(), curPx, this.get_shootY(), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 1.0, 2.0, 0.3);
        this.owner._level.fx.tailLineFree(tailX, this.get_shootY(), curPx, this.get_shootY(), 16777215, 1.0, 1.0, 0.5);
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null);
        }
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.6);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
