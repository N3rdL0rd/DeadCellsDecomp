// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class CannonBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [133, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.CannonBullet);

    public var reflectLight: HSprite;
    public var weaponProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };

    public function new(from: Entity, a: tool.atk.AttackData, ang: Float, weaponProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }, spd: Null<Float> = 1.0) {
        super(from, a, ang, spd, null);
        this.parent = from;
        this.weaponProps = weaponProps;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "cannonballAlly") {
            spr2.groupName = "cannonballAlly";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var18: LibGroup;
            if (groupName2 == null) {
                var18 = lib3.currentGroup;
            } else {
                var18 = lib3.groups.get(groupName2);
            }
            spr2.group = var18;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var61: LibGroup;
            if (groupName3 == null) {
                var61 = lib2.currentGroup;
            } else {
                var61 = lib2.groups.get(groupName3);
            }
            var var23: FrameData;
            if (var61 == null) {
                var23 = null;
            } else {
                var23 = var61.frames[0];
            }
            spr2.frameData = var23;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var var32: Null<Float> = 0.5;
        var var33: Null<Float> = 0.5;
        if (var33 == null) {
            var33 = 0.0;
        }
        if (var32 == null) {
            var32 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "cannonballAllyLight", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = cast(var32, Float);
        pivot3.centerFactorY = cast(var33, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.reflectLight = hSprite;
        this._level.scroller.addChildAt(this.reflectLight, Const.DP_FOREGROUND);
        super.set_easeSpritePos(true);
    }

    public override function dispose(): Void {
        super.dispose();
        var reflectLight2: HSprite = this.reflectLight;
        if (reflectLight2 != null && reflectLight2.parent != null) {
            reflectLight2.parent.removeChild(reflectLight2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var reflectLight2: HSprite = this.reflectLight;
        reflectLight2.posChanged = true;
        reflectLight2.x = this.spr.x;
        reflectLight2.posChanged = true;
        reflectLight2.y = this.spr.y;
    }

    public function explode(bomb: Entity, a: tool.atk.AttackData): Void {
        this._level.fx.deflagration((bomb.cx + bomb.xr) * 24.0, (bomb.cy + bomb.yr) * 24.0 - bomb.hei * 0.5, 24.0 * cast(this.weaponProps.distance, Float), 16701503, 9717936);
        this._level.viewport.shakeS(0.6, 0.2, 0.5);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/explosive_crossbow_hit.wav", hxd.res.Sound) : hxd.res.Sound), (bomb.cx + bomb.xr) * 24.0, (bomb.cy + bomb.yr) * 24.0 - bomb.hei * 0.5, 0.5, null, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var132: tool.Team = this._team;
            e = var132.opponentsIterator.reset(var132);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var distCase: Float;
            if (e1 == null) {
                distCase = 99999.0;
            } else {
                var var137: Float;
                if (e1 == null) {
                    var137 = 99999.0;
                } else {
                    var bombCx: Int;
                    bombCx = bomb.cx;
                    var bombCx2: Float;
                    bombCx2 = bomb.cx;
                    var bombXr: Float;
                    bombXr = bomb.xr;
                    var var141: Float;
                    var141 = bombCx2 + bomb.xr;
                    var e1Cx: Int;
                    e1Cx = e1.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e1.cx;
                    var e1Xr: Float;
                    e1Xr = e1.xr;
                    var var145: Float;
                    var145 = var141 - (e1Cx2 + e1.xr);
                    var bombCy: Int;
                    bombCy = bomb.cy;
                    var bombCy2: Float;
                    bombCy2 = bomb.cy;
                    var bombYr: Float;
                    bombYr = bomb.yr;
                    var var149: Float;
                    var149 = bombCy2 + bomb.yr;
                    var bombHei: Float;
                    bombHei = bomb.hei;
                    var var151: Float;
                    var151 = var149 - 0.020833333333333332 * bomb.hei;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    var e1Cy2: Float;
                    e1Cy2 = e1.cy;
                    var e1Yr: Float;
                    e1Yr = e1.yr;
                    var var155: Float;
                    var155 = e1Cy2 + e1.yr;
                    var e1Hei: Float;
                    e1Hei = e1.hei;
                    var var157: Float;
                    var157 = var155 - 0.020833333333333332 * e1.hei;
                    var137 = var145 * var145 + (var151 - var157) * (var151 - var157);
                }
                distCase = Math.sqrt(var137);
            }
            var bombParent: Entity = bomb.parent;
            var canBeHitByThis: Bool;
            canBeHitByThis = e1.canBeHitBy(bomb.parent);
            var var198: Bool;
            if (e1.life > 0 && !e1.destroyed && canBeHitByThis && cast(this.weaponProps.distance, Float) >= distCase) {
                var var42: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var42 = false;
                } else {
                    var var41: LevelMap;
                    if (bomb._level == null) {
                        var41 = null;
                    } else {
                        var41 = bomb._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var41.wid && e1Cy3 >= 0 && e1Cy3 < var41.hei) {
                        var wid2: Int;
                        wid2 = var41.wid;
                        var42 = var41.collisions[e1Cx3 + e1Cy3 * var41.wid] & 1 != 0;
                    } else {
                        var42 = true;
                    }
                }
                if (var42) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var187: Int;
                    var187 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var198 = bomb.sightCheckCase(var187, e1.cy, false, null) || bomb.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var bombCx3: Int;
                    bombCx3 = bomb.cx;
                    var bombCx4: Float;
                    bombCx4 = bomb.cx;
                    var bombXr2: Float;
                    bombXr2 = bomb.xr;
                    var var207: Int;
                    var207 = Std.int((bombCx4 + bomb.xr) * 24.0 / 24.0);
                    var bombCy3: Int;
                    bombCy3 = bomb.cy;
                    var bombCy4: Float;
                    bombCy4 = bomb.cy;
                    var bombYr2: Float;
                    bombYr2 = bomb.yr;
                    var var213: Float;
                    var213 = (bombCy4 + bomb.yr) * 24.0;
                    var bombHei2: Float;
                    bombHei2 = bomb.hei;
                    var var220: Int;
                    var220 = Std.int((var213 - bomb.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var229: Int;
                    var229 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var235: Float;
                    var235 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var242: Int;
                    var242 = Std.int((var235 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var243: Int;
                        var243 = var207;
                        var var51: Int;
                        var51 = var220;
                        var var52: Int;
                        var52 = var229;
                        var var53: Int;
                        var53 = var242;
                        var var245: LevelMap;
                        if (bomb._level == null) {
                            var245 = null;
                        } else {
                            var245 = bomb._level.map;
                        }
                        var var45: LevelMap;
                        var var59: Bool;
                        if (var207 >= 0 && var207 < var245.wid && var220 >= 0 && var220 < var245.hei) {
                            var var264: Bool;
                            if (var207 >= 0 && var207 < var245.wid && var220 >= 0 && var220 < var245.hei) {
                                var wid3: Int;
                                wid3 = var245.wid;
                                var264 = var245.collisions[var207 + var220 * var245.wid] & 1 != 0;
                            } else {
                                var264 = true;
                            }
                            if (var264) {
                                var wid5: Int;
                                wid5 = var245.wid;
                                if (var245.collisions[var207 + var220 * var245.wid] & 4 == 0) {
                                    if (false) {
                                        if (bomb._level == null) {
                                            var45 = null;
                                        } else {
                                            var45 = bomb._level.map;
                                        }
                                        if (var207 >= 0 && var207 < var45.wid && var220 >= 0 && var220 < var45.hei) {
                                            if (var45.collisions[var207 + var220 * var45.wid] & 8 != 0) {
                                                if (var207 < 0 || var207 >= var45.wid || var220 + 1 < 0 || var220 + 1 >= var45.hei || var45.collisions[var207 + (var220 + 1) * var45.wid] & 1 != 0) {
                                                    var59 = var207 >= 0 && var207 < var45.wid && var220 - 1 >= 0 && var220 - 1 < var45.hei && var45.collisions[var207 + (var220 - 1) * var45.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                var59 = true;
                            }
                        } else {
                            if (false) {
                                if (bomb._level == null) {
                                    var45 = null;
                                } else {
                                    var45 = bomb._level.map;
                                }
                                if (var207 >= 0 && var207 < var45.wid && var220 >= 0 && var220 < var45.hei) {
                                    if (var45.collisions[var207 + var220 * var45.wid] & 8 != 0) {
                                        if (var207 < 0 || var207 >= var45.wid || var220 + 1 < 0 || var220 + 1 >= var45.hei || var45.collisions[var207 + (var220 + 1) * var45.wid] & 1 != 0) {
                                            var59 = var207 >= 0 && var207 < var45.wid && var220 - 1 >= 0 && var220 - 1 < var45.hei && var45.collisions[var207 + (var220 - 1) * var45.wid] & 512 != 0;
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            } else {
                                var59 = false;
                            }
                        }
                        var var62: Bool;
                        if (!var59) {
                            var var331: LevelMap;
                            if (bomb._level == null) {
                                var331 = null;
                            } else {
                                var331 = bomb._level.map;
                            }
                            var var333: Int;
                            var333 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var331.wid;
                            var var336: Int;
                            var336 = var207 + var220 * var331.wid;
                            if (var336 >= var331.fastSpots.length) {
                                var62 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var331.fastSpots;
                                var var63: SpotFlags;
                                var63 = var331.fastSpots[var336];
                                if (var63 != null) {
                                    var var341: Int;
                                    if (var333 > 31) {
                                        var341 = var63.high;
                                    } else {
                                        var341 = var63.low;
                                    }
                                    var62 = var341 & 1 << var333 != 0;
                                } else {
                                    var62 = false;
                                }
                            }
                        } else {
                            var62 = true;
                        }
                        var var457: Bool;
                        if (var62) {
                            var var347: LevelMap;
                            if (bomb._level == null) {
                                var347 = null;
                            } else {
                                var347 = bomb._level.map;
                            }
                            var var57: LevelMap;
                            var var66: Bool;
                            if (var229 >= 0 && var229 < var347.wid && var242 >= 0 && var242 < var347.hei) {
                                var var369: Bool;
                                if (var229 >= 0 && var229 < var347.wid && var242 >= 0 && var242 < var347.hei) {
                                    var wid7: Int;
                                    wid7 = var347.wid;
                                    var369 = var347.collisions[var229 + var242 * var347.wid] & 1 != 0;
                                } else {
                                    var369 = true;
                                }
                                if (var369) {
                                    var wid8: Int;
                                    wid8 = var347.wid;
                                    if (var347.collisions[var229 + var242 * var347.wid] & 4 == 0) {
                                        if (false) {
                                            if (bomb._level == null) {
                                                var57 = null;
                                            } else {
                                                var57 = bomb._level.map;
                                            }
                                            if (var229 >= 0 && var229 < var57.wid && var242 >= 0 && var242 < var57.hei) {
                                                if (var57.collisions[var229 + var242 * var57.wid] & 8 != 0) {
                                                    if (var229 < 0 || var229 >= var57.wid || var242 + 1 < 0 || var242 + 1 >= var57.hei || var57.collisions[var229 + (var242 + 1) * var57.wid] & 1 != 0) {
                                                        var66 = var229 >= 0 && var229 < var57.wid && var242 - 1 >= 0 && var242 - 1 < var57.hei && var57.collisions[var229 + (var242 - 1) * var57.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = true;
                                    }
                                } else {
                                    var66 = true;
                                }
                            } else {
                                if (false) {
                                    if (bomb._level == null) {
                                        var57 = null;
                                    } else {
                                        var57 = bomb._level.map;
                                    }
                                    if (var229 >= 0 && var229 < var57.wid && var242 >= 0 && var242 < var57.hei) {
                                        if (var57.collisions[var229 + var242 * var57.wid] & 8 != 0) {
                                            if (var229 < 0 || var229 >= var57.wid || var242 + 1 < 0 || var242 + 1 >= var57.hei || var57.collisions[var229 + (var242 + 1) * var57.wid] & 1 != 0) {
                                                var66 = var229 >= 0 && var229 < var57.wid && var242 - 1 >= 0 && var242 - 1 < var57.hei && var57.collisions[var229 + (var242 - 1) * var57.wid] & 512 != 0;
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                } else {
                                    var66 = false;
                                }
                            }
                            var var67: Bool;
                            if (!var66) {
                                var var438: LevelMap;
                                if (bomb._level == null) {
                                    var438 = null;
                                } else {
                                    var438 = bomb._level.map;
                                }
                                var var440: Int;
                                var440 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var438.wid;
                                var var443: Int;
                                var443 = var229 + var242 * var438.wid;
                                if (var443 >= var438.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var438.fastSpots;
                                    var var448: SpotFlags;
                                    var448 = var438.fastSpots[var443];
                                    if (var448 != null) {
                                        var var452: Int;
                                        if (var440 > 31) {
                                            var452 = var448.high;
                                        } else {
                                            var452 = var448.low;
                                        }
                                        var67 = var452 & 1 << var440 != 0;
                                    } else {
                                        var67 = false;
                                    }
                                }
                            } else {
                                var67 = true;
                            }
                            var457 = !var67;
                        } else {
                            var457 = true;
                        }
                        if (var457) {
                            var198 = false;
                        } else {
                            var var460: Int;
                            var460 = var242 - var220;
                            var var461: Int;
                            var461 = var229 - var207;
                            var var463: Int;
                            var463 = (var460 < 0 ? -var460 : var460);
                            var var465: Int;
                            var465 = (var461 < 0 ? -var461 : var461);
                            var var466: Bool;
                            var466 = var463 > var465;
                            if (var463 > var465) {
                                var243 = var220;
                                var51 = var207;
                                var52 = var242;
                                var53 = var229;
                            }
                            if (var52 < var243) {
                                var var467: Int;
                                var467 = var243;
                                var243 = var52;
                                var52 = var467;
                                var var468: Int;
                                var468 = var51;
                                var51 = var53;
                                var53 = var468;
                            }
                            var var469: Int;
                            var469 = var52 - var243;
                            var var470: Int;
                            var470 = var53 - var51;
                            var var472: Int;
                            var472 = Math.floor((var53 - var51 < 0 ? -var470 : var470));
                            var var476: Int;
                            var476 = Math.floor(var469 / 2.0);
                            var var71: Int;
                            var71 = var51;
                            var var72: Int;
                            var72 = (var51 < var53 ? 1 : -1);
                            var var477: Bool;
                            var477 = true;
                            if (var466) {
                                var var74: Int;
                                var74 = var52 + 1;
                                for (var478 in var243...var74) {
                                    var var480: LevelMap;
                                    if (bomb._level == null) {
                                        var480 = null;
                                    } else {
                                        var480 = bomb._level.map;
                                    }
                                    var var513: LevelMap;
                                    var var80: Bool;
                                    if (var71 >= 0 && var71 < var480.wid && var478 >= 0 && var478 < var480.hei) {
                                        var var499: Bool;
                                        if (var71 >= 0 && var71 < var480.wid && var478 >= 0 && var478 < var480.hei) {
                                            var wid4: Int;
                                            wid4 = var480.wid;
                                            var499 = var480.collisions[var71 + var478 * var480.wid] & 1 != 0;
                                        } else {
                                            var499 = true;
                                        }
                                        if (var499) {
                                            var wid10: Int;
                                            wid10 = var480.wid;
                                            if (var480.collisions[var71 + var478 * var480.wid] & 4 == 0) {
                                                if (false) {
                                                    if (bomb._level == null) {
                                                        var513 = null;
                                                    } else {
                                                        var513 = bomb._level.map;
                                                    }
                                                    if (var71 >= 0 && var71 < var513.wid && var478 >= 0 && var478 < var513.hei) {
                                                        if (var513.collisions[var71 + var478 * var513.wid] & 8 != 0) {
                                                            if (var71 < 0 || var71 >= var513.wid || var478 + 1 < 0 || var478 + 1 >= var513.hei || var513.collisions[var71 + (var478 + 1) * var513.wid] & 1 != 0) {
                                                                var80 = var71 >= 0 && var71 < var513.wid && var478 - 1 >= 0 && var478 - 1 < var513.hei && var513.collisions[var71 + (var478 - 1) * var513.wid] & 512 != 0;
                                                            } else {
                                                                var80 = true;
                                                            }
                                                        } else {
                                                            var80 = false;
                                                        }
                                                    } else {
                                                        var80 = false;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = true;
                                            }
                                        } else {
                                            var80 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (bomb._level == null) {
                                                var513 = null;
                                            } else {
                                                var513 = bomb._level.map;
                                            }
                                            if (var71 >= 0 && var71 < var513.wid && var478 >= 0 && var478 < var513.hei) {
                                                if (var513.collisions[var71 + var478 * var513.wid] & 8 != 0) {
                                                    if (var71 < 0 || var71 >= var513.wid || var478 + 1 < 0 || var478 + 1 >= var513.hei || var513.collisions[var71 + (var478 + 1) * var513.wid] & 1 != 0) {
                                                        var80 = var71 >= 0 && var71 < var513.wid && var478 - 1 >= 0 && var478 - 1 < var513.hei && var513.collisions[var71 + (var478 - 1) * var513.wid] & 512 != 0;
                                                    } else {
                                                        var80 = true;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = false;
                                            }
                                        } else {
                                            var80 = false;
                                        }
                                    }
                                    var var82: Bool;
                                    if (!var80) {
                                        var var567: LevelMap;
                                        if (bomb._level == null) {
                                            var567 = null;
                                        } else {
                                            var567 = bomb._level.map;
                                        }
                                        var var569: Int;
                                        var569 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var567.wid;
                                        var var572: Int;
                                        var572 = var71 + var478 * var567.wid;
                                        if (var572 >= var567.fastSpots.length) {
                                            var82 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var567.fastSpots;
                                            var var577: SpotFlags;
                                            var577 = var567.fastSpots[var572];
                                            if (var577 != null) {
                                                var var581: Int;
                                                if (var569 > 31) {
                                                    var581 = var577.high;
                                                } else {
                                                    var581 = var577.low;
                                                }
                                                var82 = var581 & 1 << var569 != 0;
                                            } else {
                                                var82 = false;
                                            }
                                        }
                                    } else {
                                        var82 = true;
                                    }
                                    if (!var82) {
                                        var477 = false;
                                        break;
                                    }
                                    var var587: Int;
                                    var587 = var476 - var472;
                                    var476 = var587;
                                    if (var587 < 0) {
                                        var71 += var72;
                                        var476 += var469;
                                    }
                                }
                            } else {
                                var var593: Int;
                                var593 = var52 + 1;
                                for (var594 in var243...var593) {
                                    var var596: LevelMap;
                                    if (bomb._level == null) {
                                        var596 = null;
                                    } else {
                                        var596 = bomb._level.map;
                                    }
                                    var var632: LevelMap;
                                    var var687: Bool;
                                    if (var594 >= 0 && var594 < var596.wid && var71 >= 0 && var71 < var596.hei) {
                                        var var618: Bool;
                                        if (var594 >= 0 && var594 < var596.wid && var71 >= 0 && var71 < var596.hei) {
                                            var wid12: Int;
                                            wid12 = var596.wid;
                                            var618 = var596.collisions[var594 + var71 * var596.wid] & 1 != 0;
                                        } else {
                                            var618 = true;
                                        }
                                        if (var618) {
                                            var wid13: Int;
                                            wid13 = var596.wid;
                                            if (var596.collisions[var594 + var71 * var596.wid] & 4 == 0) {
                                                if (false) {
                                                    if (bomb._level == null) {
                                                        var632 = null;
                                                    } else {
                                                        var632 = bomb._level.map;
                                                    }
                                                    if (var594 >= 0 && var594 < var632.wid && var71 >= 0 && var71 < var632.hei) {
                                                        if (var632.collisions[var594 + var71 * var632.wid] & 8 != 0) {
                                                            if (var594 < 0 || var594 >= var632.wid || var71 + 1 < 0 || var71 + 1 >= var632.hei || var632.collisions[var594 + (var71 + 1) * var632.wid] & 1 != 0) {
                                                                var687 = var594 >= 0 && var594 < var632.wid && var71 - 1 >= 0 && var71 - 1 < var632.hei && var632.collisions[var594 + (var71 - 1) * var632.wid] & 512 != 0;
                                                            } else {
                                                                var687 = true;
                                                            }
                                                        } else {
                                                            var687 = false;
                                                        }
                                                    } else {
                                                        var687 = false;
                                                    }
                                                } else {
                                                    var687 = false;
                                                }
                                            } else {
                                                var687 = true;
                                            }
                                        } else {
                                            var687 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (bomb._level == null) {
                                                var632 = null;
                                            } else {
                                                var632 = bomb._level.map;
                                            }
                                            if (var594 >= 0 && var594 < var632.wid && var71 >= 0 && var71 < var632.hei) {
                                                if (var632.collisions[var594 + var71 * var632.wid] & 8 != 0) {
                                                    if (var594 < 0 || var594 >= var632.wid || var71 + 1 < 0 || var71 + 1 >= var632.hei || var632.collisions[var594 + (var71 + 1) * var632.wid] & 1 != 0) {
                                                        var687 = var594 >= 0 && var594 < var632.wid && var71 - 1 >= 0 && var71 - 1 < var632.hei && var632.collisions[var594 + (var71 - 1) * var632.wid] & 512 != 0;
                                                    } else {
                                                        var687 = true;
                                                    }
                                                } else {
                                                    var687 = false;
                                                }
                                            } else {
                                                var687 = false;
                                            }
                                        } else {
                                            var687 = false;
                                        }
                                    }
                                    var var697: Bool;
                                    if (!var687) {
                                        var var689: LevelMap;
                                        if (bomb._level == null) {
                                            var689 = null;
                                        } else {
                                            var689 = bomb._level.map;
                                        }
                                        var var691: Int;
                                        var691 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var689.wid;
                                        var var694: Int;
                                        var694 = var594 + var71 * var689.wid;
                                        if (var694 >= var689.fastSpots.length) {
                                            var697 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var689.fastSpots;
                                            var var700: SpotFlags;
                                            var700 = var689.fastSpots[var694];
                                            if (var700 != null) {
                                                var var704: Int;
                                                if (var691 > 31) {
                                                    var704 = var700.high;
                                                } else {
                                                    var704 = var700.low;
                                                }
                                                var697 = var704 & 1 << var691 != 0;
                                            } else {
                                                var697 = false;
                                            }
                                        }
                                    } else {
                                        var697 = true;
                                    }
                                    if (!var697) {
                                        var477 = false;
                                        break;
                                    }
                                    var var710: Int;
                                    var710 = var476 - var472;
                                    var476 = var710;
                                    if (var710 < 0) {
                                        var71 += var72;
                                        var476 += var469;
                                    }
                                }
                            }
                            var198 = var477;
                        }
                    } else {
                        var var714: Int;
                        var714 = var207;
                        var var715: Int;
                        var715 = var220;
                        var var716: Int;
                        var716 = var229;
                        var var717: Int;
                        var717 = var242;
                        var var83: ((Int, Int) -> Bool);
                        if (false) {
                            var83 = bomb.isPositionEmptyWithoutOneWay;
                        } else {
                            var83 = bomb.isPositionEmpty;
                        }
                        if (var83(var207, var220) && var83(var229, var242)) {
                            var var721: Int;
                            var721 = var242 - var220;
                            var var722: Int;
                            var722 = var229 - var207;
                            var var724: Int;
                            var724 = (var721 < 0 ? -var721 : var721);
                            var var726: Int;
                            var726 = (var722 < 0 ? -var722 : var722);
                            var var727: Bool;
                            var727 = var724 > var726;
                            if (var724 > var726) {
                                var714 = var220;
                                var715 = var207;
                                var716 = var242;
                                var717 = var229;
                            }
                            if (var716 < var714) {
                                var var728: Int;
                                var728 = var714;
                                var714 = var716;
                                var716 = var728;
                                var var729: Int;
                                var729 = var715;
                                var715 = var717;
                                var717 = var729;
                            }
                            var var730: Int;
                            var730 = var716 - var714;
                            var var731: Int;
                            var731 = var717 - var715;
                            var var735: Int;
                            var735 = Math.floor((var717 - var715 < 0 ? -var731 : var731));
                            var var739: Int;
                            var739 = Math.floor(var730 / 2.0);
                            var var740: Int;
                            var740 = var715;
                            var var741: Int;
                            var741 = (var715 < var717 ? 1 : -1);
                            var var742: Bool;
                            var742 = true;
                            if (var727) {
                                var var745: Int;
                                var745 = var716 + 1;
                                for (var746 in var714...var745) {
                                    if (!var83(var740, var746)) {
                                        var742 = false;
                                        break;
                                    }
                                    var var749: Int;
                                    var749 = var739 - var735;
                                    var739 = var749;
                                    if (var749 < 0) {
                                        var740 += var741;
                                        var739 += var730;
                                    }
                                }
                            } else {
                                var var755: Int;
                                var755 = var716 + 1;
                                for (var756 in var714...var755) {
                                    if (!var83(var756, var740)) {
                                        var742 = false;
                                        break;
                                    }
                                    var var759: Int;
                                    var759 = var739 - var735;
                                    var739 = var759;
                                    if (var759 < 0) {
                                        var740 += var741;
                                        var739 += var730;
                                    }
                                }
                            }
                            var198 = var742;
                        } else {
                            var198 = false;
                        }
                    }
                }
            } else {
                var198 = false;
            }
            if (var198) {
                a.carrier = bomb;
                var weaponProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this.weaponProps;
                a.overrideBaseDamage(this.weaponProps.dps2);
                tool.atk.AttackUtils.hit(a, e1);
                var var766: Int;
                if (e1 == null) {
                    var766 = this.dir;
                } else {
                    var cx2: Int;
                    cx2 = this.cx;
                    var cx3: Float;
                    cx3 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var var770: Float;
                    var770 = cx3 + this.xr;
                    var e1Cx7: Int;
                    e1Cx7 = e1.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e1.xr;
                    var766 = ((e1Cx8 + e1.xr) * 24.0 < var770 * 24.0 ? -1 : 1);
                }
                var var785: Float = var766 * (0.4 + Math.random() * 0.19999999999999996);
                var weaponProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this.weaponProps;
                var var789: Float = var785 * cast(this.weaponProps.bump, Float);
                var var795: Float = -(0.1 + Math.random() * 0.1);
                var weaponProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this.weaponProps;
                e1.bump(var789, var795 * cast(this.weaponProps.bump, Float), null);
                if (a.isSuccess()) {
                    var weaponProps5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    weaponProps5 = this.weaponProps;
                    var weaponPropsDuration: Float;
                    weaponPropsDuration = cast(this.weaponProps.duration, Float);
                    var diminishingFactor: Float;
                    diminishingFactor = e1.getDiminishingFactor(14, 1, 3, null);
                    e1.setAffectS(8, weaponPropsDuration * diminishingFactor);
                }
            }
        }
        var var825: Bool;
        if (this._level != null) {
            var var86: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var825 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var825 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var86 != null) {
                        var825 = infosFlagsProps.gameplayFlags & 1 << cast(var86, Int) != 0;
                    } else {
                        if (null != null) {
                            var825 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var825 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var825 = false;
        }
        if (var825) {
            for (entity in this._level.listCurrentQuadElements) {
                var var858: Float;
                if (entity == null) {
                    var858 = 99999.0;
                } else {
                    var var860: Float;
                    if (entity == null) {
                        var860 = 99999.0;
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var865: Float;
                        var865 = cx5 + this.xr;
                        var entityCx: Int;
                        entityCx = entity.cx;
                        var entityCx2: Float;
                        entityCx2 = entity.cx;
                        var entityXr: Float;
                        entityXr = entity.xr;
                        var var870: Float;
                        var870 = var865 - (entityCx2 + entity.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var874: Float;
                        var874 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var877: Float;
                        var877 = var874 - 0.020833333333333332 * this.hei;
                        var entityCy: Int;
                        entityCy = entity.cy;
                        var entityCy2: Float;
                        entityCy2 = entity.cy;
                        var entityYr: Float;
                        entityYr = entity.yr;
                        var var881: Float;
                        var881 = entityCy2 + entity.yr;
                        var entityHei: Float;
                        entityHei = entity.hei;
                        var var884: Float;
                        var884 = var881 - 0.020833333333333332 * entity.hei;
                        var860 = var870 * var870 + (var877 - var884) * (var877 - var884);
                    }
                    var858 = Math.sqrt(var860);
                }
                var weaponProps6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                weaponProps6 = this.weaponProps;
                if (var858 < cast(this.weaponProps.distance, Float)) {
                    var var893: pr.Level;
                    var893 = this._level;
                    tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, a.baseDmg, null, entity);
                }
            }
        }
    }

    public function transitionToGrenade(): Void {
        var var3: Null<Bool> = true;
        var var5: Null<Float> = this.dx;
        var var6: Null<Float> = this.weaponProps.frict;
        if (var6 == null) {
            var6 = cast 1;
        }
        if (var5 == null) {
            var5 = 0.25;
        }
        if (var3 == null) {
            var3 = false;
        }
        var g: en.gr.RollingBomb = new en.gr.RollingBomb(this.parent, cast(this.weaponProps.duration2, Float), var3, var5, var6);
        g.init();
        var var37: Int = (this.dir >= 0 ? 1 : -1);
        if (g.onDirChange != null && g.dir != var37) {
            g.onDirChange(var37);
        }
        g.dir = var37;
        g.spr.pivot.copyFrom(this.spr.pivot);
        g.setPosPixel(this.spr.x, this.spr.y + 12.0);
        var gSpr: HSprite = g.spr;
        gSpr.posChanged = true;
        gSpr.rotation = this.spr.rotation;
        var gCd: tool.Cooldown = g.cd;
        gCd._unsetK(364904448);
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
        var var9: Bool;
        if (this.yr > 0.45) {
            var var4: LevelMap;
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var cx2: Int = this.cx;
            var var15: Int = this.cy + 1;
            var9 = cx2 < 0 || cx2 >= var4.wid || var15 < 0 || var15 >= var4.hei || var4.collisions[cx2 + var15 * var4.wid] & 1 != 0;
        } else {
            var9 = false;
        }
        if (var9) {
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

    public override function getCLID(): Int {
        return en.bu.CannonBullet.__clid;
    }
}
