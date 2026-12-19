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
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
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
        var owner2: Entity = this.owner;
        var var9: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var var12: Null<Float> = super.get_curSkillInf().props.speed;
        if (var12 == null) {
            var12 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, atk, var9, var12, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = super.get_curSkillInf().area.width * 24.0;
        b.tail = en.BulletTail.Line(767893, 0.1 + Math.random() * 0.30000000000000004, null);
        var bSpr: HSprite = b.spr;
        var lib2: SpriteLib = bSpr.lib;
        if (0 < 0 || !lib2.groups.exists("iceArrow") || (lib2.groups.get("iceArrow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "iceArrow";
        }
        var var88: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("iceArrow") : LibGroup).frames.length);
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
                var pivot2: SpritePivot;
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "iceArrow") {
            bSpr.groupName = "iceArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib4: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var114: LibGroup;
            if (groupName2 == null) {
                var114 = lib4.currentGroup;
            } else {
                var114 = lib4.groups.get(groupName2);
            }
            bSpr.group = var114;
            var lib3: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var118: LibGroup;
            if (groupName3 == null) {
                var118 = lib3.currentGroup;
            } else {
                var118 = lib3.groups.get(groupName3);
            }
            var var42: FrameData;
            if (var118 == null) {
                var42 = null;
            } else {
                var42 = var118.frames[var88];
            }
            bSpr.frameData = var42;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($var88)';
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
            bSpr.setFrame(var88);
        } else {
            bSpr.setEmptyTexture();
        }
        var var157: Null<Float> = cast 2;
        if (var157 == null) {
            var157 = 1.0;
        }
        b.removeAllLights(true);
        var var163: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(65497, 1.2 * cast(var157, Float), 5.0 * var163, 0.35);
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
            super.playReleaseSfx(null, null, false, null, null);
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
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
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
            var var81: tool.Team = owner2._team;
            e = var81.opponentsIterator.reset(var81);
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
        var var15: LevelMap;
        var var39: LevelMap;
        var eCx: Int;
        var var44: Int;
        var eYr: Float;
        var var17: LevelMap;
        var groundYr: Float;
        var var24: Bool;
        var var70: LevelMap;
        var var72: Int;
        var var73: Int;
        var ammoSnappedEnt: Entity;
        var var127: Bool;
        e.setAffectS(9, e.getDiminishingFactor(29, 10, 30, null) * 0.06);
        if (e._level != null) {
            if (e._level == null) {
                var15 = null;
            } else {
                var15 = e._level.map;
            }
            if (var15 != null) {
                if (e._level == null) {
                    var39 = null;
                } else {
                    var39 = e._level.map;
                }
                eCx = e.cx;
                var44 = e.cy + 1;
                if (eCx < 0 || eCx >= var39.wid || var44 < 0 || var44 >= var39.hei || var39.collisions[eCx + var44 * var39.wid] & 1 != 0) {
                    eYr = e.yr;
                    if (e._level == null) {
                        var17 = null;
                    } else {
                        var17 = e._level.map;
                    }
                    groundYr = var17.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                    if (eYr >= groundYr && e.dy == 0.0) {
                        var24 = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var70 = null;
                            } else {
                                var70 = e._level.map;
                            }
                            var72 = e.cx;
                            var73 = e.cy;
                            var24 = var72 >= 0 && var72 < var70.wid && var73 >= 0 && var73 < var70.hei && var70.collisions[var72 + var73 * var70.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        if (e._level == null) {
                            var70 = null;
                        } else {
                            var70 = e._level.map;
                        }
                        var72 = e.cx;
                        var73 = e.cy;
                        var24 = var72 >= 0 && var72 < var70.wid && var73 >= 0 && var73 < var70.hei && var70.collisions[var72 + var73 * var70.wid] & 512 != 0;
                    } else {
                        var24 = false;
                    }
                }
            } else {
                var24 = false;
            }
        } else {
            var24 = false;
        }
        if (!var24) {
            var var93: Float = b.dir * (0.02 + Math.random() * 0.06999999999999999);
            var var104: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            e.bump(var93, var104, null);
        } else {
            var var113: Float = b.dir * (0.01 + Math.random() * 0.03);
            e.bump(var113, 0.0, null);
        }
        if (atk.hasTag(2)) {
            for (ammo in (cast pr.Level.inlineL41(e._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (ammo.snappedEnt != null) {
                    ammoSnappedEnt = ammo.snappedEnt;
                    var127 = ammoSnappedEnt.life > 0 && !ammoSnappedEnt.destroyed;
                } else {
                    var127 = false;
                }
                if (var127 && (e == null || ammo.snappedEnt == e)) {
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
            var var23: LevelMap;
            if (owner3._level == null) {
                var23 = null;
            } else {
                var23 = owner3._level.map;
            }
            var var107: Int = this.owner.cy - 1;
            var var29: Bool;
            if (!(curCx < 0 || curCx >= var23.wid || var107 < 0 || var107 >= var23.hei || var23.collisions[curCx + var107 * var23.wid] & 1 != 0)) {
                var var123: Int = curCx - this.owner.cx;
                var var128: tool.Area;
                if (this.areas != null) {
                    var128 = this.areas[super.get_cycle()];
                } else {
                    var128 = null;
                }
                var var133: Float = (var123 < 0 ? -var123 : var123);
                var widPx2: Float = var128.widPx;
                var29 = var133 < var128.widPx / 24.0;
            } else {
                var29 = false;
            }
            if (!var29) {
                break;
            }
            curCx += this.owner.dir;
        }
        var curPx: Float = (curCx + 0.5 - 0.4 * this.owner.dir) * 24.0;
        var emptyAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        emptyAtk.overrideBaseDamage(0);
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, emptyAtk, ang, var32, "smallArrow");
        b.init();
        b.maxDist = 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 0.3 + Math.random() * 0.3, null);
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var156: Null<Float> = cast 2;
        if (var156 == null) {
            var156 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var156, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var bSpr: HSprite = b.spr;
        var lib2: SpriteLib = bSpr.lib;
        if (0 < 0 || !lib2.groups.exists("iceArrow") || (lib2.groups.get("iceArrow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "iceArrow";
        }
        var var181: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("iceArrow") : LibGroup).frames.length);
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
                var pivot2: SpritePivot;
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "iceArrow") {
            bSpr.groupName = "iceArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib4: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var206: LibGroup;
            if (groupName2 == null) {
                var206 = lib4.currentGroup;
            } else {
                var206 = lib4.groups.get(groupName2);
            }
            bSpr.group = var206;
            var lib3: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var210: LibGroup;
            if (groupName3 == null) {
                var210 = lib3.currentGroup;
            } else {
                var210 = lib3.groups.get(groupName3);
            }
            var var59: FrameData;
            if (var210 == null) {
                var59 = null;
            } else {
                var59 = var210.frames[var181];
            }
            bSpr.frameData = var59;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($var181)';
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
            bSpr.setFrame(var181);
        } else {
            bSpr.setEmptyTexture();
        }
        var mainWeapon: tool.Cooldown.Weapon = super.getMainWeapon();
        b.shootFromWeapon(mainWeapon, cast 0);
        var shootY: Float = this.get_shootY();
        b.setPosPixel(curPx, shootY);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        var startX: Float = super.get_shootX() + this.owner.dir * 15;
        var var258: Float = startX - curPx;
        var dist: Float = (startX - curPx < 0.0 ? -var258 : var258);
        dist /= 1.5;
        var startX2: Float = curPx - this.owner.dir * dist;
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        this.owner._level.fx.railgunLine(startX, this.get_shootY(), curPx, this.get_shootY(), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 1.0, 2.0, 0.3);
        this.owner._level.fx.tailLineFree(startX2, this.get_shootY(), curPx, this.get_shootY(), 16777215, 1.0, 1.0, 0.5);
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.6);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
