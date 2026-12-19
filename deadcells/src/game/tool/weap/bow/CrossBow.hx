// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class CrossBow extends tool.weap.BaseBow {
    public var angs: Array<Float>;
    public var hookSent: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.angs = [0.0, -0.19634954084936207, 0.19634954084936207, -0.5497787143782138, 0.5497787143782138];
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        this.hookSent = false;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        var propsPct: Float = cast(super.get_curSkillInf().props.pct, Float);
        if (r >= propsPct && !this.hookSent) {
            this.hookSent = true;
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.overrideBaseDamage(1);
            atk.addTag(12);
            var owner2: Entity = this.owner;
            var var3: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var var53: Null<Float> = super.get_curSkillInf().props.speed;
            if (var53 == null) {
                var53 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(owner2, atk, var3, var53, "smallArrow");
            b.init();
            b.shootFromWeapon(this);
            b.pierceCount += -99;
            b.hasGravity = false;
            b.maxDist = cast(super.get_curSkillInf().props.range, Float) * 24.0;
            b.tail = en.BulletTail.Custom("fxChain", 3247327, 0.8, 0.4);
            b.removeAmmoDrop();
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
                    var pivot2: SpritePivot;
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (bSpr.groupName != "kunai") {
                bSpr.groupName = "kunai";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib3: SpriteLib;
                lib3 = bSpr.lib;
                var groupName2: String;
                groupName2 = bSpr.groupName;
                var var31: LibGroup;
                if (groupName2 == null) {
                    var31 = lib3.currentGroup;
                } else {
                    var31 = lib3.groups.get(groupName2);
                }
                bSpr.group = var31;
                var lib2: SpriteLib;
                lib2 = bSpr.lib;
                var groupName3: String;
                groupName3 = bSpr.groupName;
                var var95: LibGroup;
                if (groupName3 == null) {
                    var95 = lib2.currentGroup;
                } else {
                    var95 = lib2.groups.get(groupName3);
                }
                var var36: FrameData;
                if (var95 == null) {
                    var36 = null;
                } else {
                    var36 = var95.frames[0];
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
            b.ignoreTrashMobs = true;
            b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        var var8: Float;
        var var34: Float;
        var var41: Float;
        var var54: Float;
        var var60: Int;
        var var78: Float;
        var var80: Float;
        var var90: Float;
        var var103: Float;
        var var153: Int;
        var var167: Float;
        var var210: Float;
        if (a == null || !a.isSuccess() || e.life <= 0 || e.destroyed) {
            return;
        }
        var arg0Owner: en.Hero = this.owner;
        if (e == null) {
            var8 = 99999.0;
        } else {
            if (e == null) {
                var34 = 99999.0;
            } else {
                var41 = arg0Owner.cx + arg0Owner.xr - (e.cx + e.xr);
                var54 = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var34 = var41 * var41 + var54 * var54;
            }
            var8 = Math.sqrt(var34);
        }
        if (var8 >= 3.0) {
            var arg0Owner2: en.Hero = this.owner;
            if (arg0Owner2 == null) {
                var60 = e.dir;
            } else {
                var60 = ((arg0Owner2.cx + arg0Owner2.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast(this.get_curSkillInf().props.bump, Float);
            var var75: Float = var60 * propsBump;
            var arg0Owner5: en.Hero = this.owner;
            if (e == null) {
                var78 = 99999.0;
            } else {
                if (e == null) {
                    var80 = 99999.0;
                } else {
                    var90 = arg0Owner5.cx + arg0Owner5.xr - (e.cx + e.xr);
                    var103 = arg0Owner5.cy + arg0Owner5.yr - 0.020833333333333332 * arg0Owner5.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var80 = var90 * var90 + var103 * var103;
                }
                var78 = Math.sqrt(var80);
            }
            var var113: Float = var75 * var78 / cast(this.get_curSkillInf().props.range, Float);
            e.bump(var113, 0.0, null);
        }
        var var127: Float = cast(this.get_curSkillInf().props.duration, Float) * (0.2 + 0.8 * e.getDiminishingFactor(24, 5, 15, null));
        e.setAffectS(9, var127);
        var var139: Float = cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(25, 1, 5, null);
        e.setAffectS(15, var139);
        e.disableRepellingForS(this.get_curSkillInf().charge, true);
        this.owner._level.fx.hookGrab(e, 3247327);
        var fx2: Fx = this.owner._level.fx;
        var shootX: Float = this.get_shootX();
        var arg0Owner6: en.Hero = this.owner;
        if (e == null) {
            var153 = arg0Owner6.dir;
        } else {
            var153 = ((e.cx + e.xr) * 24.0 < (arg0Owner6.cx + arg0Owner6.xr) * 24.0 ? -1 : 1);
        }
        var arg0Owner3: en.Hero = this.owner;
        if (e == null) {
            var167 = 99999.0;
        } else {
            var var173: Float = (arg0Owner3.cx + arg0Owner3.xr) * 24.0;
            var var183: Float = (arg0Owner3.cy + arg0Owner3.yr) * 24.0 - arg0Owner3.hei * 0.5;
            var var189: Float = (e.cx + e.xr) * 24.0;
            var var199: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var167 = Math.sqrt((var173 - var189) * (var173 - var189) + (var183 - var199) * (var183 - var199));
        }
        var shootY: Float = this.get_shootY();
        var arg0Owner4: en.Hero = this.owner;
        if (e == null) {
            var210 = 99999.0;
        } else {
            var var216: Float = (arg0Owner4.cx + arg0Owner4.xr) * 24.0;
            var var226: Float = (arg0Owner4.cy + arg0Owner4.yr) * 24.0 - arg0Owner4.hei * 0.5;
            var var232: Float = (e.cx + e.xr) * 24.0;
            var var241: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var210 = Math.sqrt((var216 - var232) * (var216 - var232) + (var226 - var241) * (var226 - var241));
        }
        fx2.lockChain(shootX + var153 * var167 * 0.5, shootY, var210, (this.owner.dir == 1 ? 0.0 : 3.14), 3247327, null);
    };
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var n: Int = this.angs.length;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var power2: Dynamic = super.get_curSkillInf().power;
        var initialDmg: Float;
        if (power2 == null) {
            initialDmg = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    initialDmg = cast(power2, Float);
                case TBool:
                    initialDmg = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var22):
                    if (var22 != hl.types.ArrayBase) {
                        if (var22 != String) {
                            initialDmg = 0.0;
                        } else {
                            var var36: String;
                            if (power2 == null) {
                                var36 = null;
                            } else {
                                var36 = Std.string(power2);
                            }
                            initialDmg = cast(Std.parseInt("0x" + var36.substr(1, 999)), Int);
                        }
                    } else {
                        var var87: Array<Float>;
                        var87 = power2;
                        if (var87.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var97: Float;
                                var97 = var87[0];
                                var var28: Float;
                                if (null == null) {
                                    var28 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var107: Float;
                                    var107 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var107;
                                    var28 = 0.9 + ((Std.int(var107) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var119: Float;
                                var119 = var97 * var28;
                                var var132: Float;
                                if (Type.typeof(var87[0]) == Type.ValueType.TInt) {
                                    var132 = Std.int((var119 > 0.0 ? var119 + 0.5 : (var119 < 0.0 ? var119 - 0.5 : 0.0)));
                                } else {
                                    var132 = var119;
                                }
                                initialDmg = var132;
                            } else {
                                initialDmg = var87[0];
                            }
                        } else {
                            if (false) {
                                initialDmg = (var87[0] + var87[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var150: Float;
                                    var150 = var87[0];
                                    initialDmg = var150 + Math.random() * (var87[1] - var150);
                                } else {
                                    var var166: Float;
                                    var166 = var87[0];
                                    var var174: Float;
                                    var174 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var174;
                                    initialDmg = var166 + ((Std.int(var174) & 1073741823) : Int) % 10007 / 10007.0 * (var87[1] - var166);
                                }
                            }
                        }
                    }
                default:
                    initialDmg = 0.0;
            }
        }
        atk.overrideBaseDamage(initialDmg / n);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1530920960));
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._unsetK(1530920960);
        super.stopCritFeedback();
        var i: Int = 0;
        var volleyDmg: haxe.ds.ObjectMap<Dynamic,Dynamic> = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        while (i < n) {
            if (!super.consumeAmmo()) {
                break;
            }
            var ang: Float;
            if (this.owner.dir == 1) {
                ang = this.angs[i];
            } else {
                ang = 3.14 - this.angs[i];
            }
            var var232: Null<Float> = 1.2;
            if (var232 == null) {
                var232 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var232, "smallArrow");
            b.init();
            b.shootFromWeapon(this);
            b.maxDist = (cast 11) * 0.8 * 24.0;
            b.tail = en.BulletTail.Line(16744448, 0.3, null);
            var bSpr: HSprite = b.spr;
            var lib2: SpriteLib = bSpr.lib;
            if (0 < 0 || !lib2.groups.exists("smallBolt") || (lib2.groups.get("smallBolt") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "smallBolt";
            }
            var var57: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
            var groups2: haxe.ds.StringMap<LibGroup> = lib2.groups;
            var get3: Dynamic = lib2.groups.get("smallBolt");
            var var259: LibGroup = get3;
            var frames2: Array<FrameData> = cast var259.frames;
            var var262: Int = var57(var259.frames.length);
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
                var var288: LibGroup;
                if (groupName2 == null) {
                    var288 = lib4.currentGroup;
                } else {
                    var288 = lib4.groups.get(groupName2);
                }
                bSpr.group = var288;
                var lib3: SpriteLib = bSpr.lib;
                var groupName3: String = bSpr.groupName;
                var var292: LibGroup;
                if (groupName3 == null) {
                    var292 = lib3.currentGroup;
                } else {
                    var292 = lib3.groups.get(groupName3);
                }
                var var64: FrameData;
                if (var292 == null) {
                    var64 = null;
                } else {
                    var64 = var292.frames[var262];
                }
                bSpr.frameData = var64;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}($var262)';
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
                bSpr.setFrame(var262);
            } else {
                bSpr.setEmptyTexture();
            }
            var var332: Null<Float> = cast 2;
            if (var332 == null) {
                var332 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16719904, 1.2 * cast(var332, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.hitLightIntensity = 1.0 / n;
            var fx2: Fx = this.owner._level.fx;
            var shootX: Float = super.get_shootX();
            var shootY: Float = this.get_shootY();
            var tailColor: Int = b.getTailColor();
            fx2.shoot(shootX, shootY, ang, tailColor);
            b.beforeHit = function(e: Entity, atk: tool.atk.AttackData) {
        if (volleyDmg.exists(e)) {
            atk.volleyDmg = cast(volleyDmg.get(e), Int);
        }
    };
            b.onBulletHit = function(e: Entity, atk: tool.atk.AttackData) {
        var toSet: Int;
        if (!atk.isSuccess()) {
            return;
        }
        if (volleyDmg.exists(e)) {
            toSet = cast(volleyDmg.get(e), Int) + atk.inflictedDmg;
        } else {
            toSet = atk.inflictedDmg;
        }
        volleyDmg.set(e, toSet);
    };
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), (atk.hasTag(2) ? 16755200 : 33023), 48.0, 0.8, null, null);
    }
}
