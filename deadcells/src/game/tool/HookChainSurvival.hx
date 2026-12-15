// This file has been completely decompiled.
package tool;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;
import libs.Process;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class HookChainSurvival extends Process {
    public var wrapper: h2d.Object<Dynamic>;
    public var owner: en.mob.AmazonSurvival;
    public var parts: Array<HSprite>;
    public var grappling: HSprite;
    public var grapplingWid: Int;
    public var hookRadius: Float;
    public var visible: Bool;
    public var audible: Bool;
    public var maxChainLength: Float;
    public var ratio: Float;
    public var oscil: Float;
    public var tensionOverride: Null<Float>;
    public var dx: Float;
    public var dy: Float;
    public var wx: Float;
    public var wy: Float;
    public var lastWx: Float;
    public var lastWy: Float;
    public var ang: Float;
    public var isBack: Bool;
    public var dir: Int;
    public var item: tool.InventItem;
    public var atkData: tool.atk.AttackData;
    public var targetGetter: (Void -> Array<Dynamic>);
    public var atkType: en.mob.BallAtkType;
    public var hand: String;
    public var checkCollDist: Float;
    public var enableOnionTrail: Bool;
    public var onions: Array<HSprite>;

    public dynamic function onReachNothing(): Void {
    }

    public dynamic function onRetractStart(): Void {
    }

    public dynamic function onRetractComplete(): Void {
    }
    public var lastCheck: tool.FPoint;

    public function new(e: en.mob.AmazonSurvival, k: String, idProjectile: String, len: Float, targetGetter: (Void -> Array<Dynamic>), _hand: String) {
        var var93: LibGroup;
        var var49: h2d.col.IPoint;
        this.hand = "";
        this.lastWy = 0.0;
        this.lastWx = 0.0;
        this.wy = 0.0;
        this.wx = 0.0;
        this.dy = 0.0;
        this.dx = 0.0;
        this.oscil = 0.0;
        this.ratio = 0.0;
        this.audible = true;
        this.grapplingWid = 10;
        super(pr.Game.ME);
        this.targetGetter = targetGetter;
        this.owner = e;
        this.maxChainLength = len;
        this.hand = _hand;
        this.parts = ([] : Array<HSprite>);
        this.hookRadius = 16.799999999999997;
        this.checkCollDist = this.hookRadius;
        this.set_visible(true);
        this.enableOnionTrail = false;
        this.onions = ([] : Array<HSprite>);
        this.isBack = true;
        this.wrapper = new h2d.Object<Dynamic>(null);
        this.owner._level.scroller.addChildAt(this.wrapper, Const.DP_FOREGROUND);
        var d: Float = this.maxChainLength - this.grapplingWid;
        while (d > 0.0) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            if (k == null || 0 < 0 || !assetsGameElements.groups.exists(k) || (assetsGameElements.groups.get(k) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + k;
            }
            if (k == null) {
                var93 = assetsGameElements.currentGroup;
            } else {
                var93 = assetsGameElements.groups.get(k);
            }
            var var35: ((Int) -> Int) = (null == null ? Std.random : null);
            var var29: Int = var93.frames.length;
            var29 = var35(var93.frames.length);
            var var36: Null<Int> = var29;
            if (var36 == null) {
                var36 = 0;
            }
            var e1: HSprite = new HSprite(assetsGameElements, k, var36, null);
            if (null != null) {
                null.addChild(e1);
            }
            var e1Pivot: SpritePivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (null != null) {
                e1.smooth = null;
            }
            this.owner._level.scroller.addChildAt(e1, Const.DP_ROOM_FRONT_HERO);
            var e1Pivot2: SpritePivot = e1.pivot;
            e1Pivot2.centerFactorX = 1.0;
            e1Pivot2.centerFactorY = 0.5;
            e1Pivot2.usingFactor = true;
            e1Pivot2.isUndefined = false;
            this.parts.push(e1);
            if (!e1.destroyed && e1.lib != null && e1.groupName != null && e1.frameData != null) {
                var e1FrameData: FrameData = e1.frameData;
                e1.rawTile.setPosition(e1FrameData.x, e1FrameData.y);
                e1.rawTile.setSize(e1FrameData.wid, e1FrameData.hei);
                var realX2: Float = e1FrameData.realX;
                var realY2: Float = e1FrameData.realY;
                var realWid2: Float = e1FrameData.realWid;
                var realHei2: Float = e1FrameData.realHei;
                var49 = new h2d.col.IPoint();
                if (!e1.pivot.isUndefined && !e1.pivot.usingFactor) {
                    var49.x = -Std.int(e1.pivot.coordX + realX2);
                    var49.y = -Std.int(e1.pivot.coordY + realY2);
                } else {
                    if (!e1.pivot.isUndefined && e1.pivot.usingFactor) {
                        var49.x = -Std.int(realWid2 * e1.pivot.centerFactorX + realX2);
                        var49.y = -Std.int(realHei2 * e1.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = e1.rawTile.width;
                var rawTileHeight: Float = e1.rawTile.height;
                var49 = new h2d.col.IPoint();
                if (!e1.pivot.isUndefined && !e1.pivot.usingFactor) {
                    var49.x = -Std.int(e1.pivot.coordX);
                    var49.y = -Std.int(e1.pivot.coordY);
                } else {
                    if (!e1.pivot.isUndefined && e1.pivot.usingFactor) {
                        var49.x = -Std.int(rawTileWidth * e1.pivot.centerFactorX);
                        var49.y = -Std.int(rawTileHeight * e1.pivot.centerFactorY);
                    }
                }
            }
            e1.rawTile.dx = var49.x;
            e1.rawTile.dy = var49.y;
            d -= e1.rawTile.width;
        }
        var var191: Null<Int> = 0;
        var var55: Null<Float> = 0.5;
        var var56: Null<Float> = 0.5;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        if (var56 == null) {
            var56 = 0.0;
        }
        if (var55 == null) {
            var55 = 0.0;
        }
        if (var191 == null) {
            var191 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, idProjectile, var191, null);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var55, Float);
        pivot2.centerFactorY = cast(var56, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.grappling = hSprite;
        var glowShader: GlowKey = (cast this.grappling.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.grappling.addShader(glowShader) : GlowKey);
        }
        var var215: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var215[0] = cast { inner: 16761666 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var215);
        glowShader.setGlowDatas(colorsData);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        if (wrapper2 != null && wrapper2.parent != null) {
            wrapper2.parent.removeChild(wrapper2);
        }
        this.wrapper = null;
        this.item = null;
        this.owner = null;
        this.grappling = null;
        for (e in this.parts) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.parts = null;
        for (o in this.onions) {
            if (o != null && o.parent != null) {
                o.parent.removeChild(o);
            }
        }
    }

    public function retract(): Void {
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_hookpull.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner3: en.mob.AmazonSurvival = this.owner;
        var owner2: en.mob.AmazonSurvival = this.owner;
        var e: Event = lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
        e.holdWhile(this.isRetracting, false, 0.1, null);
        this.onRetractStart();
    }

    public function launch(a: tool.atk.AttackData, ang: Float = 0.0, _atkType: en.mob.BallAtkType): Void {
        var var5: Float;
        var var148: CdInst;
        var var193: CdInst;
        this.ang = ang;
        this.atkData = a;
        a.addTag(14);
        a.addTag(10);
        this.atkType = _atkType;
        this.lastCheck = null;
        var cd2: Pkg_libs_Cooldown = this.cd;
        for (var15 in cd2.cdList) {
            if (var15.k == 666894336) {
                cd2.cdList.remove(var15);
                var15.frames = 0.0;
                var15.cb = null;
                cd2.fastCheck.remove(var15.k);
                break;
            }
        }
        this.isBack = false;
        if (this.hand == "left") {
            var5 = this.owner.get_handLeftX();
            var5 += Math.cos(ang) * this.grapplingWid * 0.5;
            this.wx = var5;
            var5 = this.owner.get_handLeftY();
            var5 += Math.sin(ang) * this.grapplingWid * 0.5;
            this.wy = var5;
        } else {
            var5 = this.owner.get_handRightX();
            var5 += Math.cos(ang) * this.grapplingWid * 0.5;
            this.wx = var5;
            var5 = this.owner.get_handRightY();
            var5 += Math.sin(ang) * this.grapplingWid * 0.5;
            this.wy = var5;
        }
        var5 = 15.0 * Math.cos(ang);
        var5 *= this.owner.dir;
        this.dx = var5;
        this.dy = 15.0 * Math.sin(ang);
        this.enableOnionTrail = true;
        var cd3: Pkg_libs_Cooldown = this.cd;
        for (var87 in cd3.cdList) {
            if (var87.k == 620756992) {
                cd3.cdList.remove(var87);
                var87.frames = 0.0;
                var87.cb = null;
                cd3.fastCheck.remove(var87.k);
                break;
            }
        }
        var cd4: Pkg_libs_Cooldown = this.cd;
        for (var101 in cd4.cdList) {
            if (var101.k == 624951296) {
                cd4.cdList.remove(var101);
                var101.frames = 0.0;
                var101.cb = null;
                cd4.fastCheck.remove(var101.k);
                break;
            }
        }
        var cd5: Pkg_libs_Cooldown = this.cd;
        for (var115 in cd5.cdList) {
            if (var115.k == 629145600) {
                cd5.cdList.remove(var115);
                var115.frames = 0.0;
                var115.cb = null;
                cd5.fastCheck.remove(var115.k);
                break;
            }
        }
        var cd6: Pkg_libs_Cooldown = this.cd;
        var var131: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var var133: CdInst = cd6._getCdObject(633339904);
        if (var133 == null || !(var131 < var133.frames) || !false) {
            if (var131 <= 0.0) {
                if (var133 != null) {
                    cd6.cdList.remove(var133);
                    var133.frames = 0.0;
                    var133.cb = null;
                    cd6.fastCheck.remove(var133.k);
                }
            } else {
                cd6.fastCheck.set(633339904, true);
                if (var133 != null) {
                    var133.frames = var131;
                } else {
                    cd6.cdList.push(new CdInst(633339904, var131));
                }
            }
            if (null != null) {
                if (var131 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var148 = cd6._getCdObject(633339904);
                    if (var148 == null) {
                        throw 'cannot bind onComplete(${633339904}): cooldown ${633339904} isn\'t running';
                    }
                    var148.cb = null;
                }
            }
        }
        var cd7: Pkg_libs_Cooldown = this.cd;
        var cd8: Pkg_libs_Cooldown = this.cd;
        var var165: CdInst = this.cd._getCdObject(633339904);
        if (var165 == null) {
            var5 = 0.0;
        } else {
            var5 = var165.frames;
        }
        var5 /= this.cd.baseFps;
        var5 += 0.2;
        var5 *= cd8.baseFps;
        var var175: Float = Math.ffloor(var5 * 1000.0) / 1000.0;
        var var177: CdInst = cd7._getCdObject(637534208);
        if (var177 == null || !(var175 < var177.frames) || !false) {
            if (var175 <= 0.0) {
                if (var177 != null) {
                    cd7.cdList.remove(var177);
                    var177.frames = 0.0;
                    var177.cb = null;
                    cd7.fastCheck.remove(var177.k);
                }
            } else {
                cd7.fastCheck.set(637534208, true);
                if (var177 != null) {
                    var177.frames = var175;
                } else {
                    cd7.cdList.push(new CdInst(637534208, var175));
                }
            }
            if (null != null) {
                if (var175 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var193 = cd7._getCdObject(637534208);
                    if (var193 == null) {
                        throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                    }
                    var193.cb = null;
                }
            }
        }
        this.grappling.set_visible(true);
        for (p in this.parts) {
            p.set_visible(true);
        }
        if (this.audible) {
            var lAudio2: LevelAudio = this.owner._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_hookshot.wav", hxd.res.Sound) : hxd.res.Sound);
            var owner3: en.mob.AmazonSurvival = this.owner;
            var owner2: en.mob.AmazonSurvival = this.owner;
            var e: Event = lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
            e.holdWhile(this.isExtending, false, 0.1, null);
        }
    }

    public function isExtending(): Bool {
        if (!this.destroyed) {
            return this.cd.fastCheck.exists(633339904);
        }
        return false;
    }

    public function isRetracting(): Bool {
        if (!this.destroyed && !this.cd.fastCheck.exists(633339904) && !this.cd.fastCheck.exists(637534208)) {
            return !this.isBack;
        }
        return false;
    }

    public override function postUpdate(): Void {
        var grappling4: HSprite;
        var var94: Float;
        var grappling5: HSprite;
        var var105: Float;
        var cr: Null<Float>;
        var cur: HSprite;
        var r: Float;
        var var147: Float;
        var var158: Float;
        var var184: Float;
        var var196: Float;
        var var225: Float;
        var var237: Float;
        var var266: Float;
        var var278: Float;
        var curX: Float;
        var curY: Float;
        var var299: Float;
        var curFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var34: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var377: Float;
        var var385: Float;
        var var44: Bool;
        var var405: Float;
        var var46: CdInst;
        var var420: CdInst;
        var var433: Bool;
        var spPivot: SpritePivot;
        var var451: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var spPivot2: SpritePivot;
        var spLib2: SpriteLib;
        var spGroupName: String;
        var var491: LibGroup;
        var spLib: SpriteLib;
        var spGroupName2: String;
        var var494: LibGroup;
        var var497: FrameData;
        super.postUpdate();
        if (this.owner == null || this.owner.isOutOfGame) {
            return;
        }
        this.oscil *= Math.pow(0.9, this.tmod);
        var grappling2: HSprite = this.grappling;
        grappling2.posChanged = true;
        grappling2.x = this.wx;
        grappling2.posChanged = true;
        grappling2.y = this.wy;
        var grappling3: HSprite = this.grappling;
        grappling3.posChanged = true;
        grappling3.scaleY = (this.dx > 0.0 ? 1.0 : -1.0);
        if (!this.cd.fastCheck.exists(637534208)) {
            if (this.hand == "right") {
                grappling4 = this.grappling;
                var94 = Math.atan2(this.wy - this.owner.get_handRightY(), this.wx - this.owner.get_handRightX());
                grappling4.posChanged = true;
                grappling4.rotation = var94;
            } else {
                grappling5 = this.grappling;
                var105 = Math.atan2(this.wy - this.owner.get_handLeftY(), this.wx - this.owner.get_handLeftX());
                grappling5.posChanged = true;
                grappling5.rotation = var105;
            }
        }
        if (this.tensionOverride != null) {
            cr = this.tensionOverride;
        } else {
            var var115: Float = (this.maxChainLength * this.ratio - this.grapplingWid) / (this.maxChainLength - this.grapplingWid);
            cr = (var115 < 0.0 ? 0.0 : (var115 > 1.0 ? 1.0 : var115));
        }
        var lastX: Float = 0.0;
        var lastY: Float = 0.0;
        var curve: Float = (1.0 - cast(cr, Float)) * this.maxChainLength * 0.3;
        var partsLength: Int = this.parts.length;
        for (i in 0...partsLength) {
            cur = this.parts[i];
            r = i / (this.parts.length - 1);
            if (this.hand == "right") {
                var147 = r * (this.wx - this.owner.get_handRightX()) + this.owner.get_handRightX() + Math.cos(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var158 = Math.cos(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.posChanged = true;
                cur.x = var147 + var158 * (1.0 - i / this.parts.length);
                var184 = r * (this.wy - this.owner.get_handRightY()) + this.owner.get_handRightY() + Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var196 = Math.sin(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.posChanged = true;
                cur.y = var184 + var196 * (1.0 - i / this.parts.length);
            } else {
                var225 = r * (this.wx - this.owner.get_handLeftX()) + this.owner.get_handLeftX() + Math.cos(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var237 = Math.cos(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.posChanged = true;
                cur.x = var225 + var237 * (1.0 - i / this.parts.length);
                var266 = r * (this.wy - this.owner.get_handLeftY()) + this.owner.get_handLeftY() + Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var278 = Math.sin(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.posChanged = true;
                cur.y = var266 + var278 * (1.0 - i / this.parts.length);
            }
            if (i > 0) {
                curX = cur.x;
                curY = cur.y;
                var299 = Math.sqrt((curX - lastX) * (curX - lastX) + (curY - lastY) * (curY - lastY));
                if (!cur.destroyed && cur.lib != null && cur.groupName != null && cur.frameData != null) {
                    curFrameData = cur.frameData;
                    cur.rawTile.setPosition(curFrameData.x, curFrameData.y);
                    cur.rawTile.setSize(curFrameData.wid, curFrameData.hei);
                    realX2 = curFrameData.realX;
                    realY2 = curFrameData.realY;
                    realWid2 = curFrameData.realWid;
                    realHei2 = curFrameData.realHei;
                    var34 = new h2d.col.IPoint();
                    if (!cur.pivot.isUndefined && !cur.pivot.usingFactor) {
                        var34.x = -Std.int(cur.pivot.coordX + realX2);
                        var34.y = -Std.int(cur.pivot.coordY + realY2);
                    } else {
                        if (!cur.pivot.isUndefined && cur.pivot.usingFactor) {
                            var34.x = -Std.int(realWid2 * cur.pivot.centerFactorX + realX2);
                            var34.y = -Std.int(realHei2 * cur.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    rawTileWidth = cur.rawTile.width;
                    rawTileHeight = cur.rawTile.height;
                    var34 = new h2d.col.IPoint();
                    if (!cur.pivot.isUndefined && !cur.pivot.usingFactor) {
                        var34.x = -Std.int(cur.pivot.coordX);
                        var34.y = -Std.int(cur.pivot.coordY);
                    } else {
                        if (!cur.pivot.isUndefined && cur.pivot.usingFactor) {
                            var34.x = -Std.int(rawTileWidth * cur.pivot.centerFactorX);
                            var34.y = -Std.int(rawTileHeight * cur.pivot.centerFactorY);
                        }
                    }
                }
                cur.rawTile.dx = var34.x;
                cur.rawTile.dy = var34.y;
                var377 = var299 / cur.rawTile.width;
                cur.posChanged = true;
                cur.scaleX = (var377 < 0.75 ? 0.75 : var377);
                var385 = Math.atan2(cur.y - lastY, cur.x - lastX);
                cur.posChanged = true;
                cur.rotation = var385;
            } else {
                cur.posChanged = true;
                cur.rotation = this.ang;
            }
            lastX = cur.x;
            lastY = cur.y;
        }
        if (this.enableOnionTrail && this.cd.fastCheck.exists(633339904)) {
            var cd2: Pkg_libs_Cooldown = this.cd;
            var var398: Float = 0.02 * this.cd.baseFps;
            if (cd2.fastCheck.exists(771751936)) {
                var44 = true;
            } else {
                var405 = Math.ffloor(var398 * 1000.0) / 1000.0;
                var46 = cd2._getCdObject(771751936);
                if (var46 == null || !(var405 < var46.frames) || !false) {
                    if (var405 <= 0.0) {
                        if (var46 != null) {
                            cd2.cdList.remove(var46);
                            var46.frames = 0.0;
                            var46.cb = null;
                            cd2.fastCheck.remove(var46.k);
                        }
                    } else {
                        cd2.fastCheck.set(771751936, true);
                        if (var46 != null) {
                            var46.frames = var405;
                        } else {
                            cd2.cdList.push(new CdInst(771751936, var405));
                        }
                    }
                    if (null != null) {
                        if (var405 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var420 = cd2._getCdObject(771751936);
                            if (var420 == null) {
                                throw 'cannot bind onComplete(${771751936}): cooldown ${771751936} isn\'t running';
                            }
                            var420.cb = null;
                        }
                    }
                }
                var44 = false;
            }
            var433 = !var44;
        } else {
            var433 = false;
        }
        if (var433) {
            var sp: HSprite = null;
            for (o in this.onions) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.grappling.lib, this.grappling.groupName, this.grappling.frame, null);
                spPivot = sp.pivot;
                spPivot.centerFactorX = 1.0;
                spPivot.centerFactorY = 0.5;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                var451 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var451[0] = cast { inner: 16761666 };
                (cast sp.addShader(new GlowKey(cast hl.types.ArrayObj.alloc(var451))) : GlowKey);
                this.owner._level.scroller.addChildAt(sp, Const.DP_ROOM_MAIN);
                this.onions.push(sp);
            }
            var grapplingLib: SpriteLib = this.grappling.lib;
            var grapplingGroupName: String = this.grappling.groupName;
            var grapplingFrame: Int = this.grappling.frame;
            if (grapplingLib != null) {
                if (grapplingLib.pages == null || grapplingLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (grapplingGroupName == null) {
                    sp.groupName = null;
                    sp.group = null;
                    sp.frameData = null;
                }
                if (sp.allocated && sp.lib != null) {
                    sp.lib.removeChild(sp);
                }
                sp.lib = grapplingLib;
                if (sp.allocated) {
                    sp.lib.addChild(sp);
                }
                if (sp.pivot.isUndefined) {
                    spPivot2 = sp.pivot;
                    spPivot2.centerFactorX = sp.lib.defaultCenterX;
                    spPivot2.centerFactorY = sp.lib.defaultCenterY;
                    spPivot2.usingFactor = true;
                    spPivot2.isUndefined = false;
                }
            }
            if (grapplingGroupName != null && grapplingGroupName != sp.groupName) {
                sp.groupName = grapplingGroupName;
            }
            if (!sp.destroyed && sp.lib != null && sp.groupName != null) {
                spLib2 = sp.lib;
                spGroupName = sp.groupName;
                if (spGroupName == null) {
                    var491 = spLib2.currentGroup;
                } else {
                    var491 = spLib2.groups.get(spGroupName);
                }
                sp.group = var491;
                spLib = sp.lib;
                spGroupName2 = sp.groupName;
                if (spGroupName2 == null) {
                    var494 = spLib.currentGroup;
                } else {
                    var494 = spLib.groups.get(spGroupName2);
                }
                if (var494 == null) {
                    var497 = null;
                } else {
                    var497 = var494.frames[grapplingFrame];
                }
                sp.frameData = var497;
                if (sp.frameData == null) {
                    throw 'Unknown frame: ${sp.groupName}($grapplingFrame)';
                }
                if (sp.rawTile == null) {
                    sp.rawTile = sp.lib.pages[sp.frameData.page].clone();
                } else {
                    sp.rawTile.setTexture(sp.lib.pages[sp.frameData.page].innerTex);
                }
                if (sp.lastPage != sp.frameData.page && sp.onPageChange != null) {
                    sp.onPageChange();
                }
                sp.lastPage = sp.frameData.page;
                sp.setFrame(grapplingFrame);
            } else {
                sp.setEmptyTexture();
            }
            sp.posChanged = true;
            var grapplingX: Float = this.grappling.x;
            var wrapperX: Float = this.wrapper.x;
            sp.x = grapplingX + wrapperX;
            sp.posChanged = true;
            var grapplingY: Float = this.grappling.y;
            var wrapperY: Float = this.wrapper.y;
            sp.y = grapplingY + wrapperY;
            sp.posChanged = true;
            sp.scaleX = this.grappling.scaleX;
            sp.posChanged = true;
            sp.scaleY = this.grappling.scaleY;
            sp.alpha = 0.5;
            sp.posChanged = true;
            sp.rotation = this.grappling.rotation;
        }
        for (o1 in this.onions) {
            o1.alpha -= 0.03 * this.tmod;
            if (o1.alpha < 0.0) {
                o1.alpha = 0.0;
            }
        }
    }

    public function collisionCheck(x: Float, y: Float): Void {
        var owner2: en.mob.AmazonSurvival;
        var var19: Float;
        var var65: Float;
        var var72: Float;
        var var85: Float;
        var var27: Bool;
        var var102: Float;
        var var112: Float;
        var var120: Float;
        var eCd: tool.Cooldown;
        var var143: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: Pkg_libs_Cooldown;
        var cd3: Pkg_libs_Cooldown;
        var var184: Float;
        var var187: CdInst;
        var var206: CdInst;
        var var234: Float;
        var var244: Float;
        for (e in this.targetGetter()) {
            if (e.canBeHitBy(this.owner) && !e.cd.fastCheck.exists(-1690304512) && e._team != this.owner._team) {
                if (e.affects[3].length <= 0) {
                    owner2 = this.owner;
                    if (e == null) {
                        var19 = 99999.0;
                    } else {
                        if (e == null) {
                            var65 = 99999.0;
                        } else {
                            var72 = owner2.cx + owner2.xr - (e.cx + e.xr);
                            var85 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var65 = var72 * var72 + var85 * var85;
                        }
                        var19 = Math.sqrt(var65);
                    }
                    var27 = var19 >= Std.int(this.maxChainLength / 24.0) + 10;
                } else {
                    var27 = true;
                }
            } else {
                var27 = true;
            }
            if (var27) {
                continue;
            }
            var102 = (e.cx + e.xr) * 24.0;
            var112 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var120 = Math.sqrt((var102 - x) * (var102 - x) + (var112 - y) * (var112 - y));
            if (this.hookRadius + e.radius >= var120) {
                tool.atk.AttackUtils.hit(this.atkData, e);
                this.oscil = 1.0;
                if (e.affects[6].length <= 0 && this.atkData.isSuccess()) {
                    eCd = e.cd;
                    var143 = Math.ffloor(0.5 * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(-1690304512);
                    if (get2 == null || !(var143 < get2.frames) || !false) {
                        if (var143 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                eCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                eCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var143;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1690304512, var143);
                                eCd.fastCheck.set(-1690304512, cdInst);
                                eCd.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), x, y, null, null, null);
                    cd2 = this.cd;
                    for (var46 in cd2.cdList) {
                        if (var46.k == 633339904) {
                            cd2.cdList.remove(var46);
                            var46.frames = 0.0;
                            var46.cb = null;
                            cd2.fastCheck.remove(var46.k);
                            break;
                        }
                    }
                    cd3 = this.cd;
                    var184 = Math.ffloor(0.06 * this.cd.baseFps * 1000.0) / 1000.0;
                    var187 = cd3._getCdObject(637534208);
                    if (var187 == null || !(var184 < var187.frames) || !false) {
                        if (var184 <= 0.0) {
                            if (var187 != null) {
                                cd3.cdList.remove(var187);
                                var187.frames = 0.0;
                                var187.cb = null;
                                cd3.fastCheck.remove(var187.k);
                            }
                        } else {
                            cd3.fastCheck.set(637534208, true);
                            if (var187 != null) {
                                var187.frames = var184;
                            } else {
                                cd3.cdList.push(new CdInst(637534208, var184));
                            }
                        }
                        if (null != null) {
                            if (var184 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var206 = cd3._getCdObject(637534208);
                                if (var206 == null) {
                                    throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                                }
                                var206.cb = null;
                            }
                        }
                    }
                    this.wx = this.lastWx;
                    this.wy = this.lastWy;
                }
                break;
            }
        }
        for (entity in this.owner._level.listCurrentQuadElements) {
            var234 = (entity.cx + entity.xr) * 24.0;
            var244 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
            if (Math.sqrt((x - var234) * (x - var234) + (y - var244) * (y - var244)) < 24.0) {
                tool.atk.AttackUtils.hit(this.atkData, entity);
            }
        }
        if (this.lastCheck == null) {
            this.lastCheck = new tool.FPoint(x, y);
        } else {
            var lastCheck2: tool.FPoint = this.lastCheck;
            lastCheck2.x = x;
            lastCheck2.y = y;
        }
    }

    public override function update(): Void {
        var lastCheck2: tool.FPoint;
        var wx2: Float;
        var wy2: Float;
        var x2: Float;
        var y2: Float;
        var var23: Bool;
        var shootX: Float;
        var shootY: Float;
        var wx3: Float;
        var wy3: Float;
        var var28: Bool;
        var nextCheckDiff: tool.FPoint;
        var lastCheck3: tool.FPoint;
        var wx4: Float;
        var wy4: Float;
        var x3: Float;
        var shootX2: Float;
        var shootY2: Float;
        var wx5: Float;
        var map2: LevelMap;
        var var173: Int;
        var var177: Int;
        var var36: Bool;
        var var246: Bool;
        var map3: LevelMap;
        var var256: Int;
        var var260: Int;
        var var335: Bool;
        var var336: Bool;
        var cd2: Pkg_libs_Cooldown;
        var var366: Float;
        var var52: CdInst;
        var var387: CdInst;
        var cd3: Pkg_libs_Cooldown;
        var var419: Float;
        var var422: CdInst;
        var var443: CdInst;
        var cd4: Pkg_libs_Cooldown;
        var owner3: en.mob.AmazonSurvival;
        var wx6: Float;
        var wy5: Float;
        var var487: Float;
        var var497: Float;
        var var508: Bool;
        var cd5: Pkg_libs_Cooldown;
        var var513: Float;
        var var517: Bool;
        var var523: Float;
        var var526: CdInst;
        var var547: CdInst;
        var angBack: Float;
        var var606: Float;
        var var611: Float;
        var wx7: Float;
        var wy6: Float;
        var var622: Float;
        var var639: Null<Float>;
        super.update();
        if (this.isBack) {
            if (this.hand == "right") {
                this.wx = this.owner.get_handRightX();
                this.wy = this.owner.get_handRightY();
            } else {
                this.wx = this.owner.get_handLeftX();
                this.wy = this.owner.get_handLeftY();
            }
            this.grappling.set_visible(false);
            for (p in this.parts) {
                p.set_visible(false);
            }
            return;
        }
        var owner2: en.mob.AmazonSurvival = this.owner;
        if (owner2.life > 0 && !owner2.destroyed) {
            if (this.cd.fastCheck.exists(633339904)) {
                this.dx *= Math.pow(1.1, this.tmod);
                this.dy *= Math.pow(1.1, this.tmod);
                this.lastWx = this.wx;
                this.lastWy = this.wy;
                this.wx += this.dx * this.tmod;
                this.wy += this.dy * this.tmod;
                if (this.lastCheck != null) {
                    lastCheck2 = this.lastCheck;
                    wx2 = this.wx;
                    wy2 = this.wy;
                    x2 = lastCheck2.x;
                    y2 = lastCheck2.y;
                    var23 = Math.sqrt((x2 - wx2) * (x2 - wx2) + (y2 - wy2) * (y2 - wy2)) >= this.checkCollDist;
                } else {
                    var23 = true;
                }
                if (!var23) {
                    shootX = this.owner.get_shootX();
                    shootY = this.owner.get_shootY();
                    wx3 = this.wx;
                    wy3 = this.wy;
                    var28 = Math.sqrt((shootX - wx3) * (shootX - wx3) + (shootY - wy3) * (shootY - wy3)) >= this.maxChainLength;
                } else {
                    var28 = true;
                }
                if (var28) {
                    if (this.lastCheck == null) {
                        this.lastCheck = new tool.FPoint(this.lastWx, this.lastWy);
                    }
                    while (true) {
                        nextCheckDiff = new tool.FPoint(this.wx - this.lastCheck.x, this.wy - this.lastCheck.y);
                        nextCheckDiff.normalize();
                        nextCheckDiff.scale(this.checkCollDist);
                        this.collisionCheck(this.lastCheck.x + nextCheckDiff.x, this.lastCheck.y + nextCheckDiff.y);
                        lastCheck3 = this.lastCheck;
                        wx4 = this.wx;
                        wy4 = this.wy;
                        x3 = lastCheck3.x;
                        if (!(Math.sqrt((x3 - wx4) * (x3 - wx4) + (lastCheck3.y - wy4) * (lastCheck3.y - wy4)) >= this.checkCollDist)) {
                            break;
                        }
                    }
                }
                shootX2 = this.owner.get_shootX();
                shootY2 = this.owner.get_shootY();
                wx5 = this.wx;
                if (!(Math.sqrt((shootX2 - wx5) * (shootX2 - wx5) + (shootY2 - this.wy) * (shootY2 - this.wy)) >= this.maxChainLength)) {
                    map2 = this.owner._level.map;
                    var173 = Std.int(this.wx / 24.0);
                    var177 = Std.int(this.wy / 24.0);
                    if (var173 >= 0 && var173 < map2.wid && var177 >= 0 && var177 < map2.hei) {
                        if (var173 < 0 || var173 >= map2.wid || var177 < 0 || var177 >= map2.hei || map2.collisions[var173 + var177 * map2.wid] & 225 == 1) {
                            if (var173 >= 0 && var173 < map2.wid && var177 >= 0 && var177 < map2.hei) {
                                if (map2.collisions[var173 + var177 * map2.wid] & 8 != 0) {
                                    if (var173 < 0 || var173 >= map2.wid || var177 + 1 < 0 || var177 + 1 >= map2.hei || map2.collisions[var173 + (var177 + 1) * map2.wid] & 1 != 0) {
                                        var36 = var173 >= 0 && var173 < map2.wid && var177 - 1 >= 0 && var177 - 1 < map2.hei && map2.collisions[var173 + (var177 - 1) * map2.wid] & 512 != 0;
                                    } else {
                                        var36 = true;
                                    }
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = false;
                            }
                            var246 = !var36;
                        } else {
                            var246 = false;
                        }
                    } else {
                        var246 = false;
                    }
                } else {
                    var246 = true;
                }
                if (var246) {
                    map3 = this.owner._level.map;
                    var256 = Std.int(this.wx / 24.0);
                    var260 = Std.int(this.wy / 24.0);
                    if (var256 >= 0 && var256 < map3.wid && var260 >= 0 && var260 < map3.hei) {
                        if (var256 < 0 || var256 >= map3.wid || var260 < 0 || var260 >= map3.hei || map3.collisions[var256 + var260 * map3.wid] & 225 == 1) {
                            if (var256 >= 0 && var256 < map3.wid && var260 >= 0 && var260 < map3.hei) {
                                if (map3.collisions[var256 + var260 * map3.wid] & 8 != 0) {
                                    if (var256 < 0 || var256 >= map3.wid || var260 + 1 < 0 || var260 + 1 >= map3.hei || map3.collisions[var256 + (var260 + 1) * map3.wid] & 1 != 0) {
                                        var335 = var256 >= 0 && var256 < map3.wid && var260 - 1 >= 0 && var260 - 1 < map3.hei && map3.collisions[var256 + (var260 - 1) * map3.wid] & 512 != 0;
                                    } else {
                                        var335 = true;
                                    }
                                } else {
                                    var335 = false;
                                }
                            } else {
                                var335 = false;
                            }
                            var336 = !var335;
                        } else {
                            var336 = false;
                        }
                    } else {
                        var336 = false;
                    }
                    if (var336) {
                        this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this.wx, this.wy, 0.75, null, null);
                        this.oscil = 1.0;
                        this.wx = (this.lastWx + this.wx) / 2.0;
                        this.wy = (this.lastWy + this.wy) / 2.0;
                        this.owner._level.fx.hookedMultSurvival(this, false);
                        cd2 = this.cd;
                        var366 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                        var52 = cd2._getCdObject(637534208);
                        if (var52 == null || !(var366 < var52.frames) || !false) {
                            if (var366 <= 0.0) {
                                if (var52 != null) {
                                    cd2.cdList.remove(var52);
                                    var52.frames = 0.0;
                                    var52.cb = null;
                                    cd2.fastCheck.remove(var52.k);
                                }
                            } else {
                                cd2.fastCheck.set(637534208, true);
                                if (var52 != null) {
                                    var52.frames = var366;
                                } else {
                                    cd2.cdList.push(new CdInst(637534208, var366));
                                }
                            }
                            if (null != null) {
                                if (var366 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var387 = cd2._getCdObject(637534208);
                                    if (var387 == null) {
                                        throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                                    }
                                    var387.cb = null;
                                }
                            }
                        }
                        if (this.atkType == en.mob.BallAtkType.Top) {
                            this.owner.pullBack(this.atkType);
                        }
                    } else {
                        this.oscil = 0.6;
                        this.onReachNothing();
                        this.owner._level.fx.hookTensionSurvival(this);
                        cd3 = this.cd;
                        var419 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                        var422 = cd3._getCdObject(637534208);
                        if (var422 == null || !(var419 < var422.frames) || !false) {
                            if (var419 <= 0.0) {
                                if (var422 != null) {
                                    cd3.cdList.remove(var422);
                                    var422.frames = 0.0;
                                    var422.cb = null;
                                    cd3.fastCheck.remove(var422.k);
                                }
                            } else {
                                cd3.fastCheck.set(637534208, true);
                                if (var422 != null) {
                                    var422.frames = var419;
                                } else {
                                    cd3.cdList.push(new CdInst(637534208, var419));
                                }
                            }
                            if (null != null) {
                                if (var419 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var443 = cd3._getCdObject(637534208);
                                    if (var443 == null) {
                                        throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                                    }
                                    var443.cb = null;
                                }
                            }
                        }
                    }
                    cd4 = this.cd;
                    for (var464 in cd4.cdList) {
                        if (var464.k == 633339904) {
                            cd4.cdList.remove(var464);
                            var464.frames = 0.0;
                            var464.cb = null;
                            cd4.fastCheck.remove(var464.k);
                            break;
                        }
                    }
                }
            } else {
                if (!this.cd.fastCheck.exists(637534208)) {
                    owner3 = this.owner;
                    wx6 = this.wx;
                    wy5 = this.wy;
                    var487 = (owner3.cx + owner3.xr) * 24.0;
                    var497 = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
                    var508 = Math.sqrt((var487 - wx6) * (var487 - wx6) + (var497 - wy5) * (var497 - wy5)) > this.grapplingWid;
                } else {
                    var508 = false;
                }
                if (var508) {
                    cd5 = this.cd;
                    var513 = 99999.0 * this.cd.baseFps;
                    if (cd5.fastCheck.exists(666894336)) {
                        var517 = true;
                    } else {
                        var523 = Math.ffloor(var513 * 1000.0) / 1000.0;
                        var526 = cd5._getCdObject(666894336);
                        if (var526 == null || !(var523 < var526.frames) || !false) {
                            if (var523 <= 0.0) {
                                if (var526 != null) {
                                    cd5.cdList.remove(var526);
                                    var526.frames = 0.0;
                                    var526.cb = null;
                                    cd5.fastCheck.remove(var526.k);
                                }
                            } else {
                                cd5.fastCheck.set(666894336, true);
                                if (var526 != null) {
                                    var526.frames = var523;
                                } else {
                                    cd5.cdList.push(new CdInst(666894336, var523));
                                }
                            }
                            if (null != null) {
                                if (var523 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var547 = cd5._getCdObject(666894336);
                                    if (var547 == null) {
                                        throw 'cannot bind onComplete(${666894336}): cooldown ${666894336} isn\'t running';
                                    }
                                    var547.cb = null;
                                }
                            }
                        }
                        var517 = false;
                    }
                    if (!var517) {
                        if (this.atkType != en.mob.BallAtkType.Top) {
                            this.owner.pullBack(this.atkType);
                        }
                        this.retract();
                    }
                    if (this.hand == "right") {
                        angBack = Math.atan2(this.owner.get_handRightY() - this.wy, this.owner.get_handRightX() - this.wx);
                    } else {
                        angBack = Math.atan2(this.owner.get_handLeftY() - this.wy, this.owner.get_handLeftX() - this.wx);
                    }
                    this.dx = 50.0 * Math.cos(angBack);
                    this.dy = 50.0 * Math.sin(angBack);
                    this.wx += this.dx * this.tmod;
                    this.wy += this.dy * this.tmod;
                    if (this.hand == "right") {
                        var606 = this.owner.get_handRightX();
                    } else {
                        var606 = this.owner.get_handLeftX();
                    }
                    if (this.hand == "right") {
                        var611 = this.owner.get_handRightY();
                    } else {
                        var611 = this.owner.get_handLeftY();
                    }
                    wx7 = this.wx;
                    wy6 = this.wy;
                    var622 = Math.sqrt((var606 - wx7) * (var606 - wx7) + (var611 - wy6) * (var611 - wy6));
                    if (this.grapplingWid * 4 >= var622) {
                        this.isBack = true;
                        this.onRetractComplete();
                    }
                }
            }
        } else {
            this.destroyed = true;
            return;
        }
        if (this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904)) {
            var639 = cast 1;
        } else {
            var639 = null;
        }
        this.tensionOverride = var639;
    }

    public function set_visible(v: Bool): Bool {
        if (v != this.visible) {
            this.visible = v;
            this.onVisibleChanged();
        }
        return v;
    }

    public function onVisibleChanged(): Void {
        if (this.wrapper != null) {
            this.wrapper.set_visible(this.visible);
        }
        if (this.grappling != null) {
            this.grappling.set_visible(this.visible);
        }
        for (part in this.parts) {
            part.set_visible(this.visible);
        }
    }

}
