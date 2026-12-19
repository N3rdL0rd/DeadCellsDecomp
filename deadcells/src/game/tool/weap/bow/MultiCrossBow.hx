// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MultiCrossBow extends tool.weap.BaseBow {
    public var angDir: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.angDir = Std.random(2) * 2 - 1;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function playShootAnim(): Void {
        var sprLib: SpriteLib = this.owner.spr.lib;
        var shootAnimId: String = super.getShootAnimId();
        var var7: LibGroup;
        if (shootAnimId == null) {
            var7 = sprLib.currentGroup;
        } else {
            var7 = sprLib.groups.get(shootAnimId);
        }
        var a: Array<Int> = var7.anim;
        this.owner.spr.get_anim().playCustomSequence(super.getShootAnimId(), a[a.length - (4 + Std.random(3))], a[a.length - 1], null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        if (!super.consumeAmmo()) {
            return;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.onHit = function(b: Entity, e: Entity) {
        var var18: LevelMap;
        var var47: LevelMap;
        var eCx: Int;
        var var52: Int;
        var eYr: Float;
        var var20: LevelMap;
        var groundYr: Float;
        var var27: Bool;
        var var78: LevelMap;
        var var80: Int;
        var var81: Int;
        e.setAffectS(9, e.getDiminishingFactor(30, 10, 30, null) * 0.06);
        var propsBump: Float = cast(this.get_curSkillInf().props.bump, Float);
        if (propsBump > 0.0) {
            var var40: Float = b.dir * cast(this.get_curSkillInf().props.bump, Float);
            var var43: Float = 0.9 + Math.random() * 0.20000000000000007;
            if (e._level != null) {
                if (e._level == null) {
                    var18 = null;
                } else {
                    var18 = e._level.map;
                }
                if (var18 != null) {
                    if (e._level == null) {
                        var47 = null;
                    } else {
                        var47 = e._level.map;
                    }
                    eCx = e.cx;
                    var52 = e.cy + 1;
                    if (eCx < 0 || eCx >= var47.wid || var52 < 0 || var52 >= var47.hei || var47.collisions[eCx + var52 * var47.wid] & 1 != 0) {
                        eYr = e.yr;
                        if (e._level == null) {
                            var20 = null;
                        } else {
                            var20 = e._level.map;
                        }
                        groundYr = var20.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                        if (eYr >= groundYr && e.dy == 0.0) {
                            var27 = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var78 = null;
                                } else {
                                    var78 = e._level.map;
                                }
                                var80 = e.cx;
                                var81 = e.cy;
                                var27 = var80 >= 0 && var80 < var78.wid && var81 >= 0 && var81 < var78.hei && var78.collisions[var80 + var81 * var78.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var78 = null;
                            } else {
                                var78 = e._level.map;
                            }
                            var80 = e.cx;
                            var81 = e.cy;
                            var27 = var80 >= 0 && var80 < var78.wid && var81 >= 0 && var81 < var78.hei && var78.collisions[var80 + var81 * var78.wid] & 512 != 0;
                        } else {
                            var27 = false;
                        }
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            var var104: Float = var40 * var43 * (var27 ? 1.0 : 1.4) * e.getDiminishingFactor(31, 30, 90, null);
            e.bump(var104, 0.0, null);
        }
    };
        var var8: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var angDir2: Int = this.angDir;
        var propsBump2: Float = cast(super.get_curSkillInf().props.bump, Float);
        var a: Float = var8 + angDir2 * (Math.random() * propsBump2);
        var var71: Null<Float> = cast 1;
        if (var71 == null) {
            var71 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, a, var71, "smallArrow");
        b.init();
        b.shootFromWeapon(this, cast 0, cast -2);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 0.1 + Math.random() * 0.30000000000000004, null);
        var bSpr: HSprite = b.spr;
        var lib2: SpriteLib = bSpr.lib;
        if (0 < 0 || !lib2.groups.exists("smallBolt") || (lib2.groups.get("smallBolt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "smallBolt";
        }
        var var97: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("smallBolt") : LibGroup).frames.length);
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
        if (bSpr.groupName != "smallBolt") {
            bSpr.groupName = "smallBolt";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib4: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var123: LibGroup;
            if (groupName2 == null) {
                var123 = lib4.currentGroup;
            } else {
                var123 = lib4.groups.get(groupName2);
            }
            bSpr.group = var123;
            var lib3: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var127: LibGroup;
            if (groupName3 == null) {
                var127 = lib3.currentGroup;
            } else {
                var127 = lib3.groups.get(groupName3);
            }
            var var48: FrameData;
            if (var127 == null) {
                var48 = null;
            } else {
                var48 = var127.frames[var97];
            }
            bSpr.frameData = var48;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($var97)';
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
            bSpr.setFrame(var97);
        } else {
            bSpr.setEmptyTexture();
        }
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var168: Null<Float> = 1.5;
        if (var168 == null) {
            var168 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var168, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.beforeHit = (e, a) -> a.setTag(2, e.affects[15].length > 0);
        this.owner.onInvisibilityBreakingAction();
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), a, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        super.executeAffixes();
        this.affixesDone = false;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.4);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
        this.angDir *= -1;
    }
}
