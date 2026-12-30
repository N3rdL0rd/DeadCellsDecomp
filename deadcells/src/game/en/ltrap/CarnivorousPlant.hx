// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DirLighted;
import shader.NormalMap;
import tool.Cooldown.__ClosureCtx_11708;
class CarnivorousPlant extends en.LevelTrap {
    public static var __eclids: Array<Int> = [4550, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.CarnivorousPlant);

    public var tClose: Float;
    public var tOpen: Float;
    public var hitArea: tool.Area;
    public var fromGardenerBoss: Bool;
    public var roomSide: Int;
    public var placedOnGround: Bool;
    public var rootSprite: HSprite;
    public var backSprite: HSprite;
    public var frontSprite: HSprite;
    public var heroWasInside: Bool;
    public var plantStretch: Float;
    public var rootStretch: Float;
    public var bumpAnimRatio: Float;
    public var announced: Bool;

    public function new(l: pr.Level, x: Int, y: Int, _roomSide: Null<Int>) {
        this.announced = false;
        this.bumpAnimRatio = 0.0;
        this.rootStretch = 1.0;
        this.plantStretch = 1.0;
        this.heroWasInside = false;
        this.roomSide = 0;
        this.fromGardenerBoss = false;
        super(l, x, y);
        super.disableAllPhysics(true);
        this.hei = 24.0;
        this.radius = 24.0;
        this.roomSide = cast(_roomSide, Int);
        super.setPosCase(this.cx, this.cy, 0.5, 0.5);
    }

