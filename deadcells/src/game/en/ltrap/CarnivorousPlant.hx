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

    @:s public var tClose: Float;
    @:s public var tOpen: Float;
    public var hitArea: tool.Area;
    public var fromGardenerBoss: Bool = false;
    public var roomSide: Int = 0;
    public var placedOnGround: Bool;
    public var rootSprite: HSprite;
    public var backSprite: HSprite;
    public var frontSprite: HSprite;
    public var heroWasInside: Bool = false;
    public var plantStretch: Float = 1.0;
    public var rootStretch: Float = 1.0;
    public var bumpAnimRatio: Float = 0.0;
    public var announced: Bool = false;

    public function new(l: pr.Level, x: Int, y: Int, _roomSide: Null<Int>) {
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var n: Int = this.cy + 1;
        var placedOnGround: Bool;
        if (cx2 >= 0 && cx2 < levelMap.wid && n >= 0 && n < levelMap.hei) {
            if (levelMap.hasCollEq(cx2, n, 225, 1)) {
                var flag: Bool;
                if (cx2 >= 0 && cx2 < levelMap.wid && n >= 0 && n < levelMap.hei) {
                    if (levelMap.collisions[cx2 + n * levelMap.wid] & 8 != 0) {
                        if (levelMap.hasColl(cx2, n + 1)) {
                            flag = cx2 >= 0 && cx2 < levelMap.wid && n - 1 >= 0 && n - 1 < levelMap.hei && levelMap.collisions[cx2 + (n - 1) * levelMap.wid] & 512 != 0;
                        } else {
                            flag = true;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                placedOnGround = !flag;
            } else {
                placedOnGround = false;
            }
        } else {
            placedOnGround = false;
        }
        this.placedOnGround = placedOnGround;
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
        var value: Float = this.cx + this.xr;
        var value2: Float = this.cy + this.yr;
        spr.x = value * 24.0;
        spr.y = value2 * 24.0;
        nrmTex = null;
        if (nrmTex != null) {
            this.nrmShader = new NormalMap(nrmTex);
            (cast spr.addShader(this.nrmShader) : NormalMap);
            if (spr.lib.pages.length > 1) {
                spr.onFrameChange = () -> (function(f: __ClosureCtx_11708): Void {
                    (switch (f) { case __ClosureCtx_11708.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_11708.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_11708.Ctx(_, _, __param): __param; }));
                })(__ClosureCtx_11708.Ctx(this.syncNormalTextureFor, spr, this.nrmShader));
                spr.onFrameChange();
            }
        }
        var value3: Float = Math.PI / 8.0 * this.roomSide;
        spr.rotation += value3;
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
            nrmShader.texture = spr.lib.getNormalMapFromSprite(spr);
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
        var fn: (Void -> Void);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(796917760);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(201326592);
        this.setCollisionState(false);
        this.setClosedSprites();
        var values: Array<Float> = [30.0];
        var rpRng2: libs.Rand = null;
        var dmg: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                dmg = values[0];
            } else {
                var value: Float = values[0];
                var value2: Float;
                if (rpRng2 == null) {
                    value2 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float = (rpRng2.seed * 16807.0) % 2147483647.0;
                    rpRng2.seed = seed;
                    value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value3: Float = value * value2;
                var value4: Float;
                if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                    value4 = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
                } else {
                    value4 = value3;
                }
                dmg = value4;
            }
        } else {
            if (rpRng2 == null) {
                var value5: Float = values[0];
                var rpHigh2: Float = values[1];
                dmg = value5 + Math.random() * (rpHigh2 - value5);
            } else {
                var value6: Float = values[0];
                var seed2: Float = (rpRng2.seed * 16807.0) % 2147483647.0;
                rpRng2.seed = seed2;
                dmg = value6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value6);
            }
        }
        var bump: Float = -0.5;
        var a: tool.atk.AttackData;
        var cdInst: tool.Cooldown.ToolCdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var hitArea2: tool.Area = this.hitArea;
            var flag: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (hitArea2.isCircle) {
                        var value7: Float;
                        if (hitArea2.relativeTo == null) {
                            value7 = hitArea2.x;
                        } else {
                            var relativeTo3: Entity = hitArea2.relativeTo;
                            var cx2: Int = relativeTo3.cx;
                            var cx3: Float = relativeTo3.cx;
                            var xr2: Float = relativeTo3.xr;
                            var value8: Float = (cx3 + relativeTo3.xr) * 24.0;
                            var relativeTo2: Entity = hitArea2.relativeTo;
                            value7 = value8 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var eCx: Int = e.cx;
                        var eCx2: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value9: Float = (eCx2 + e.xr) * 24.0;
                        var eRadius: Float = e.radius;
                        var value10: Float = value9 - e.radius;
                        var widPx2: Float = hitArea2.widPx;
                        var flag2: Bool;
                        if (value7 >= value10 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value11: Float;
                            if (hitArea2.relativeTo == null) {
                                value11 = hitArea2.x;
                            } else {
                                var relativeTo4: Entity = hitArea2.relativeTo;
                                var cx4: Int = relativeTo4.cx;
                                var cx5: Float = relativeTo4.cx;
                                var xr3: Float = relativeTo4.xr;
                                var value12: Float = (cx5 + relativeTo4.xr) * 24.0;
                                var relativeTo5: Entity = hitArea2.relativeTo;
                                value11 = value12 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var eCx3: Int = e.cx;
                            var eCx4: Float = e.cx;
                            var eXr2: Float = e.xr;
                            var value13: Float = (eCx4 + e.xr) * 24.0;
                            var eRadius2: Float = e.radius;
                            var value14: Float = value13 + e.radius;
                            var widPx3: Float = hitArea2.widPx;
                            flag2 = value11 < value14 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value15: Float;
                            if (hitArea2.relativeTo == null) {
                                value15 = hitArea2.y;
                            } else {
                                var relativeTo6: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo7: Entity = hitArea2.relativeTo;
                                    var cy2: Int = relativeTo7.cy;
                                    var cy3: Float = relativeTo7.cy;
                                    var yr2: Float = relativeTo7.yr;
                                    var value16: Float = (cy3 + relativeTo7.yr) * 24.0;
                                    var relativeTo8: Entity = hitArea2.relativeTo;
                                    value15 = value16 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo9: Entity = hitArea2.relativeTo;
                                    var cy4: Int = relativeTo9.cy;
                                    var cy5: Float = relativeTo9.cy;
                                    var yr3: Float = relativeTo9.yr;
                                    var value17: Float = (cy5 + relativeTo9.yr) * 24.0;
                                    var hei2: Float = relativeTo9.hei;
                                    value15 = value17 - relativeTo9.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy: Int = e.cy;
                            var eCy2: Float = e.cy;
                            var eYr: Float = e.yr;
                            var value18: Float = (eCy2 + e.yr) * 24.0;
                            var eHei: Float = e.hei;
                            var value19: Float = value18 - e.hei * 0.5;
                            var eHei2: Float = e.hei;
                            var value20: Float = value19 - e.hei * 0.5;
                            var widPx4: Float = hitArea2.widPx;
                            flag3 = value15 >= value20 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value21: Float;
                            if (hitArea2.relativeTo == null) {
                                value21 = hitArea2.y;
                            } else {
                                var relativeTo10: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo11: Entity = hitArea2.relativeTo;
                                    var cy6: Int = relativeTo11.cy;
                                    var cy7: Float = relativeTo11.cy;
                                    var yr4: Float = relativeTo11.yr;
                                    var value22: Float = (cy7 + relativeTo11.yr) * 24.0;
                                    var relativeTo12: Entity = hitArea2.relativeTo;
                                    value21 = value22 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo13: Entity = hitArea2.relativeTo;
                                    var cy8: Int = relativeTo13.cy;
                                    var cy9: Float = relativeTo13.cy;
                                    var yr5: Float = relativeTo13.yr;
                                    var value23: Float = (cy9 + relativeTo13.yr) * 24.0;
                                    var hei3: Float = relativeTo13.hei;
                                    value21 = value23 - relativeTo13.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy3: Int = e.cy;
                            var eCy4: Float = e.cy;
                            var eYr2: Float = e.yr;
                            var value24: Float = (eCy4 + e.yr) * 24.0;
                            var eHei3: Float = e.hei;
                            var value25: Float = value24 - e.hei * 0.5;
                            var eHei4: Float = e.hei;
                            var value26: Float = value25 + e.hei * 0.5;
                            var widPx5: Float = hitArea2.widPx;
                            flag = value21 < value26 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value27: Float;
                        if (hitArea2.relativeTo == null) {
                            value27 = hitArea2.x;
                        } else {
                            var relativeTo14: Entity = hitArea2.relativeTo;
                            var cx6: Int = relativeTo14.cx;
                            var cx7: Float = relativeTo14.cx;
                            var xr4: Float = relativeTo14.xr;
                            var value28: Float = (cx7 + relativeTo14.xr) * 24.0;
                            var relativeTo15: Entity = hitArea2.relativeTo;
                            value27 = value28 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var eCx5: Int = e.cx;
                        var eCx6: Float = e.cx;
                        var eXr3: Float = e.xr;
                        var value29: Float = (eCx6 + e.xr) * 24.0;
                        var eRadius3: Float = e.radius;
                        var value30: Float = value29 - e.radius;
                        var widPx6: Float = hitArea2.widPx;
                        var flag4: Bool;
                        if (value27 >= value30 - hitArea2.widPx * 0.5) {
                            var value31: Float;
                            if (hitArea2.relativeTo == null) {
                                value31 = hitArea2.x;
                            } else {
                                var relativeTo16: Entity = hitArea2.relativeTo;
                                var cx8: Int = relativeTo16.cx;
                                var cx9: Float = relativeTo16.cx;
                                var xr5: Float = relativeTo16.xr;
                                var value32: Float = (cx9 + relativeTo16.xr) * 24.0;
                                var relativeTo17: Entity = hitArea2.relativeTo;
                                value31 = value32 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var eCx7: Int = e.cx;
                            var eCx8: Float = e.cx;
                            var eXr4: Float = e.xr;
                            var value33: Float = (eCx8 + e.xr) * 24.0;
                            var eRadius4: Float = e.radius;
                            var value34: Float = value33 + e.radius;
                            var widPx7: Float = hitArea2.widPx;
                            flag4 = value31 < value34 + hitArea2.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value35: Float;
                            if (hitArea2.relativeTo == null) {
                                value35 = hitArea2.y;
                            } else {
                                var relativeTo18: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = hitArea2.relativeTo;
                                    var cy10: Int = relativeTo19.cy;
                                    var cy11: Float = relativeTo19.cy;
                                    var yr6: Float = relativeTo19.yr;
                                    var value36: Float = (cy11 + relativeTo19.yr) * 24.0;
                                    var relativeTo20: Entity = hitArea2.relativeTo;
                                    value35 = value36 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo21: Entity = hitArea2.relativeTo;
                                    var cy12: Int = relativeTo21.cy;
                                    var cy13: Float = relativeTo21.cy;
                                    var yr7: Float = relativeTo21.yr;
                                    var value37: Float = (cy13 + relativeTo21.yr) * 24.0;
                                    var hei4: Float = relativeTo21.hei;
                                    value35 = value37 - relativeTo21.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy5: Int = e.cy;
                            var eCy6: Float = e.cy;
                            var eYr3: Float = e.yr;
                            var value38: Float = (eCy6 + e.yr) * 24.0;
                            var eHei5: Float = e.hei;
                            var value39: Float = value38 - e.hei * 0.5;
                            var eHei6: Float = e.hei;
                            var value40: Float = value39 - e.hei * 0.5;
                            var heiPx2: Float = hitArea2.heiPx;
                            flag5 = value35 >= value40 - hitArea2.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value41: Float;
                            if (hitArea2.relativeTo == null) {
                                value41 = hitArea2.y;
                            } else {
                                var relativeTo22: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo23: Entity = hitArea2.relativeTo;
                                    var cy14: Int = relativeTo23.cy;
                                    var cy15: Float = relativeTo23.cy;
                                    var yr8: Float = relativeTo23.yr;
                                    var value42: Float = (cy15 + relativeTo23.yr) * 24.0;
                                    var relativeTo24: Entity = hitArea2.relativeTo;
                                    value41 = value42 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo25: Entity = hitArea2.relativeTo;
                                    var cy16: Int = relativeTo25.cy;
                                    var cy17: Float = relativeTo25.cy;
                                    var yr9: Float = relativeTo25.yr;
                                    var value43: Float = (cy17 + relativeTo25.yr) * 24.0;
                                    var hei5: Float = relativeTo25.hei;
                                    value41 = value43 - relativeTo25.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy7: Int = e.cy;
                            var eCy8: Float = e.cy;
                            var eYr4: Float = e.yr;
                            var value44: Float = (eCy8 + e.yr) * 24.0;
                            var eHei7: Float = e.hei;
                            var value45: Float = value44 - e.hei * 0.5;
                            var eHei8: Float = e.hei;
                            var value46: Float = value45 + e.hei * 0.5;
                            var heiPx3: Float = hitArea2.heiPx;
                            flag = value41 < value46 + hitArea2.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (hitArea2.isCircle) {
                        var value47: Float;
                        if (hitArea2.relativeTo == null) {
                            value47 = hitArea2.x;
                        } else {
                            var relativeTo26: Entity = hitArea2.relativeTo;
                            var cx10: Int = relativeTo26.cx;
                            var cx11: Float = relativeTo26.cx;
                            var xr6: Float = relativeTo26.xr;
                            var value48: Float = cx11 + relativeTo26.xr;
                            var relativeTo27: Entity = hitArea2.relativeTo;
                            value47 = value48 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var value49: Float;
                        if (hitArea2.relativeTo == null) {
                            value49 = hitArea2.y;
                        } else {
                            var relativeTo28: Entity = hitArea2.relativeTo;
                            if (hitArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo29: Entity = hitArea2.relativeTo;
                                var cy18: Int = relativeTo29.cy;
                                var cy19: Float = relativeTo29.cy;
                                var yr10: Float = relativeTo29.yr;
                                var value50: Float = cy19 + relativeTo29.yr;
                                var relativeTo30: Entity = hitArea2.relativeTo;
                                value49 = value50 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                            } else {
                                var relativeTo31: Entity = hitArea2.relativeTo;
                                var cy20: Int = relativeTo31.cy;
                                var cy21: Float = relativeTo31.cy;
                                var yr11: Float = relativeTo31.yr;
                                var value51: Float = cy21 + relativeTo31.yr;
                                var hei6: Float = relativeTo31.hei;
                                value49 = value51 * 24.0 - relativeTo31.hei * 0.5 + hitArea2.y;
                            }
                        }
                        var eCx9: Int = e.cx;
                        var eCx10: Float = e.cx;
                        var eXr5: Float = e.xr;
                        var value52: Float = (eCx10 + e.xr) * 24.0;
                        var eCy9: Int = e.cy;
                        var eCy10: Float = e.cy;
                        var eYr5: Float = e.yr;
                        var value53: Float = (eCy10 + e.yr) * 24.0;
                        var eHei9: Float = e.hei;
                        var value54: Float = value53 - e.hei * 0.5;
                        var widPx8: Float = hitArea2.widPx;
                        var value55: Float = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                        var eRadius5: Float = e.radius;
                        var value56: Float = value55 + e.radius;
                        var widPx9: Float = hitArea2.widPx;
                        var value57: Float = hitArea2.widPx / 24.0;
                        var eRadius6: Float = e.radius;
                        flag = (value47 - value52) * (value47 - value52) + (value49 - value54) * (value49 - value54) <= value56 * (value57 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value58: Float;
                        if (hitArea2.relativeTo == null) {
                            value58 = hitArea2.x;
                        } else {
                            var relativeTo32: Entity = hitArea2.relativeTo;
                            var cx12: Int = relativeTo32.cx;
                            var cx13: Float = relativeTo32.cx;
                            var xr7: Float = relativeTo32.xr;
                            var value59: Float = cx13 + relativeTo32.xr;
                            var relativeTo33: Entity = hitArea2.relativeTo;
                            value58 = value59 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                        }
                        var eCx11: Int = e.cx;
                        var eCx12: Float = e.cx;
                        var eXr6: Float = e.xr;
                        var value60: Float = (eCx12 + e.xr) * 24.0;
                        var widPx10: Float = hitArea2.widPx;
                        var value61: Float = value58 - hitArea2.widPx * 0.5;
                        var eRadius7: Float = e.radius;
                        var flag6: Bool;
                        if (value60 >= value61 - e.radius * 0.75) {
                            var value62: Float;
                            if (hitArea2.relativeTo == null) {
                                value62 = hitArea2.x;
                            } else {
                                var relativeTo34: Entity = hitArea2.relativeTo;
                                var cx14: Int = relativeTo34.cx;
                                var cx15: Float = relativeTo34.cx;
                                var xr8: Float = relativeTo34.xr;
                                var value63: Float = cx15 + relativeTo34.xr;
                                var relativeTo35: Entity = hitArea2.relativeTo;
                                value62 = value63 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                            }
                            var eCx13: Int = e.cx;
                            var eCx14: Float = e.cx;
                            var eXr7: Float = e.xr;
                            var value64: Float = eCx14 + e.xr;
                            var widPx11: Float = hitArea2.widPx;
                            var value65: Float = value62 + hitArea2.widPx * 0.5;
                            var eRadius8: Float = e.radius;
                            flag6 = value64 * 24.0 < value65 + e.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value66: Float;
                            if (hitArea2.relativeTo == null) {
                                value66 = hitArea2.y;
                            } else {
                                var relativeTo36: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo37: Entity = hitArea2.relativeTo;
                                    var cy22: Int = relativeTo37.cy;
                                    var cy23: Float = relativeTo37.cy;
                                    var yr12: Float = relativeTo37.yr;
                                    var value67: Float = cy23 + relativeTo37.yr;
                                    var relativeTo38: Entity = hitArea2.relativeTo;
                                    value66 = value67 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo39: Entity = hitArea2.relativeTo;
                                    var cy24: Int = relativeTo39.cy;
                                    var cy25: Float = relativeTo39.cy;
                                    var yr13: Float = relativeTo39.yr;
                                    var value68: Float = cy25 + relativeTo39.yr;
                                    var hei7: Float = relativeTo39.hei;
                                    value66 = value68 * 24.0 - relativeTo39.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy11: Int = e.cy;
                            var eCy12: Float = e.cy;
                            var eYr6: Float = e.yr;
                            var value69: Float = (eCy12 + e.yr) * 24.0;
                            var eHei10: Float = e.hei;
                            var value70: Float = value69 - e.hei * 0.5;
                            var heiPx4: Float = hitArea2.heiPx;
                            var value71: Float = value66 - hitArea2.heiPx * 0.5;
                            var eRadius9: Float = e.radius;
                            flag7 = value70 >= value71 - e.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value72: Float;
                            if (hitArea2.relativeTo == null) {
                                value72 = hitArea2.y;
                            } else {
                                var relativeTo40: Entity = hitArea2.relativeTo;
                                if (hitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo41: Entity = hitArea2.relativeTo;
                                    var cy26: Int = relativeTo41.cy;
                                    var cy27: Float = relativeTo41.cy;
                                    var yr14: Float = relativeTo41.yr;
                                    var value73: Float = cy27 + relativeTo41.yr;
                                    var relativeTo42: Entity = hitArea2.relativeTo;
                                    value72 = value73 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                } else {
                                    var relativeTo43: Entity = hitArea2.relativeTo;
                                    var cy28: Int = relativeTo43.cy;
                                    var cy29: Float = relativeTo43.cy;
                                    var yr15: Float = relativeTo43.yr;
                                    var value74: Float = cy29 + relativeTo43.yr;
                                    var hei8: Float = relativeTo43.hei;
                                    value72 = value74 * 24.0 - relativeTo43.hei * 0.5 + hitArea2.y;
                                }
                            }
                            var eCy13: Int = e.cy;
                            var eCy14: Float = e.cy;
                            var eYr7: Float = e.yr;
                            var value75: Float = (eCy14 + e.yr) * 24.0;
                            var eHei11: Float = e.hei;
                            var value76: Float = value75 - e.hei * 0.5;
                            var heiPx5: Float = hitArea2.heiPx;
                            var value77: Float = value72 + hitArea2.heiPx * 0.5;
                            var eRadius10: Float = e.radius;
                            flag = value76 < value77 + e.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (!flag) {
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
                var uid: Int = this.__uid;
                var n: Int = 1960837120 | (this.__uid & 2097151);
                var eCd: tool.Cooldown = e.cd;
                var ffloor: Float = Math.ffloor(e.cd.baseFps * 1000.0);
                var frames: Float = ffloor / 1000.0;
                var fastCheck2: haxe.ds.IntMap<Dynamic> = eCd2.fastCheck;
                var get5: Dynamic = eCd2.fastCheck.get(n);
                var get3: tool.Cooldown.ToolCdInst = get5;
                if (get3 == null || !(frames < get3.frames) || !false) {
                    if (frames <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            var cdList: Array<tool.Cooldown.ToolCdInst> = cast eCd2.cdList;
                            eCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            eCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = frames;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(n, frames);
                            var fastCheck3: haxe.ds.IntMap<Dynamic> = eCd2.fastCheck;
                            eCd2.fastCheck.set(n, cdInst);
                            eCd2.cdList.push(cdInst);
                        }
                    }
                }
                e.setAffectS(45, 0.25);
            }
        }
        var hitArea3: tool.Area = this.hitArea;
        var hero: en.Hero = pr.Game.ME.hero;
        var flag8: Bool;
        if (hero.life > 0 && !hero.destroyed) {
            if (hero.useRectHitbox) {
                if (hitArea3.isCircle) {
                    var value78: Float;
                    if (hitArea3.relativeTo == null) {
                        value78 = hitArea3.x;
                    } else {
                        var relativeTo44: Entity = hitArea3.relativeTo;
                        value78 = (relativeTo44.cx + relativeTo44.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var flag9: Bool;
                    if (value78 >= (hero.cx + hero.xr) * 24.0 - hero.radius - hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value79: Float;
                        if (hitArea3.relativeTo == null) {
                            value79 = hitArea3.x;
                        } else {
                            var relativeTo45: Entity = hitArea3.relativeTo;
                            value79 = (relativeTo45.cx + relativeTo45.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                        }
                        flag9 = value79 < (hero.cx + hero.xr) * 24.0 + hero.radius + hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag9 = false;
                    }
                    var flag10: Bool;
                    if (flag9) {
                        var value80: Float;
                        if (hitArea3.relativeTo == null) {
                            value80 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo46: Entity = hitArea3.relativeTo;
                                value80 = (relativeTo46.cy + relativeTo46.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo47: Entity = hitArea3.relativeTo;
                                value80 = (relativeTo47.cy + relativeTo47.yr) * 24.0 - relativeTo47.hei * 0.5 + hitArea3.y;
                            }
                        }
                        flag10 = value80 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag10 = false;
                    }
                    if (flag10) {
                        var value81: Float;
                        if (hitArea3.relativeTo == null) {
                            value81 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo48: Entity = hitArea3.relativeTo;
                                value81 = (relativeTo48.cy + relativeTo48.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo49: Entity = hitArea3.relativeTo;
                                value81 = (relativeTo49.cy + relativeTo49.yr) * 24.0 - relativeTo49.hei * 0.5 + hitArea3.y;
                            }
                        }
                        flag8 = value81 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + hitArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag8 = false;
                    }
                } else {
                    var value82: Float;
                    if (hitArea3.relativeTo == null) {
                        value82 = hitArea3.x;
                    } else {
                        var relativeTo50: Entity = hitArea3.relativeTo;
                        value82 = (relativeTo50.cx + relativeTo50.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var flag11: Bool;
                    if (value82 >= (hero.cx + hero.xr) * 24.0 - hero.radius - hitArea3.widPx * 0.5) {
                        var value83: Float;
                        if (hitArea3.relativeTo == null) {
                            value83 = hitArea3.x;
                        } else {
                            var relativeTo51: Entity = hitArea3.relativeTo;
                            value83 = (relativeTo51.cx + relativeTo51.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                        }
                        flag11 = value83 < (hero.cx + hero.xr) * 24.0 + hero.radius + hitArea3.widPx * 0.5;
                    } else {
                        flag11 = false;
                    }
                    var flag12: Bool;
                    if (flag11) {
                        var value84: Float;
                        if (hitArea3.relativeTo == null) {
                            value84 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo52: Entity = hitArea3.relativeTo;
                                value84 = (relativeTo52.cy + relativeTo52.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo53: Entity = hitArea3.relativeTo;
                                value84 = (relativeTo53.cy + relativeTo53.yr) * 24.0 - relativeTo53.hei * 0.5 + hitArea3.y;
                            }
                        }
                        flag12 = value84 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - hitArea3.heiPx * 0.5;
                    } else {
                        flag12 = false;
                    }
                    if (flag12) {
                        var value85: Float;
                        if (hitArea3.relativeTo == null) {
                            value85 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo54: Entity = hitArea3.relativeTo;
                                value85 = (relativeTo54.cy + relativeTo54.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo55: Entity = hitArea3.relativeTo;
                                value85 = (relativeTo55.cy + relativeTo55.yr) * 24.0 - relativeTo55.hei * 0.5 + hitArea3.y;
                            }
                        }
                        flag8 = value85 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + hitArea3.heiPx * 0.5;
                    } else {
                        flag8 = false;
                    }
                }
            } else {
                if (hitArea3.isCircle) {
                    var value86: Float;
                    if (hitArea3.relativeTo == null) {
                        value86 = hitArea3.x;
                    } else {
                        var relativeTo56: Entity = hitArea3.relativeTo;
                        value86 = (relativeTo56.cx + relativeTo56.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var value87: Float;
                    if (hitArea3.relativeTo == null) {
                        value87 = hitArea3.y;
                    } else {
                        if (hitArea3.relativeTo.affects[0].length > 0) {
                            var relativeTo57: Entity = hitArea3.relativeTo;
                            value87 = (relativeTo57.cy + relativeTo57.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                        } else {
                            var relativeTo58: Entity = hitArea3.relativeTo;
                            value87 = (relativeTo58.cy + relativeTo58.yr) * 24.0 - relativeTo58.hei * 0.5 + hitArea3.y;
                        }
                    }
                    var value88: Float = (hero.cx + hero.xr) * 24.0;
                    var value89: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
                    flag8 = (value86 - value88) * (value86 - value88) + (value87 - value89) * (value87 - value89) <= (hitArea3.widPx / 24.0 * 24.0 * 0.5 + hero.radius) * (hitArea3.widPx / 24.0 * 24.0 * 0.5 + hero.radius);
                } else {
                    var value90: Float;
                    if (hitArea3.relativeTo == null) {
                        value90 = hitArea3.x;
                    } else {
                        var relativeTo59: Entity = hitArea3.relativeTo;
                        value90 = (relativeTo59.cx + relativeTo59.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                    }
                    var flag13: Bool;
                    if ((hero.cx + hero.xr) * 24.0 >= value90 - hitArea3.widPx * 0.5 - hero.radius * 0.75) {
                        var value91: Float;
                        if (hitArea3.relativeTo == null) {
                            value91 = hitArea3.x;
                        } else {
                            var relativeTo60: Entity = hitArea3.relativeTo;
                            value91 = (relativeTo60.cx + relativeTo60.xr) * 24.0 + hitArea3.x * hitArea3.relativeTo.dir;
                        }
                        flag13 = (hero.cx + hero.xr) * 24.0 < value91 + hitArea3.widPx * 0.5 + hero.radius * 0.75;
                    } else {
                        flag13 = false;
                    }
                    var flag14: Bool;
                    if (flag13) {
                        var value92: Float;
                        if (hitArea3.relativeTo == null) {
                            value92 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo61: Entity = hitArea3.relativeTo;
                                value92 = (relativeTo61.cy + relativeTo61.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo62: Entity = hitArea3.relativeTo;
                                value92 = (relativeTo62.cy + relativeTo62.yr) * 24.0 - relativeTo62.hei * 0.5 + hitArea3.y;
                            }
                        }
                        flag14 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 >= value92 - hitArea3.heiPx * 0.5 - hero.radius * 0.75;
                    } else {
                        flag14 = false;
                    }
                    if (flag14) {
                        var value93: Float;
                        if (hitArea3.relativeTo == null) {
                            value93 = hitArea3.y;
                        } else {
                            if (hitArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo63: Entity = hitArea3.relativeTo;
                                value93 = (relativeTo63.cy + relativeTo63.yr) * 24.0 - hitArea3.relativeTo.hei * 0.5 + hitArea3.y;
                            } else {
                                var relativeTo64: Entity = hitArea3.relativeTo;
                                value93 = (relativeTo64.cy + relativeTo64.yr) * 24.0 - relativeTo64.hei * 0.5 + hitArea3.y;
                            }
                        }
                        flag8 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 < value93 + hitArea3.heiPx * 0.5 + hero.radius * 0.75;
                    } else {
                        flag8 = false;
                    }
                }
            }
        } else {
            flag8 = false;
        }
        if (flag8) {
            var values2: Array<Float> = [25.0];
            var rpRng: libs.Rand = null;
            if (values2.length == 1) {
                if (Cdb.NO_RANDOM) {
                    dmg = values2[0];
                } else {
                    var value94: Float = values2[0];
                    var value95: Float;
                    if (rpRng == null) {
                        value95 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var seed3: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                        rpRng.seed = seed3;
                        value95 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var value96: Float = value94 * value95;
                    var value97: Float;
                    if (Type.typeof(values2[0]) == Type.ValueType.TInt) {
                        value97 = Std.int((value96 > 0.0 ? value96 + 0.5 : (value96 < 0.0 ? value96 - 0.5 : 0.0)));
                    } else {
                        value97 = value96;
                    }
                    dmg = value97;
                }
            } else {
                if (rpRng == null) {
                    var value98: Float = values2[0];
                    var rpHigh: Float = values2[1];
                    dmg = value98 + Math.random() * (rpHigh - value98);
                } else {
                    var value99: Float = values2[0];
                    var seed4: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                    rpRng.seed = seed4;
                    dmg = value99 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (values2[1] - value99);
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
                var n2: Int = 1962934272 | (this.__uid & 2097151);
                heroCd._setF(n2, 0.5 * pr.Game.ME.hero.cd.baseFps, false);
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
        var fn3: (Void -> Tween) = function(): Tween {
        var fn2: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(201326592);
        var _tween = arg0Tw.create_(function(): Dynamic { return this.plantStretch; }, function(_setV: Dynamic): Void { this.plantStretch = cast(_setV, Float); }, null, 1.2, TType.TEase, (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps * 1000.0);
            return _tween;
    };
        fn = fn3;
        _tween.end(fn);
    }

    public function setCollisionState(opened: Bool): Void {
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = levelMap.collisions[this.cx + this.cy * levelMap.wid];
        c = c | 4;
        c = c | 32;
        var notOnGround: Bool = !this.placedOnGround;
        c = notOnGround ? c | 8 : c & -9;
        c = c | 256;
        var open: Bool = opened || this.placedOnGround;
        c = open ? c | 2 : c & -3;
        open = opened || this.placedOnGround;
        c = open ? c | 1 : c & -2;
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = levelMap.collisions[this.cx + this.cy * levelMap.wid];
        c = c | 4;
        c = c | 32;
        c = c | 8;
        c = c | 256;
        c = c & -3;
        c = c & -2;
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        levelMap2.collisions[this.cx + this.cy * levelMap2.wid] = c;
        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
        levelMap3.collisions[this.cx + 1 + this.cy * levelMap3.wid] = c;
        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
        levelMap4.collisions[this.cx - 1 + this.cy * levelMap4.wid] = c;
        var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
        levelMap5.removeSpot(15, this.cx - 2, this.cy);
        var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
        levelMap6.removeSpot(14, this.cx + 2, this.cy);
        var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
        levelMap7.removeSpot(15, this.cx - 2, this.cy + 1);
        var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
        levelMap8.removeSpot(14, this.cx + 2, this.cy + 1);
        var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
        levelMap9.removeSpot(15, this.cx - 2, this.cy + 2);
        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
        levelMap10.removeSpot(14, this.cx + 2, this.cy + 2);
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
        var flag: Bool;
        if (!this.cd.fastCheck.exists(201326592)) {
            if (e._level != null) {
                var levelMap: LevelMap;
                if (e._level == null) {
                    levelMap = null;
                } else {
                    levelMap = e._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (e._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = e._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var n: Int;
                    n = e.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(eCx, n)) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = e._level.map;
                            }
                            cx = e.cx;
                            cy = e.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && !this.cd.fastCheck.exists(1965031424) && !this.cd._hasSetF(796917760, 0.5 * this.cd.baseFps, false)) {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.plantStretch; }, function(_setV: Dynamic): Void { this.plantStretch = cast(_setV, Float); }, null, 0.75, TType.TEaseOut, 500.0);
            this.announced = false;
        }
        var flag2: Bool;
        if (this.cd.fastCheck.exists(201326592)) {
            var eCd: tool.Cooldown = e.cd;
            var n2: Int = 1962934272 | (this.__uid & 2097151);
            var value: Float = 0.5 * e.cd.baseFps;
            var flag3: Bool;
            if (eCd.fastCheck.exists(n2)) {
                flag3 = true;
            } else {
                eCd._setF(n2, value, false);
                flag3 = false;
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        if (flag2) {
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
                var hits: Bool = hitArea2.hits(e);
                if (hits && e.cy < this.cy) {
                    this.onTouch(e);
                }
            }
            var hitArea3: tool.Area = this.hitArea;
            var hero2: en.Hero = pr.Game.ME.hero;
            var hits2: Bool = hitArea3.hits(hero2);
            var flag: Bool;
            if (hits2) {
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                flag = hero3._level != null && (hero3._level == null ? null : hero3._level.map) != null && ((hero3._level == null ? null : hero3._level.map).hasColl(hero3.cx, hero3.cy + 1) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0 || !hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero3._level == null ? null : hero3._level.map); var slopeX: Int = hero3.cx; var slopeY: Int = hero3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag = false;
            }
            if (flag && pr.Game.ME.hero.cy < this.cy && !pr.Game.ME.hero.cd.fastCheck.exists(1256194048 | (pr.Game.ME.hero.dir & 2097151))) {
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
        var flag2: Bool;
        if (this.heroWasInside) {
            var hitArea4: tool.Area = this.hitArea;
            var hero4: en.Hero = pr.Game.ME.hero;
            var hits3: Bool = hitArea4.hits(hero4);
            flag2 = !hits3;
        } else {
            flag2 = false;
        }
        if (flag2 && this.cd.fastCheck.exists(796917760)) {
            this.close();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (!this.announced && this.cd.fastCheck.exists(796917760)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(796917760);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            flag = frames / this.cd.baseFps <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 48.0, null);
            this.announced = true;
        }
        if (this.bumpAnimRatio > 0.0) {
            var frontSprite2: HSprite = this.frontSprite;
            var iPoint: h2d.col.IPoint;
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
                iPoint = new h2d.col.IPoint();
                if (frontSprite2.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(frontSprite2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(frontSprite2.pivot.coordY + realY2);
                } else {
                    if (frontSprite2.pivot.isUsingFactor()) {
                        iPoint.x = -Std.int(realWid2 * frontSprite2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * frontSprite2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = frontSprite2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = frontSprite2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                if (frontSprite2.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(frontSprite2.pivot.coordX);
                    iPoint.y = -Std.int(frontSprite2.pivot.coordY);
                } else {
                    if (frontSprite2.pivot.isUsingFactor()) {
                        iPoint.x = -Std.int(rawTileWidth * frontSprite2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * frontSprite2.pivot.centerFactorY);
                    }
                }
            }
            frontSprite2.rawTile.dx = iPoint.x;
            frontSprite2.rawTile.dy = iPoint.y;
            frontSprite2.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Nearest);
            this.frontSprite.smooth = false;
            var backSprite2: HSprite = this.backSprite;
            var iPoint2: h2d.col.IPoint;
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
                iPoint2 = new h2d.col.IPoint();
                if (backSprite2.pivot.isUsingCoord()) {
                    iPoint2.x = -Std.int(backSprite2.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(backSprite2.pivot.coordY + realY3);
                } else {
                    if (backSprite2.pivot.isUsingFactor()) {
                        iPoint2.x = -Std.int(realWid3 * backSprite2.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * backSprite2.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = backSprite2.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = backSprite2.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                if (backSprite2.pivot.isUsingCoord()) {
                    iPoint2.x = -Std.int(backSprite2.pivot.coordX);
                    iPoint2.y = -Std.int(backSprite2.pivot.coordY);
                } else {
                    if (backSprite2.pivot.isUsingFactor()) {
                        iPoint2.x = -Std.int(rawTileWidth2 * backSprite2.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * backSprite2.pivot.centerFactorY);
                    }
                }
            }
            backSprite2.rawTile.dx = iPoint2.x;
            backSprite2.rawTile.dy = iPoint2.y;
            backSprite2.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Nearest);
            this.backSprite.smooth = false;
            var difform: Float = Math.cos(Math.PI * 3.0 * this.bumpAnimRatio) * this.bumpAnimRatio * 0.3;
            var rootSprite2: HSprite = this.rootSprite;
            rootSprite2.scaleX = 1.0;
            var rootSprite3: HSprite = this.rootSprite;
            rootSprite3.scaleY = 1.0;
            var backSprite3: HSprite = this.backSprite;
            backSprite3.scaleX = 1.0 - difform;
            var backSprite4: HSprite = this.backSprite;
            backSprite4.scaleY = 1.0 + difform;
            var frontSprite3: HSprite = this.frontSprite;
            frontSprite3.scaleX = 1.0 - difform;
            var frontSprite4: HSprite = this.frontSprite;
            frontSprite4.scaleY = 1.0 + difform;
        } else {
            if (!this.cd.fastCheck.exists(796917760) && !this.cd.fastCheck.exists(201326592)) {
                var frontSprite8: HSprite;
                frontSprite8 = this.frontSprite;
                var iPoint3: h2d.col.IPoint;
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
                    iPoint3 = new h2d.col.IPoint();
                    if (frontSprite8.pivot.isUsingCoord()) {
                        iPoint3.x = -Std.int(frontSprite8.pivot.coordX + realX6);
                        iPoint3.y = -Std.int(frontSprite8.pivot.coordY + realY6);
                    } else {
                        if (frontSprite8.pivot.isUsingFactor()) {
                            iPoint3.x = -Std.int(realWid6 * frontSprite8.pivot.centerFactorX + realX6);
                            iPoint3.y = -Std.int(realHei6 * frontSprite8.pivot.centerFactorY + realY6);
                        }
                    }
                } else {
                    var rawTileWidth5: Float;
                    rawTileWidth5 = frontSprite8.rawTile.width;
                    var rawTileHeight5: Float;
                    rawTileHeight5 = frontSprite8.rawTile.height;
                    iPoint3 = new h2d.col.IPoint();
                    if (frontSprite8.pivot.isUsingCoord()) {
                        iPoint3.x = -Std.int(frontSprite8.pivot.coordX);
                        iPoint3.y = -Std.int(frontSprite8.pivot.coordY);
                    } else {
                        if (frontSprite8.pivot.isUsingFactor()) {
                            iPoint3.x = -Std.int(rawTileWidth5 * frontSprite8.pivot.centerFactorX);
                            iPoint3.y = -Std.int(rawTileHeight5 * frontSprite8.pivot.centerFactorY);
                        }
                    }
                }
                frontSprite8.rawTile.dx = iPoint3.x;
                frontSprite8.rawTile.dy = iPoint3.y;
                frontSprite8.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Linear);
                this.frontSprite.smooth = true;
                var backSprite8: HSprite;
                backSprite8 = this.backSprite;
                var iPoint4: h2d.col.IPoint;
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
                    iPoint4 = new h2d.col.IPoint();
                    if (backSprite8.pivot.isUsingCoord()) {
                        iPoint4.x = -Std.int(backSprite8.pivot.coordX + realX7);
                        iPoint4.y = -Std.int(backSprite8.pivot.coordY + realY7);
                    } else {
                        if (backSprite8.pivot.isUsingFactor()) {
                            iPoint4.x = -Std.int(realWid7 * backSprite8.pivot.centerFactorX + realX7);
                            iPoint4.y = -Std.int(realHei7 * backSprite8.pivot.centerFactorY + realY7);
                        }
                    }
                } else {
                    var rawTileWidth6: Float;
                    rawTileWidth6 = backSprite8.rawTile.width;
                    var rawTileHeight6: Float;
                    rawTileHeight6 = backSprite8.rawTile.height;
                    iPoint4 = new h2d.col.IPoint();
                    if (backSprite8.pivot.isUsingCoord()) {
                        iPoint4.x = -Std.int(backSprite8.pivot.coordX);
                        iPoint4.y = -Std.int(backSprite8.pivot.coordY);
                    } else {
                        if (backSprite8.pivot.isUsingFactor()) {
                            iPoint4.x = -Std.int(rawTileWidth6 * backSprite8.pivot.centerFactorX);
                            iPoint4.y = -Std.int(rawTileHeight6 * backSprite8.pivot.centerFactorY);
                        }
                    }
                }
                backSprite8.rawTile.dx = iPoint4.x;
                backSprite8.rawTile.dy = iPoint4.y;
                backSprite8.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Linear);
                this.backSprite.smooth = true;
                var rootSprite6: HSprite;
                rootSprite6 = this.rootSprite;
                rootSprite6.scaleX = 1.0;
                var rootSprite7: HSprite;
                rootSprite7 = this.rootSprite;
                rootSprite7.scaleY = 1.0;
                var ratio: Float;
                ratio = Math.sin(pr.Game.ME.data.gameTimeS);
                var stretch: Float;
                stretch = 1.0 + 0.05 * ratio;
                var backSprite9: HSprite;
                backSprite9 = this.backSprite;
                backSprite9.scaleX = 1.0 / stretch;
                var backSprite10: HSprite;
                backSprite10 = this.backSprite;
                backSprite10.scaleY = stretch;
                var frontSprite9: HSprite;
                frontSprite9 = this.frontSprite;
                frontSprite9.scaleX = 1.0 / stretch;
                var frontSprite10: HSprite;
                frontSprite10 = this.frontSprite;
                frontSprite10.scaleY = stretch;
            } else {
                var frontSprite5: HSprite;
                frontSprite5 = this.frontSprite;
                var iPoint5: h2d.col.IPoint;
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
                    iPoint5 = new h2d.col.IPoint();
                    if (frontSprite5.pivot.isUsingCoord()) {
                        iPoint5.x = -Std.int(frontSprite5.pivot.coordX + realX4);
                        iPoint5.y = -Std.int(frontSprite5.pivot.coordY + realY4);
                    } else {
                        if (frontSprite5.pivot.isUsingFactor()) {
                            iPoint5.x = -Std.int(realWid4 * frontSprite5.pivot.centerFactorX + realX4);
                            iPoint5.y = -Std.int(realHei4 * frontSprite5.pivot.centerFactorY + realY4);
                        }
                    }
                } else {
                    var rawTileWidth3: Float;
                    rawTileWidth3 = frontSprite5.rawTile.width;
                    var rawTileHeight3: Float;
                    rawTileHeight3 = frontSprite5.rawTile.height;
                    iPoint5 = new h2d.col.IPoint();
                    if (frontSprite5.pivot.isUsingCoord()) {
                        iPoint5.x = -Std.int(frontSprite5.pivot.coordX);
                        iPoint5.y = -Std.int(frontSprite5.pivot.coordY);
                    } else {
                        if (frontSprite5.pivot.isUsingFactor()) {
                            iPoint5.x = -Std.int(rawTileWidth3 * frontSprite5.pivot.centerFactorX);
                            iPoint5.y = -Std.int(rawTileHeight3 * frontSprite5.pivot.centerFactorY);
                        }
                    }
                }
                frontSprite5.rawTile.dx = iPoint5.x;
                frontSprite5.rawTile.dy = iPoint5.y;
                frontSprite5.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Nearest);
                this.frontSprite.smooth = false;
                var backSprite5: HSprite;
                backSprite5 = this.backSprite;
                var iPoint6: h2d.col.IPoint;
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
                    iPoint6 = new h2d.col.IPoint();
                    if (backSprite5.pivot.isUsingCoord()) {
                        iPoint6.x = -Std.int(backSprite5.pivot.coordX + realX5);
                        iPoint6.y = -Std.int(backSprite5.pivot.coordY + realY5);
                    } else {
                        if (backSprite5.pivot.isUsingFactor()) {
                            iPoint6.x = -Std.int(realWid5 * backSprite5.pivot.centerFactorX + realX5);
                            iPoint6.y = -Std.int(realHei5 * backSprite5.pivot.centerFactorY + realY5);
                        }
                    }
                } else {
                    var rawTileWidth4: Float;
                    rawTileWidth4 = backSprite5.rawTile.width;
                    var rawTileHeight4: Float;
                    rawTileHeight4 = backSprite5.rawTile.height;
                    iPoint6 = new h2d.col.IPoint();
                    if (backSprite5.pivot.isUsingCoord()) {
                        iPoint6.x = -Std.int(backSprite5.pivot.coordX);
                        iPoint6.y = -Std.int(backSprite5.pivot.coordY);
                    } else {
                        if (backSprite5.pivot.isUsingFactor()) {
                            iPoint6.x = -Std.int(rawTileWidth4 * backSprite5.pivot.centerFactorX);
                            iPoint6.y = -Std.int(rawTileHeight4 * backSprite5.pivot.centerFactorY);
                        }
                    }
                }
                backSprite5.rawTile.dx = iPoint6.x;
                backSprite5.rawTile.dy = iPoint6.y;
                backSprite5.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Nearest);
                this.backSprite.smooth = false;
                var rootSprite4: HSprite;
                rootSprite4 = this.rootSprite;
                rootSprite4.scaleX = 1.0 / this.rootStretch;
                var rootSprite5: HSprite;
                rootSprite5 = this.rootSprite;
                rootSprite5.scaleY = this.rootStretch;
                var backSprite6: HSprite;
                backSprite6 = this.backSprite;
                backSprite6.scaleX = 1.0 / this.plantStretch;
                var backSprite7: HSprite;
                backSprite7 = this.backSprite;
                backSprite7.scaleY = this.plantStretch;
                var frontSprite6: HSprite;
                frontSprite6 = this.frontSprite;
                frontSprite6.scaleX = 1.0 / this.plantStretch;
                var frontSprite7: HSprite;
                frontSprite7 = this.frontSprite;
                frontSprite7.scaleY = this.plantStretch;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.CarnivorousPlant.__eclids;
    }
}