    public override function init(): Void {
        super.init();
        this.open();
        this.hitArea = new tool.Area(72.0, cast 48);
        this.hitArea.setRelativePos(this, 0.0, -12.0);
        var var7: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var var25: Int = this.cy + 1;
        var var93: Bool;
        if (cx2 >= 0 && cx2 < var7.wid && var25 >= 0 && var25 < var7.hei) {
            if (var7.hasCollEq(cx2, var25, 225, 1)) {
                var var17: Bool;
                if (cx2 >= 0 && cx2 < var7.wid && var25 >= 0 && var25 < var7.hei) {
                    if (var7.collisions[cx2 + var25 * var7.wid] & 8 != 0) {
                        if (var7.hasColl(cx2, var25 + 1)) {
                            var17 = cx2 >= 0 && cx2 < var7.wid && var25 - 1 >= 0 && var25 - 1 < var7.hei && var7.collisions[cx2 + (var25 - 1) * var7.wid] & 512 != 0;
                        } else {
                            var17 = true;
                        }
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = false;
                }
                var93 = !var17;
            } else {
                var93 = false;
            }
        } else {
            var93 = false;
        }
        this.placedOnGround = var93;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var initSpritePlant: ((String, Int, h3d.mat.Texture) -> HSprite) = function(groupName: String, layer: Int, nrmTex: h3d.mat.Texture): HSprite {
        var spr: HSprite = new HSprite(Assets.gameElements, groupName);
        this._level.scroller.addChildAt(spr, layer);
        var sprPivot: SpritePivot = spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.75;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        (cast spr.addShader(new DirLighted()) : DirLighted);
        var var32: Float = this.cx + this.xr;
        var var37: Float = this.cy + this.yr;
        spr.posChanged = true;
        spr.x = var32 * 24.0;
        spr.posChanged = true;
        spr.y = var37 * 24.0;
        nrmTex = null;
        if (nrmTex != null) {
            this.nrmShader = new NormalMap(nrmTex);
            (cast spr.addShader(this.nrmShader) : NormalMap);
            if (spr.lib.pages.length > 1) {
                spr.onFrameChange = () -> __anon_26690(__ClosureCtx_11708.Ctx(this.syncNormalTextureFor, spr, this.nrmShader));
                spr.onFrameChange();
            }
        }
        var var54: Float = Math.PI / 8.0 * this.roomSide;
        spr.posChanged = true;
        spr.rotation += var54;
        return spr;
    };
        var spr2: HSprite = this.spr;
        if (spr2 != null && spr2.parent != null) {
            spr2.parent.removeChild(spr2);
        }
        this.rootSprite = initSpritePlant("flytrapOpen_Plants", Const.DP_ROOM_BACK, null);
        this.backSprite = initSpritePlant("flytrapOpen_MouthBack", Const.DP_ROOM_BACK, null);
        this.frontSprite = initSpritePlant("flytrapOpen_MouthFront", Const.DP_ROOM_FRONT, null);
        super.setGlowColor(16729122, 16711680, null, this.backSprite);
    }

    public function syncNormalTextureFor(spr: HSprite, nrmShader: NormalMap): Void {
        if (spr.frameData != null) {
            nrmShader.texture__ = spr.lib.getNormalMapFromSprite(spr);
        }
    }

    public function setOpenSprites(): Void {
        this.rootSprite.set(Assets.gameElements, "flytrapOpen_Plants");
        this.backSprite.set_visible(true);
        this.frontSprite.set(Assets.gameElements, "flytrapOpen_MouthFront");
        return;
    }

    public function setClosedSprites(): Void {
        this.rootSprite.set(Assets.gameElements, "flytrapClosed_Plants");
        this.backSprite.set_visible(false);
        this.frontSprite.set(Assets.gameElements, "flytrapClosed_Mouth");
        var x: Int = 0;
    }

    public function open(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(796917760);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(201326592);
        this.setCollisionState(true);
        this.setOpenSprites();
        this.plantStretch = 0.75;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.plantStretch; }, function(_setV: Dynamic): Void { this.plantStretch = cast(_setV, Float); }, null, 1.0, TType.TElasticEnd, 100.0);
    }

    public function close(): Void {
        var var72: (Void -> Void);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(796917760);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(201326592);
        this.setCollisionState(false);
        this.setClosedSprites();
        var var13: Array<Float> = [30.0];
        var rpRng2: libs.Rand = null;
        var dmg: Float;
        if (var13.length == 1) {
            if (Cdb.NO_RANDOM) {
                dmg = var13[0];
            } else {
                var var104: Float = var13[0];
                var var21: Float;
                if (rpRng2 == null) {
                    var21 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var114: Float = (rpRng2.seed * 16807.0) % 2147483647.0;
                    rpRng2.seed = var114;
                    var21 = 0.9 + ((Std.int(var114) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var126: Float = var104 * var21;
                var var140: Float;
                if (Type.typeof(var13[0]) == Type.ValueType.TInt) {
                    var140 = Std.int((var126 > 0.0 ? var126 + 0.5 : (var126 < 0.0 ? var126 - 0.5 : 0.0)));
                } else {
                    var140 = var126;
                }
                dmg = var140;
            }
        } else {
            if (rpRng2 == null) {
                var var143: Float = var13[0];
                var rpHigh2: Float = var13[1];
                dmg = var143 + Math.random() * (rpHigh2 - var143);
            } else {
                var var159: Float = var13[0];
                var var167: Float = (rpRng2.seed * 16807.0) % 2147483647.0;
                rpRng2.seed = var167;
                dmg = var159 + ((Std.int(var167) & 1073741823) : Int) % 10007 / 10007.0 * (var13[1] - var159);
            }
        }
        var bump: Float = -0.5;
        var a: tool.atk.AttackData;
        var cdInst: tool.Cooldown.CdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var hitArea2: tool.Area = this.hitArea;
            var var195: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (hitArea2.isCircle) {
                        var var198: Float;
                        if (hitArea2.relativeTo == null) {
                            var198 = hitArea2.x;
                        } else {
                            var relativeTo3: Entity = hitArea2.relativeTo;
                            var cx2: Int = relativeTo3.cx;
                            var cx3: Float = relativeTo3.cx;
                            var xr2: Float = relativeTo3.xr;
                            var var205: Float = (cx3 + relativeTo3.xr) * 24.0;
                            var relativeTo2: Entity = hitArea2.relativeTo;
                            var198 = var205 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var eCx: Int = e.cx;
                        var eCx2: Float = e.cx;
                        var eXr: Float = e.xr;
                        var var215: Float = (eCx2 + e.xr) * 24.0;
                        var eRadius: Float = e.radius;
                        var var217: Float = var215 - e.radius;
                        var widPx2: Float = hitArea2.widPx;
                        var var37: Bool;
                        if (var198 >= var217 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var229: Float;
                            if (hitArea2.relativeTo == null) {
                                var229 = hitArea2.x;
                            } else {
                                var relativeTo4: Entity = hitArea2.relativeTo;
                                var cx4: Int = relativeTo4.cx;
                                var cx5: Float = relativeTo4.cx;
                                var xr3: Float = relativeTo4.xr;
                                var var236: Float = (cx5 + relativeTo4.xr) * 24.0;
                                var relativeTo5: Entity = hitArea2.relativeTo;
                                var229 = var236 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var eCx3: Int = e.cx;
                            var eCx4: Float = e.cx;
                            var eXr2: Float = e.xr;
                            var var247: Float = (eCx4 + e.xr) * 24.0;
                            var eRadius2: Float = e.radius;
                            var var249: Float = var247 + e.radius;
                            var widPx3: Float = hitArea2.widPx;
                            var37 = var229 < var249 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var37 = false;
                        }
                        var var39: Bool;
                        if (var37) {
                            var var260: Float;
                            if (hitArea2.relativeTo == null) {
                                var260 = hitArea2.y;
                            } else {
                                var relativeTo6: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo7: Entity = hitArea2.relativeTo;
                                    var cy2: Int = relativeTo7.cy;
                                    var cy3: Float = relativeTo7.cy;
                                    var yr2: Float = relativeTo7.yr;
                                    var var275: Float = (cy3 + relativeTo7.yr) * 24.0;
                                    var relativeTo8: Entity = hitArea2.relativeTo;
                                    var260 = var275 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo9: Entity = hitArea2.relativeTo;
                                    var cy4: Int = relativeTo9.cy;
                                    var cy5: Float = relativeTo9.cy;
                                    var yr3: Float = relativeTo9.yr;
                                    var var288: Float = (cy5 + relativeTo9.yr) * 24.0;
                                    var hei2: Float = relativeTo9.hei;
                                    var260 = var288 - relativeTo9.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy: Int = e.cy;
                            var eCy2: Float = e.cy;
                            var eYr: Float = e.yr;
                            var var299: Float = (eCy2 + e.yr) * 24.0;
                            var eHei: Float = e.hei;
                            var var303: Float = var299 - e.hei * 0.5;
                            var eHei2: Float = e.hei;
                            var var307: Float = var303 - e.hei * 0.5;
                            var widPx4: Float = hitArea2.widPx;
                            var39 = var260 >= var307 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var39 = false;
                        }
                        if (var39) {
                            var var319: Float;
                            if (hitArea2.relativeTo == null) {
                                var319 = hitArea2.y;
                            } else {
                                var relativeTo10: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo11: Entity = hitArea2.relativeTo;
                                    var cy6: Int = relativeTo11.cy;
                                    var cy7: Float = relativeTo11.cy;
                                    var yr4: Float = relativeTo11.yr;
                                    var var335: Float = (cy7 + relativeTo11.yr) * 24.0;
                                    var relativeTo12: Entity = hitArea2.relativeTo;
                                    var319 = var335 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo13: Entity = hitArea2.relativeTo;
                                    var cy8: Int = relativeTo13.cy;
                                    var cy9: Float = relativeTo13.cy;
                                    var yr5: Float = relativeTo13.yr;
                                    var var348: Float = (cy9 + relativeTo13.yr) * 24.0;
                                    var hei3: Float = relativeTo13.hei;
                                    var319 = var348 - relativeTo13.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy3: Int = e.cy;
                            var eCy4: Float = e.cy;
                            var eYr2: Float = e.yr;
                            var var359: Float = (eCy4 + e.yr) * 24.0;
                            var eHei3: Float = e.hei;
                            var var363: Float = var359 - e.hei * 0.5;
                            var eHei4: Float = e.hei;
                            var var367: Float = var363 + e.hei * 0.5;
                            var widPx5: Float = hitArea2.widPx;
                            var195 = var319 < var367 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var195 = false;
                        }
                    } else {
                        var var381: Float;
                        if (hitArea2.relativeTo == null) {
                            var381 = hitArea2.x;
                        } else {
                            var relativeTo14: Entity = hitArea2.relativeTo;
                            var cx6: Int = relativeTo14.cx;
                            var cx7: Float = relativeTo14.cx;
                            var xr4: Float = relativeTo14.xr;
                            var var388: Float = (cx7 + relativeTo14.xr) * 24.0;
                            var relativeTo15: Entity = hitArea2.relativeTo;
                            var381 = var388 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var eCx5: Int = e.cx;
                        var eCx6: Float = e.cx;
                        var eXr3: Float = e.xr;
                        var var399: Float = (eCx6 + e.xr) * 24.0;
                        var eRadius3: Float = e.radius;
                        var var401: Float = var399 - e.radius;
                        var widPx6: Float = hitArea2.widPx;
                        var var432: Bool;
                        if (var381 >= var401 - hitArea2.widPx * 0.5) {
                            var var407: Float;
                            if (hitArea2.relativeTo == null) {
                                var407 = hitArea2.x;
                            } else {
                                var relativeTo16: Entity = hitArea2.relativeTo;
                                var cx8: Int = relativeTo16.cx;
                                var cx9: Float = relativeTo16.cx;
                                var xr5: Float = relativeTo16.xr;
                                var var414: Float = (cx9 + relativeTo16.xr) * 24.0;
                                var relativeTo17: Entity = hitArea2.relativeTo;
                                var407 = var414 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var eCx7: Int = e.cx;
                            var eCx8: Float = e.cx;
                            var eXr4: Float = e.xr;
                            var var425: Float = (eCx8 + e.xr) * 24.0;
                            var eRadius4: Float = e.radius;
                            var var427: Float = var425 + e.radius;
                            var widPx7: Float = hitArea2.widPx;
                            var432 = var407 < var427 + hitArea2.widPx * 0.5;
                        } else {
                            var432 = false;
                        }
                        var var487: Bool;
                        if (var432) {
                            var var434: Float;
                            if (hitArea2.relativeTo == null) {
                                var434 = hitArea2.y;
                            } else {
                                var relativeTo18: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = hitArea2.relativeTo;
                                    var cy10: Int = relativeTo19.cy;
                                    var cy11: Float = relativeTo19.cy;
                                    var yr6: Float = relativeTo19.yr;
                                    var var450: Float = (cy11 + relativeTo19.yr) * 24.0;
                                    var relativeTo20: Entity = hitArea2.relativeTo;
                                    var434 = var450 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo21: Entity = hitArea2.relativeTo;
                                    var cy12: Int = relativeTo21.cy;
                                    var cy13: Float = relativeTo21.cy;
                                    var yr7: Float = relativeTo21.yr;
                                    var var463: Float = (cy13 + relativeTo21.yr) * 24.0;
                                    var hei4: Float = relativeTo21.hei;
                                    var434 = var463 - relativeTo21.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy5: Int = e.cy;
                            var eCy6: Float = e.cy;
                            var eYr3: Float = e.yr;
                            var var474: Float = (eCy6 + e.yr) * 24.0;
                            var eHei5: Float = e.hei;
                            var var478: Float = var474 - e.hei * 0.5;
                            var eHei6: Float = e.hei;
                            var var482: Float = var478 - e.hei * 0.5;
                            var heiPx2: Float = hitArea2.heiPx;
                            var487 = var434 >= var482 - hitArea2.heiPx * 0.5;
                        } else {
                            var487 = false;
                        }
                        if (var487) {
                            var var489: Float;
                            if (hitArea2.relativeTo == null) {
                                var489 = hitArea2.y;
                            } else {
                                var relativeTo22: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo23: Entity = hitArea2.relativeTo;
                                    var cy14: Int = relativeTo23.cy;
                                    var cy15: Float = relativeTo23.cy;
                                    var yr8: Float = relativeTo23.yr;
                                    var var505: Float = (cy15 + relativeTo23.yr) * 24.0;
                                    var relativeTo24: Entity = hitArea2.relativeTo;
                                    var489 = var505 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo25: Entity = hitArea2.relativeTo;
                                    var cy16: Int = relativeTo25.cy;
                                    var cy17: Float = relativeTo25.cy;
                                    var yr9: Float = relativeTo25.yr;
                                    var var518: Float = (cy17 + relativeTo25.yr) * 24.0;
                                    var hei5: Float = relativeTo25.hei;
                                    var489 = var518 - relativeTo25.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy7: Int = e.cy;
                            var eCy8: Float = e.cy;
                            var eYr4: Float = e.yr;
                            var var529: Float = (eCy8 + e.yr) * 24.0;
                            var eHei7: Float = e.hei;
                            var var533: Float = var529 - e.hei * 0.5;
                            var eHei8: Float = e.hei;
                            var var537: Float = var533 + e.hei * 0.5;
                            var heiPx3: Float = hitArea2.heiPx;
                            var195 = var489 < var537 + hitArea2.heiPx * 0.5;
                        } else {
                            var195 = false;
                        }
                    }
                } else {
                    if (hitArea2.isCircle) {
                        var var547: Float;
                        if (hitArea2.relativeTo == null) {
                            var547 = hitArea2.x;
                        } else {
                            var relativeTo26: Entity = hitArea2.relativeTo;
                            var cx10: Int = relativeTo26.cx;
                            var cx11: Float = relativeTo26.cx;
                            var xr6: Float = relativeTo26.xr;
                            var var552: Float = cx11 + relativeTo26.xr;
                            var relativeTo27: Entity = hitArea2.relativeTo;
                            var547 = var552 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var var563: Float;
                        if (hitArea2.relativeTo == null) {
                            var563 = hitArea2.y;
                        } else {
                            var relativeTo28: Entity = hitArea2.relativeTo;
                            if (hitArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo29: Entity = hitArea2.relativeTo;
                                var cy18: Int = relativeTo29.cy;
                                var cy19: Float = relativeTo29.cy;
                                var yr10: Float = relativeTo29.yr;
                                var var577: Float = cy19 + relativeTo29.yr;
                                var relativeTo30: Entity = hitArea2.relativeTo;
                                var563 = var577 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                            } else {
                                var relativeTo31: Entity = hitArea2.relativeTo;
                                var cy20: Int = relativeTo31.cy;
                                var cy21: Float = relativeTo31.cy;
                                var yr11: Float = relativeTo31.yr;
                                var var591: Float = cy21 + relativeTo31.yr;
                                var hei6: Float = relativeTo31.hei;
                                var563 = var591 * 24.0 - relativeTo31.hei * 0.5 + hitArea2.y;
                            }
                        }
                        var eCx9: Int = e.cx;
                        var eCx10: Float = e.cx;
                        var eXr5: Float = e.xr;
                        var var605: Float = (eCx10 + e.xr) * 24.0;
                        var eCy9: Int = e.cy;
                        var eCy10: Float = e.cy;
                        var eYr5: Float = e.yr;
                        var var611: Float = (eCy10 + e.yr) * 24.0;
                        var eHei9: Float = e.hei;
                        var var615: Float = var611 - e.hei * 0.5;
                        var widPx8: Float = hitArea2.widPx;
                        var var628: Float = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                        var eRadius5: Float = e.radius;
                        var var630: Float = var628 + e.radius;
                        var widPx9: Float = hitArea2.widPx;
                        var var632: Float = hitArea2.widPx / 24.0;
                        var eRadius6: Float = e.radius;
                        var195 = (var547 - var605) * (var547 - var605) + (var563 - var615) * (var563 - var615) <= var630 * (var632 * 24.0 * 0.5 + e.radius);
                    } else {
                        var var643: Float;
                        if (hitArea2.relativeTo == null) {
                            var643 = hitArea2.x;
                        } else {
                            var relativeTo32: Entity = hitArea2.relativeTo;
                            var cx12: Int = relativeTo32.cx;
                            var cx13: Float = relativeTo32.cx;
                            var xr7: Float = relativeTo32.xr;
                            var var648: Float = cx13 + relativeTo32.xr;
                            var relativeTo33: Entity = hitArea2.relativeTo;
                            var643 = var648 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var eCx11: Int = e.cx;
                        var eCx12: Float = e.cx;
                        var eXr6: Float = e.xr;
                        var var662: Float = (eCx12 + e.xr) * 24.0;
                        var widPx10: Float = hitArea2.widPx;
                        var var666: Float = var643 - hitArea2.widPx * 0.5;
                        var eRadius7: Float = e.radius;
                        var var701: Bool;
                        if (var662 >= var666 - e.radius * 0.75) {
                            var var673: Float;
                            if (hitArea2.relativeTo == null) {
                                var673 = hitArea2.x;
                            } else {
                                var relativeTo34: Entity = hitArea2.relativeTo;
                                var cx14: Int = relativeTo34.cx;
                                var cx15: Float = relativeTo34.cx;
                                var xr8: Float = relativeTo34.xr;
                                var var678: Float = cx15 + relativeTo34.xr;
                                var relativeTo35: Entity = hitArea2.relativeTo;
                                var673 = var678 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var eCx13: Int = e.cx;
                            var eCx14: Float = e.cx;
                            var eXr7: Float = e.xr;
                            var var690: Float = eCx14 + e.xr;
                            var widPx11: Float = hitArea2.widPx;
                            var var696: Float = var673 + hitArea2.widPx * 0.5;
                            var eRadius8: Float = e.radius;
                            var701 = var690 * 24.0 < var696 + e.radius * 0.75;
                        } else {
                            var701 = false;
                        }
                        var var759: Bool;
                        if (var701) {
                            var var704: Float;
                            if (hitArea2.relativeTo == null) {
                                var704 = hitArea2.y;
                            } else {
                                var relativeTo36: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo37: Entity = hitArea2.relativeTo;
                                    var cy22: Int = relativeTo37.cy;
                                    var cy23: Float = relativeTo37.cy;
                                    var yr12: Float = relativeTo37.yr;
                                    var var718: Float = cy23 + relativeTo37.yr;
                                    var relativeTo38: Entity = hitArea2.relativeTo;
                                    var704 = var718 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo39: Entity = hitArea2.relativeTo;
                                    var cy24: Int = relativeTo39.cy;
                                    var cy25: Float = relativeTo39.cy;
                                    var yr13: Float = relativeTo39.yr;
                                    var var732: Float = cy25 + relativeTo39.yr;
                                    var hei7: Float = relativeTo39.hei;
                                    var704 = var732 * 24.0 - relativeTo39.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy11: Int = e.cy;
                            var eCy12: Float = e.cy;
                            var eYr6: Float = e.yr;
                            var var746: Float = (eCy12 + e.yr) * 24.0;
                            var eHei10: Float = e.hei;
                            var var750: Float = var746 - e.hei * 0.5;
                            var heiPx4: Float = hitArea2.heiPx;
                            var var754: Float = var704 - hitArea2.heiPx * 0.5;
                            var eRadius9: Float = e.radius;
                            var759 = var750 >= var754 - e.radius * 0.75;
                        } else {
                            var759 = false;
                        }
                        if (var759) {
                            var var762: Float;
                            if (hitArea2.relativeTo == null) {
                                var762 = hitArea2.y;
                            } else {
                                var relativeTo40: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo41: Entity = hitArea2.relativeTo;
                                    var cy26: Int = relativeTo41.cy;
                                    var cy27: Float = relativeTo41.cy;
                                    var yr14: Float = relativeTo41.yr;
                                    var var776: Float = cy27 + relativeTo41.yr;
                                    var relativeTo42: Entity = hitArea2.relativeTo;
                                    var762 = var776 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo43: Entity = hitArea2.relativeTo;
                                    var cy28: Int = relativeTo43.cy;
                                    var cy29: Float = relativeTo43.cy;
                                    var yr15: Float = relativeTo43.yr;
                                    var var790: Float = cy29 + relativeTo43.yr;
                                    var hei8: Float = relativeTo43.hei;
                                    var762 = var790 * 24.0 - relativeTo43.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy13: Int = e.cy;
                            var eCy14: Float = e.cy;
                            var eYr7: Float = e.yr;
                            var var804: Float = (eCy14 + e.yr) * 24.0;
                            var eHei11: Float = e.hei;
                            var var808: Float = var804 - e.hei * 0.5;
                            var heiPx5: Float = hitArea2.heiPx;
                            var var812: Float = var762 + hitArea2.heiPx * 0.5;
                            var eRadius10: Float = e.radius;
                            var195 = var808 < var812 + e.radius * 0.75;
                        } else {
                            var195 = false;
                        }
                    }
                }
            } else {
                var195 = false;
            }
            if (!var195) {
                continue;
            }
            a = tool.atk.AttackUtils.createFromHero(this, dmg, null);
            a.addTag(19);
            a.addTag(7);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                e.setAffectS(8, 0.5);
                e.cancelVelocities();
                e.bump(0.0, bump, null);
                var eCd2: tool.Cooldown = e.cd;
                var var830: Int = this.__uid;
                var var832: Int = 1960837120 | (this.__uid & 2097151);
                var eCd: tool.Cooldown = e.cd;
                var var836: Float = Math.ffloor(e.cd.baseFps * 1000.0);
                var var838: Float = var836 / 1000.0;
                var fastCheck2: haxe.ds.IntMap<Dynamic> = eCd2.fastCheck;
                var get5: Dynamic = eCd2.fastCheck.get(var832);
                var var841: tool.Cooldown.CdInst = get5;
                if (var841 == null || !(var838 < var841.frames) || !false) {
                    if (var838 <= 0.0 && var841 != null) {
                        if (var841 != null) {
                            var cdList2: Array<tool.Cooldown.CdInst> = cast eCd2.cdList;
                            eCd2.cdList.remove(var841);
                            var841.frames = 0.0;
                            eCd2.fastCheck.remove(var841.k);
                        }
                    } else {
                        if (var841 != null) {
                            var841.frames = var838;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var832, var838);
                            var fastCheck3: haxe.ds.IntMap<Dynamic> = eCd2.fastCheck;
                            eCd2.fastCheck.set(var832, cdInst);
                            eCd2.cdList.push(cdInst);
                        }
                    }
                }
                e.setAffectS(45, 0.25);
            }
        }
        var hitArea3: tool.Area = this.hitArea;
        var hero2: en.Hero = pr.Game.ME.hero;
        var var863: Bool;
        if (hero2.life > 0 && !hero2.destroyed) {
            if (hero2.useRectHitbox) {
                if (hitArea3.isCircle) {
                    var var867: Float;
                    if (hitArea3.relativeTo == null) {
                        var867 = hitArea3.x;
                    } else {
                        var relativeTo44: Entity = hitArea3.relativeTo;
                        var867 = (relativeTo44.cx + relativeTo44.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var var929: Bool;
                    if (var867 >= (hero2.cx + hero2.xr) * 24.0 - hero2.radius - hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var898: Float;
                        if (hitArea3.relativeTo == null) {
                            var898 = hitArea3.x;
                        } else {
                            var relativeTo45: Entity = hitArea3.relativeTo;
                            var898 = (relativeTo45.cx + relativeTo45.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                        }
                        var929 = var898 < (hero2.cx + hero2.xr) * 24.0 + hero2.radius + hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var929 = false;
                    }
                    var var990: Bool;
                    if (var929) {
                        var var931: Float;
                        if (hitArea3.relativeTo == null) {
                            var931 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo46: Entity = hitArea3.relativeTo;
                                var931 = (relativeTo46.cy + relativeTo46.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo47: Entity = hitArea3.relativeTo;
                                var931 = (relativeTo47.cy + relativeTo47.yr) * 24.0 - relativeTo47.hei * 0.5 + hitArea3.y;
                            }
                        }
                        var990 = var931 >= (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - hero2.hei * 0.5 - hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var990 = false;
                    }
                    if (var990) {
                        var var992: Float;
                        if (hitArea3.relativeTo == null) {
                            var992 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo48: Entity = hitArea3.relativeTo;
                                var992 = (relativeTo48.cy + relativeTo48.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo49: Entity = hitArea3.relativeTo;
                                var992 = (relativeTo49.cy + relativeTo49.yr) * 24.0 - relativeTo49.hei * 0.5 + hitArea3.y;
                            }
                        }
                        var863 = var992 < (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + hero2.hei * 0.5 + hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var863 = false;
                    }
                } else {
                    var var1054: Float;
                    if (hitArea3.relativeTo == null) {
                        var1054 = hitArea3.x;
                    } else {
                        var relativeTo50: Entity = hitArea3.relativeTo;
                        var1054 = (relativeTo50.cx + relativeTo50.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var var1105: Bool;
                    if (var1054 >= (hero2.cx + hero2.xr) * 24.0 - hero2.radius - hitArea3.widPx * 0.5) {
                        var var1080: Float;
                        if (hitArea3.relativeTo == null) {
                            var1080 = hitArea3.x;
                        } else {
                            var relativeTo51: Entity = hitArea3.relativeTo;
                            var1080 = (relativeTo51.cx + relativeTo51.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                        }
                        var1105 = var1080 < (hero2.cx + hero2.xr) * 24.0 + hero2.radius + hitArea3.widPx * 0.5;
                    } else {
                        var1105 = false;
                    }
                    var var1160: Bool;
                    if (var1105) {
                        var var1107: Float;
                        if (hitArea3.relativeTo == null) {
                            var1107 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo52: Entity = hitArea3.relativeTo;
                                var1107 = (relativeTo52.cy + relativeTo52.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo53: Entity = hitArea3.relativeTo;
                                var1107 = (relativeTo53.cy + relativeTo53.yr) * 24.0 - relativeTo53.hei * 0.5 + hitArea3.y;
                            }
                        }
                        var1160 = var1107 >= (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - hero2.hei * 0.5 - hitArea3.heiPx * 0.5;
                    } else {
                        var1160 = false;
                    }
                    if (var1160) {
                        var var1162: Float;
                        if (hitArea3.relativeTo == null) {
                            var1162 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo54: Entity = hitArea3.relativeTo;
                                var1162 = (relativeTo54.cy + relativeTo54.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo55: Entity = hitArea3.relativeTo;
                                var1162 = (relativeTo55.cy + relativeTo55.yr) * 24.0 - relativeTo55.hei * 0.5 + hitArea3.y;
                            }
                        }
                        var863 = var1162 < (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + hero2.hei * 0.5 + hitArea3.heiPx * 0.5;
                    } else {
                        var863 = false;
                    }
                }
            } else {
                if (hitArea3.isCircle) {
                    var var1220: Float;
                    if (hitArea3.relativeTo == null) {
                        var1220 = hitArea3.x;
                    } else {
                        var relativeTo56: Entity = hitArea3.relativeTo;
                        var1220 = (relativeTo56.cx + relativeTo56.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var var1236: Float;
                    if (hitArea3.relativeTo == null) {
                        var1236 = hitArea3.y;
                    } else {
                        if (hitArea3.relativeTo.affects[0].length > 0) {
                            var relativeTo57: Entity = hitArea3.relativeTo;
                            var1236 = (relativeTo57.cy + relativeTo57.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                        } else {
                            var relativeTo58: Entity = hitArea3.relativeTo;
                            var1236 = (relativeTo58.cy + relativeTo58.yr) * 24.0 - relativeTo58.hei * 0.5 + hitArea3.y;
                        }
                    }
                    var var1278: Float = (hero2.cx + hero2.xr) * 24.0;
                    var var1288: Float = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
                    var863 = (var1220 - var1278) * (var1220 - var1278) + (var1236 - var1288) * (var1236 - var1288) <= (hitArea3.widPx / 24.0 * 24.0 * 0.5 + hero2.radius) * (hitArea3.widPx / 24.0 * 24.0 * 0.5 + hero2.radius);
                } else {
                    var var1318: Float;
                    if (hitArea3.relativeTo == null) {
                        var1318 = hitArea3.x;
                    } else {
                        var relativeTo59: Entity = hitArea3.relativeTo;
                        var1318 = (relativeTo59.cx + relativeTo59.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var var1376: Bool;
                    if ((hero2.cx + hero2.xr) * 24.0 >= var1318 - hitArea3.widPx * 0.5 - hero2.radius * 0.75) {
                        var var1348: Float;
                        if (hitArea3.relativeTo == null) {
                            var1348 = hitArea3.x;
                        } else {
                            var relativeTo60: Entity = hitArea3.relativeTo;
                            var1348 = (relativeTo60.cx + relativeTo60.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                        }
                        var1376 = (hero2.cx + hero2.xr) * 24.0 < var1348 + hitArea3.widPx * 0.5 + hero2.radius * 0.75;
                    } else {
                        var1376 = false;
                    }
                    var var1434: Bool;
                    if (var1376) {
                        var var1379: Float;
                        if (hitArea3.relativeTo == null) {
                            var1379 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo61: Entity = hitArea3.relativeTo;
                                var1379 = (relativeTo61.cy + relativeTo61.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo62: Entity = hitArea3.relativeTo;
                                var1379 = (relativeTo62.cy + relativeTo62.yr) * 24.0 - relativeTo62.hei * 0.5 + hitArea3.y;
                            }
                        }
                        var1434 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 >= var1379 - hitArea3.heiPx * 0.5 - hero2.radius * 0.75;
                    } else {
                        var1434 = false;
                    }
                    if (var1434) {
                        var var1437: Float;
                        if (hitArea3.relativeTo == null) {
                            var1437 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo63: Entity = hitArea3.relativeTo;
                                var1437 = (relativeTo63.cy + relativeTo63.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo64: Entity = hitArea3.relativeTo;
                                var1437 = (relativeTo64.cy + relativeTo64.yr) * 24.0 - relativeTo64.hei * 0.5 + hitArea3.y;
                            }
                        }
                        var863 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 < var1437 + hitArea3.heiPx * 0.5 + hero2.radius * 0.75;
                    } else {
                        var863 = false;
                    }
                }
            }
        } else {
            var863 = false;
        }
        if (var863) {
            var var17: Array<Float> = [25.0];
            var rpRng: libs.Rand = null;
            if (var17.length == 1) {
                if (Cdb.NO_RANDOM) {
                    dmg = var17[0];
                } else {
                    var var1514: Float = var17[0];
                    var var1523: Float;
                    if (rpRng == null) {
                        var1523 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var var1528: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                        rpRng.seed = var1528;
                        var1523 = 0.9 + ((Std.int(var1528) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var var1541: Float = var1514 * var1523;
                    var var1557: Float;
                    if (Type.typeof(var17[0]) == Type.ValueType.TInt) {
                        var1557 = Std.int((var1541 > 0.0 ? var1541 + 0.5 : (var1541 < 0.0 ? var1541 - 0.5 : 0.0)));
                    } else {
                        var1557 = var1541;
                    }
                    dmg = var1557;
                }
            } else {
                if (rpRng == null) {
                    var var1560: Float = var17[0];
                    var rpHigh: Float = var17[1];
                    dmg = var1560 + Math.random() * (rpHigh - var1560);
                } else {
                    var var1576: Float = var17[0];
                    var var1584: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                    rpRng.seed = var1584;
                    dmg = var1576 + ((Std.int(var1584) & 1073741823) : Int) % 10007 / 10007.0 * (var17[1] - var1576);
                }
            }
            a = tool.atk.AttackUtils.createFromMob(this, dmg, null);
            a.addTag(19);
            a.addTag(7);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, pr.Game.ME.hero);
            if (a.isSuccess()) {
                pr.Game.ME.hero.setAffectS(8, 0.5);
                pr.Game.ME.hero.cancelVelocities();
                pr.Game.ME.hero.bump(0.0, bump, null);
                var heroCd: tool.Cooldown = pr.Game.ME.hero.cd;
                var var1634: Int = 1962934272 | (this.__uid & 2097151);
                heroCd._setF(var1634, 0.5 * pr.Game.ME.hero.cd.baseFps, false);
                pr.Game.ME.hero.setAffectS(45, 0.25);
            }
        }
        this.cd._setS(201326592, 1.25, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventOn((cast loader.loadCache("sfx/inter/garden_plant_bite.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, null, null);
        var previousStretch: Float = this.plantStretch;
        var p: HParticle = this._level.fx.playEnmAnim("fxPlanteCarnivore", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.33, null, null);
        this.plantStretch = 1.5;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.plantStretch; }, function(_setV: Dynamic): Void { this.plantStretch = cast(_setV, Float); }, null, 1.0, TType.TElasticEnd, 100.0);
        var var71: (Void -> Tween) = function(): Tween {
        var var11: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(201326592);
        var _tween = arg0Tw.create_(function(): Dynamic { return this.plantStretch; }, function(_setV: Dynamic): Void { this.plantStretch = cast(_setV, Float); }, null, 1.2, TType.TEase, (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps * 1000.0);
            return _tween;
    };
        var72 = var71;
        _tween.end(var72);
    }

    public function setCollisionState(opened: Bool): Void {
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = var2.collisions[this.cx + this.cy * var2.wid];
        c = c | 4;
        c = c | 32;
        var notOnGround: Bool = !this.placedOnGround;
        c = notOnGround ? c | 8 : c & -9;
        c = c | 256;
        var open2: Bool = opened || this.placedOnGround;
        c = open2 ? c | 2 : c & -3;
        open2 = opened || this.placedOnGround;
        c = open2 ? c | 1 : c & -2;
        var map: Null<LevelMap>;
        map = this._level == null ? null : this._level.map;
        map.collisions[this.cx + this.cy * map.wid] = c;
        map = this._level == null ? null : this._level.map;
        map.collisions[this.cx + 1 + this.cy * map.wid] = c;
        map = this._level == null ? null : this._level.map;
        map.collisions[this.cx - 1 + this.cy * map.wid] = c;
        if (this.roomSide == 0) {
            map = this._level == null ? null : this._level.map;
            map.addSpot(15, this.cx - 2, this.cy);
            map = this._level == null ? null : this._level.map;
            map.addSpot(14, this.cx + 2, this.cy);
            map = this._level == null ? null : this._level.map;
            map.addSpot(15, this.cx - 2, this.cy + 1);
            map = this._level == null ? null : this._level.map;
            map.addSpot(14, this.cx + 2, this.cy + 1);
            map = this._level == null ? null : this._level.map;
            map.addSpot(15, this.cx - 2, this.cy + 2);
            map = this._level == null ? null : this._level.map;
            map.addSpot(14, this.cx + 2, this.cy + 2);
        }
    }

    public function removeCollision(): Void {
        var var1: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = var1.collisions[this.cx + this.cy * var1.wid];
        c = c | 4;
        c = c | 32;
        c = c | 8;
        c = c | 256;
        c = c & -3;
        c = c & -2;
        var var5: LevelMap = (this._level == null ? null : this._level.map);
        var5.collisions[this.cx + this.cy * var5.wid] = c;
        var var36: LevelMap = (this._level == null ? null : this._level.map);
        var36.collisions[this.cx + 1 + this.cy * var36.wid] = c;
        var var51: LevelMap = (this._level == null ? null : this._level.map);
        var51.collisions[this.cx - 1 + this.cy * var51.wid] = c;
        var var66: LevelMap = (this._level == null ? null : this._level.map);
        var66.removeSpot(15, this.cx - 2, this.cy);
        var var74: LevelMap = (this._level == null ? null : this._level.map);
        var74.removeSpot(14, this.cx + 2, this.cy);
        var var82: LevelMap = (this._level == null ? null : this._level.map);
        var82.removeSpot(15, this.cx - 2, this.cy + 1);
        var var91: LevelMap = (this._level == null ? null : this._level.map);
        var91.removeSpot(14, this.cx + 2, this.cy + 1);
        var var101: LevelMap = (this._level == null ? null : this._level.map);
        var101.removeSpot(15, this.cx - 2, this.cy + 2);
        var var111: LevelMap = (this._level == null ? null : this._level.map);
        var111.removeSpot(14, this.cx + 2, this.cy + 2);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "close") {
            this.close();
        } else {
            if (k == "open") {
                this.open();
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e != pr.Game.ME.hero && !Std.is(e, en.Mob)) {
            return;
        }
        if (e == pr.Game.ME.hero) {
            this.heroWasInside = true;
        }
        var var27: Bool;
        if (!this.cd.fastCheck.exists(201326592)) {
            if (e._level != null) {
                var var13: LevelMap;
                if (e._level == null) {
                    var13 = null;
                } else {
                    var13 = e._level.map;
                }
                if (var13 != null) {
                    var var57: LevelMap;
                    if (e._level == null) {
                        var57 = null;
                    } else {
                        var57 = e._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var var60: Int;
                    var60 = e.cy + 1;
                    var var84: LevelMap;
                    var var86: Int;
                    var var87: Int;
                    if ((var57.hasColl(eCx, var60)) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                        var27 = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var84 = null;
                            } else {
                                var84 = e._level.map;
                            }
                            var86 = e.cx;
                            var87 = e.cy;
                            var27 = var86 >= 0 && var86 < var84.wid && var87 >= 0 && var87 < var84.hei && var84.collisions[var86 + var87 * var84.wid] & 512 != 0;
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
        } else {
            var27 = false;
        }
        if (var27 && !this.cd.fastCheck.exists(1965031424) && !this.cd._hasSetF(796917760, 0.5 * this.cd.baseFps, false)) {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.plantStretch; }, function(_setV: Dynamic): Void { this.plantStretch = cast(_setV, Float); }, null, 0.75, TType.TEaseOut, 500.0);
            this.announced = false;
        }
        var var174: Bool;
        if (this.cd.fastCheck.exists(201326592)) {
            var eCd: tool.Cooldown = e.cd;
            var var145: Int = 1962934272 | (this.__uid & 2097151);
            var var149: Float = 0.5 * e.cd.baseFps;
            var var152: Bool;
            if (eCd.fastCheck.exists(var145)) {
                var152 = true;
            } else {
                eCd._setF(var145, var149, false);
                var152 = false;
            }
            var174 = !var152;
        } else {
            var174 = false;
        }
        if (var174) {
            this.bumpEntity(e);
        }
    }

    public function bumpEntity(e: Entity): Void {
        if (!this.cd.fastCheck.exists(201326592)) {
            return;
        }
        e.cancelVelocities();
        var vx: Float = 0.0;
        var vy: Float = -1.5;
        e.bump(vx, vy, null);
        if (Std.is(e, en.Hero)) {
            var hero: en.Hero = (cast e : en.Hero);
            hero.cancelMainSkills(tool.mainSkills.DiveAttack);
            var jumpBB: tool.mainSkills.blackboards.JumpBlackBoard = (cast hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard) : tool.mainSkills.blackboards.JumpBlackBoard);
            jumpBB.airJumps = 0;
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(1235222528, 0.35 * e.cd.baseFps, false);
        }
        e.setAffectS(45, 0.45);
        this.bumpAnimRatio = 1.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.bumpAnimRatio; }, function(_setV: Dynamic): Void { this.bumpAnimRatio = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, 700.0);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventOn((cast loader.loadCache("sfx/inter/garden_plant_bounce.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, null, null);
    }

    public override function kill(): Void {
        this.removeCollision();
        super.kill();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(201326592) && !this.cd.fastCheck.exists(1965031424)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                var hitArea2: tool.Area;
                hitArea2 = this.hitArea;
                var var59: Bool = hitArea2.hits(e);
                if (var59 && e.cy < this.cy) {
                    this.onTouch(e);
                }
            }
            var hitArea3: tool.Area = this.hitArea;
            var hero2: en.Hero = pr.Game.ME.hero;
            var var661: Bool = hitArea3.hits(hero2);
            var var1324: Bool;
            if (var661) {
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                var1324 = hero3._level != null && (hero3._level == null ? null : hero3._level.map) != null && ((hero3._level == null ? null : hero3._level.map).hasColl(hero3.cx, hero3.cy + 1) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0 || !hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero3._level == null ? null : hero3._level.map); var slopeX: Int = hero3.cx; var slopeY: Int = hero3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var1324 = false;
            }
            if (var1324 && pr.Game.ME.hero.cy < this.cy && !pr.Game.ME.hero.cd.fastCheck.exists(1256194048 | (pr.Game.ME.hero.dir & 2097151))) {
                this.onTouch(pr.Game.ME.hero);
            }
        }
        if (pr.Game.ME.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(796917760);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1965031424, 0.5 * this.cd.baseFps, false);
            this.tw.completeAll();
            this.open();
        }
        var var2027: Bool;
        if (this.heroWasInside) {
            var hitArea4: tool.Area = this.hitArea;
            var hero4: en.Hero = pr.Game.ME.hero;
            var var1396: Bool = hitArea4.hits(hero4);
            var2027 = !var1396;
        } else {
            var2027 = false;
        }
        if (var2027 && this.cd.fastCheck.exists(796917760)) {
            this.close();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var8: Bool;
        if (!this.announced && this.cd.fastCheck.exists(796917760)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(796917760);
            var var9: Float = (get2 == null ? 0.0 : get2.frames);
            var8 = var9 / this.cd.baseFps <= 0.32;
        } else {
            var8 = false;
        }
        if (var8) {
            this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 48.0, null);
            this.announced = true;
        }
        if (this.bumpAnimRatio > 0.0) {
            var frontSprite2: HSprite = this.frontSprite;
            var var23: h2d.col.IPoint;
            if (!frontSprite2.destroyed && frontSprite2.lib != null && frontSprite2.groupName != null && frontSprite2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = frontSprite2.frameData;
                frontSprite2.rawTile.setPosition(frameData2.x, frameData2.y);
                frontSprite2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var23 = new h2d.col.IPoint();
                if (frontSprite2.pivot.isUsingCoord()) {
                    var23.x = -Std.int(frontSprite2.pivot.coordX + realX2);
                    var23.y = -Std.int(frontSprite2.pivot.coordY + realY2);
                } else {
                    if (frontSprite2.pivot.isUsingFactor()) {
                        var23.x = -Std.int(realWid2 * frontSprite2.pivot.centerFactorX + realX2);
                        var23.y = -Std.int(realHei2 * frontSprite2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = frontSprite2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = frontSprite2.rawTile.height;
                var23 = new h2d.col.IPoint();
                if (frontSprite2.pivot.isUsingCoord()) {
                    var23.x = -Std.int(frontSprite2.pivot.coordX);
                    var23.y = -Std.int(frontSprite2.pivot.coordY);
                } else {
                    if (frontSprite2.pivot.isUsingFactor()) {
                        var23.x = -Std.int(rawTileWidth * frontSprite2.pivot.centerFactorX);
                        var23.y = -Std.int(rawTileHeight * frontSprite2.pivot.centerFactorY);
                    }
                }
            }
            frontSprite2.rawTile.dx = var23.x;
            frontSprite2.rawTile.dy = var23.y;
            frontSprite2.rawTile.innerTex.set_filter(h3d.mat.Filter.Nearest);
            this.frontSprite.smooth = false;
            var backSprite2: HSprite = this.backSprite;
            var var157: h2d.col.IPoint;
            if (!backSprite2.destroyed && backSprite2.lib != null && backSprite2.groupName != null && backSprite2.frameData != null) {
                var frameData3: FrameData;
                frameData3 = backSprite2.frameData;
                backSprite2.rawTile.setPosition(frameData3.x, frameData3.y);
                backSprite2.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var157 = new h2d.col.IPoint();
                if (backSprite2.pivot.isUsingCoord()) {
                    var157.x = -Std.int(backSprite2.pivot.coordX + realX3);
                    var157.y = -Std.int(backSprite2.pivot.coordY + realY3);
                } else {
                    if (backSprite2.pivot.isUsingFactor()) {
                        var157.x = -Std.int(realWid3 * backSprite2.pivot.centerFactorX + realX3);
                        var157.y = -Std.int(realHei3 * backSprite2.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = backSprite2.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = backSprite2.rawTile.height;
                var157 = new h2d.col.IPoint();
                if (backSprite2.pivot.isUsingCoord()) {
                    var157.x = -Std.int(backSprite2.pivot.coordX);
                    var157.y = -Std.int(backSprite2.pivot.coordY);
                } else {
                    if (backSprite2.pivot.isUsingFactor()) {
                        var157.x = -Std.int(rawTileWidth2 * backSprite2.pivot.centerFactorX);
                        var157.y = -Std.int(rawTileHeight2 * backSprite2.pivot.centerFactorY);
                    }
                }
            }
            backSprite2.rawTile.dx = var157.x;
            backSprite2.rawTile.dy = var157.y;
            backSprite2.rawTile.innerTex.set_filter(h3d.mat.Filter.Nearest);
            this.backSprite.smooth = false;
            var difform: Float = Math.cos(Math.PI * 3.0 * this.bumpAnimRatio) * this.bumpAnimRatio * 0.3;
            var rootSprite2: HSprite = this.rootSprite;
            rootSprite2.posChanged = true;
            rootSprite2.scaleX = 1.0;
            var rootSprite3: HSprite = this.rootSprite;
            rootSprite3.posChanged = true;
            rootSprite3.scaleY = 1.0;
            var backSprite3: HSprite = this.backSprite;
            backSprite3.posChanged = true;
            backSprite3.scaleX = 1.0 - difform;
            var backSprite4: HSprite = this.backSprite;
            backSprite4.posChanged = true;
            backSprite4.scaleY = 1.0 + difform;
            var frontSprite3: HSprite = this.frontSprite;
            frontSprite3.posChanged = true;
            frontSprite3.scaleX = 1.0 - difform;
            var frontSprite4: HSprite = this.frontSprite;
            frontSprite4.posChanged = true;
            frontSprite4.scaleY = 1.0 + difform;
        } else {
            if (!this.cd.fastCheck.exists(796917760) && !this.cd.fastCheck.exists(201326592)) {
                var frontSprite8: HSprite;
                frontSprite8 = this.frontSprite;
                var var501: h2d.col.IPoint;
                if (!frontSprite8.destroyed && frontSprite8.lib != null && frontSprite8.groupName != null && frontSprite8.frameData != null) {
                    var frameData6: FrameData;
                    frameData6 = frontSprite8.frameData;
                    frontSprite8.rawTile.setPosition(frameData6.x, frameData6.y);
                    frontSprite8.rawTile.setSize(frameData6.wid, frameData6.hei);
                    var realX6: Float;
                    realX6 = frameData6.realX;
                    var realY6: Float;
                    realY6 = frameData6.realY;
                    var realWid6: Float;
                    realWid6 = frameData6.realWid;
                    var realHei6: Float;
                    realHei6 = frameData6.realHei;
                    var501 = new h2d.col.IPoint();
                    if (frontSprite8.pivot.isUsingCoord()) {
                        var501.x = -Std.int(frontSprite8.pivot.coordX + realX6);
                        var501.y = -Std.int(frontSprite8.pivot.coordY + realY6);
                    } else {
                        if (frontSprite8.pivot.isUsingFactor()) {
                            var501.x = -Std.int(realWid6 * frontSprite8.pivot.centerFactorX + realX6);
                            var501.y = -Std.int(realHei6 * frontSprite8.pivot.centerFactorY + realY6);
                        }
                    }
                } else {
                    var rawTileWidth5: Float;
                    rawTileWidth5 = frontSprite8.rawTile.width;
                    var rawTileHeight5: Float;
                    rawTileHeight5 = frontSprite8.rawTile.height;
                    var501 = new h2d.col.IPoint();
                    if (frontSprite8.pivot.isUsingCoord()) {
                        var501.x = -Std.int(frontSprite8.pivot.coordX);
                        var501.y = -Std.int(frontSprite8.pivot.coordY);
                    } else {
                        if (frontSprite8.pivot.isUsingFactor()) {
                            var501.x = -Std.int(rawTileWidth5 * frontSprite8.pivot.centerFactorX);
                            var501.y = -Std.int(rawTileHeight5 * frontSprite8.pivot.centerFactorY);
                        }
                    }
                }
                frontSprite8.rawTile.dx = var501.x;
                frontSprite8.rawTile.dy = var501.y;
                frontSprite8.rawTile.innerTex.set_filter(h3d.mat.Filter.Linear);
                this.frontSprite.smooth = true;
                var backSprite8: HSprite;
                backSprite8 = this.backSprite;
                var var595: h2d.col.IPoint;
                if (!backSprite8.destroyed && backSprite8.lib != null && backSprite8.groupName != null && backSprite8.frameData != null) {
                    var frameData7: FrameData;
                    frameData7 = backSprite8.frameData;
                    backSprite8.rawTile.setPosition(frameData7.x, frameData7.y);
                    backSprite8.rawTile.setSize(frameData7.wid, frameData7.hei);
                    var realX7: Float;
                    realX7 = frameData7.realX;
                    var realY7: Float;
                    realY7 = frameData7.realY;
                    var realWid7: Float;
                    realWid7 = frameData7.realWid;
                    var realHei7: Float;
                    realHei7 = frameData7.realHei;
                    var595 = new h2d.col.IPoint();
                    if (backSprite8.pivot.isUsingCoord()) {
                        var595.x = -Std.int(backSprite8.pivot.coordX + realX7);
                        var595.y = -Std.int(backSprite8.pivot.coordY + realY7);
                    } else {
                        if (backSprite8.pivot.isUsingFactor()) {
                            var595.x = -Std.int(realWid7 * backSprite8.pivot.centerFactorX + realX7);
                            var595.y = -Std.int(realHei7 * backSprite8.pivot.centerFactorY + realY7);
                        }
                    }
                } else {
                    var rawTileWidth6: Float;
                    rawTileWidth6 = backSprite8.rawTile.width;
                    var rawTileHeight6: Float;
                    rawTileHeight6 = backSprite8.rawTile.height;
                    var595 = new h2d.col.IPoint();
                    if (backSprite8.pivot.isUsingCoord()) {
                        var595.x = -Std.int(backSprite8.pivot.coordX);
                        var595.y = -Std.int(backSprite8.pivot.coordY);
                    } else {
                        if (backSprite8.pivot.isUsingFactor()) {
                            var595.x = -Std.int(rawTileWidth6 * backSprite8.pivot.centerFactorX);
                            var595.y = -Std.int(rawTileHeight6 * backSprite8.pivot.centerFactorY);
                        }
                    }
                }
                backSprite8.rawTile.dx = var595.x;
                backSprite8.rawTile.dy = var595.y;
                backSprite8.rawTile.innerTex.set_filter(h3d.mat.Filter.Linear);
                this.backSprite.smooth = true;
                var rootSprite6: HSprite;
                rootSprite6 = this.rootSprite;
                rootSprite6.posChanged = true;
                rootSprite6.scaleX = 1.0;
                var rootSprite7: HSprite;
                rootSprite7 = this.rootSprite;
                rootSprite7.posChanged = true;
                rootSprite7.scaleY = 1.0;
                var ratio: Float;
                ratio = Math.sin(pr.Game.ME.data.gameTimeS);
                var stretch: Float;
                stretch = 1.0 + 0.05 * ratio;
                var backSprite9: HSprite;
                backSprite9 = this.backSprite;
                backSprite9.posChanged = true;
                backSprite9.scaleX = 1.0 / stretch;
                var backSprite10: HSprite;
                backSprite10 = this.backSprite;
                backSprite10.posChanged = true;
                backSprite10.scaleY = stretch;
                var frontSprite9: HSprite;
                frontSprite9 = this.frontSprite;
                frontSprite9.posChanged = true;
                frontSprite9.scaleX = 1.0 / stretch;
                var frontSprite10: HSprite;
                frontSprite10 = this.frontSprite;
                frontSprite10.posChanged = true;
                frontSprite10.scaleY = stretch;
            } else {
                var frontSprite5: HSprite;
                frontSprite5 = this.frontSprite;
                var var289: h2d.col.IPoint;
                if (!frontSprite5.destroyed && frontSprite5.lib != null && frontSprite5.groupName != null && frontSprite5.frameData != null) {
                    var frameData4: FrameData;
                    frameData4 = frontSprite5.frameData;
                    frontSprite5.rawTile.setPosition(frameData4.x, frameData4.y);
                    frontSprite5.rawTile.setSize(frameData4.wid, frameData4.hei);
                    var realX4: Float;
                    realX4 = frameData4.realX;
                    var realY4: Float;
                    realY4 = frameData4.realY;
                    var realWid4: Float;
                    realWid4 = frameData4.realWid;
                    var realHei4: Float;
                    realHei4 = frameData4.realHei;
                    var289 = new h2d.col.IPoint();
                    if (frontSprite5.pivot.isUsingCoord()) {
                        var289.x = -Std.int(frontSprite5.pivot.coordX + realX4);
                        var289.y = -Std.int(frontSprite5.pivot.coordY + realY4);
                    } else {
                        if (frontSprite5.pivot.isUsingFactor()) {
                            var289.x = -Std.int(realWid4 * frontSprite5.pivot.centerFactorX + realX4);
                            var289.y = -Std.int(realHei4 * frontSprite5.pivot.centerFactorY + realY4);
                        }
                    }
                } else {
                    var rawTileWidth3: Float;
                    rawTileWidth3 = frontSprite5.rawTile.width;
                    var rawTileHeight3: Float;
                    rawTileHeight3 = frontSprite5.rawTile.height;
                    var289 = new h2d.col.IPoint();
                    if (frontSprite5.pivot.isUsingCoord()) {
                        var289.x = -Std.int(frontSprite5.pivot.coordX);
                        var289.y = -Std.int(frontSprite5.pivot.coordY);
                    } else {
                        if (frontSprite5.pivot.isUsingFactor()) {
                            var289.x = -Std.int(rawTileWidth3 * frontSprite5.pivot.centerFactorX);
                            var289.y = -Std.int(rawTileHeight3 * frontSprite5.pivot.centerFactorY);
                        }
                    }
                }
                frontSprite5.rawTile.dx = var289.x;
                frontSprite5.rawTile.dy = var289.y;
                frontSprite5.rawTile.innerTex.set_filter(h3d.mat.Filter.Nearest);
                this.frontSprite.smooth = false;
                var backSprite5: HSprite;
                backSprite5 = this.backSprite;
                var var383: h2d.col.IPoint;
                if (!backSprite5.destroyed && backSprite5.lib != null && backSprite5.groupName != null && backSprite5.frameData != null) {
                    var frameData5: FrameData;
                    frameData5 = backSprite5.frameData;
                    backSprite5.rawTile.setPosition(frameData5.x, frameData5.y);
                    backSprite5.rawTile.setSize(frameData5.wid, frameData5.hei);
                    var realX5: Float;
                    realX5 = frameData5.realX;
                    var realY5: Float;
                    realY5 = frameData5.realY;
                    var realWid5: Float;
                    realWid5 = frameData5.realWid;
                    var realHei5: Float;
                    realHei5 = frameData5.realHei;
                    var383 = new h2d.col.IPoint();
                    if (backSprite5.pivot.isUsingCoord()) {
                        var383.x = -Std.int(backSprite5.pivot.coordX + realX5);
                        var383.y = -Std.int(backSprite5.pivot.coordY + realY5);
                    } else {
                        if (backSprite5.pivot.isUsingFactor()) {
                            var383.x = -Std.int(realWid5 * backSprite5.pivot.centerFactorX + realX5);
                            var383.y = -Std.int(realHei5 * backSprite5.pivot.centerFactorY + realY5);
                        }
                    }
                } else {
                    var rawTileWidth4: Float;
                    rawTileWidth4 = backSprite5.rawTile.width;
                    var rawTileHeight4: Float;
                    rawTileHeight4 = backSprite5.rawTile.height;
                    var383 = new h2d.col.IPoint();
                    if (backSprite5.pivot.isUsingCoord()) {
                        var383.x = -Std.int(backSprite5.pivot.coordX);
                        var383.y = -Std.int(backSprite5.pivot.coordY);
                    } else {
                        if (backSprite5.pivot.isUsingFactor()) {
                            var383.x = -Std.int(rawTileWidth4 * backSprite5.pivot.centerFactorX);
                            var383.y = -Std.int(rawTileHeight4 * backSprite5.pivot.centerFactorY);
                        }
                    }
                }
                backSprite5.rawTile.dx = var383.x;
                backSprite5.rawTile.dy = var383.y;
                backSprite5.rawTile.innerTex.set_filter(h3d.mat.Filter.Nearest);
                this.backSprite.smooth = false;
                var rootSprite4: HSprite;
                rootSprite4 = this.rootSprite;
                rootSprite4.posChanged = true;
                rootSprite4.scaleX = 1.0 / this.rootStretch;
                var rootSprite5: HSprite;
                rootSprite5 = this.rootSprite;
                rootSprite5.posChanged = true;
                rootSprite5.scaleY = this.rootStretch;
                var backSprite6: HSprite;
                backSprite6 = this.backSprite;
                backSprite6.posChanged = true;
                backSprite6.scaleX = 1.0 / this.plantStretch;
                var backSprite7: HSprite;
                backSprite7 = this.backSprite;
                backSprite7.posChanged = true;
                backSprite7.scaleY = this.plantStretch;
                var frontSprite6: HSprite;
                frontSprite6 = this.frontSprite;
                frontSprite6.posChanged = true;
                frontSprite6.scaleX = 1.0 / this.plantStretch;
                var frontSprite7: HSprite;
                frontSprite7 = this.frontSprite;
                frontSprite7.posChanged = true;
                frontSprite7.scaleY = this.plantStretch;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.CarnivorousPlant.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.CarnivorousPlant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var tClose2: Float = this.tClose;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), tClose2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tClose2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var tOpen2: Float = this.tOpen;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), tOpen2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, tOpen2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tClose");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.CarnivorousPlant.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.fromGardenerBoss = false;
        this.roomSide = 0;
        this.heroWasInside = false;
        this.plantStretch = 1.0;
        this.rootStretch = 1.0;
        this.bumpAnimRatio = 0.0;
        this.announced = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tClose = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tOpen = float2;
    }

    public static function __anon_26690(f: __ClosureCtx_11708): Void {
        (switch (f) { case __ClosureCtx_11708.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_11708.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_11708.Ctx(_, _, __param): __param; }));
    }
}
