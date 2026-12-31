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
    public var wrapper: h2d.Object;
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
    public var targetGetter: (Void -> Array<Entity>);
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

    public function new(e: en.mob.AmazonSurvival, k: String, idProjectile: String, len: Float, targetGetter: (Void -> Array<Entity>), _hand: String) {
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
        this.wrapper = new h2d.Object(null);
        this.owner._level.scroller.addChildAt(this.wrapper, Const.DP_FOREGROUND);
        var d: Float = this.maxChainLength - this.grapplingWid;
        while (d > 0.0) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rnd: Int->Int = null;
            var par: h2d.Object = null;
            var frame: Int = 0;
            if (k == null || frame < 0 || !assetsGameElements.groups.exists(k) || (assetsGameElements.groups.get(k) : LibGroup).frames.length <= frame) {
                throw "Unknown group " + k;
            }
            var currentGroup: LibGroup = (k == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(k));
            var n: Null<Int> = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
            var smooth: Null<Bool> = null;
            if (n == null) {
                n = 0;
            }
            var e1: HSprite = new HSprite(assetsGameElements, k, n);
            if (par != null) {
                par.addChild(e1);
            }
            var e1Pivot: SpritePivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (smooth != null) {
                e1.smooth = smooth;
            }
            this.owner._level.scroller.addChildAt(e1, Const.DP_ROOM_FRONT_HERO);
            var e1Pivot2: SpritePivot = e1.pivot;
            e1Pivot2.centerFactorX = 1.0;
            e1Pivot2.centerFactorY = 0.5;
            e1Pivot2.usingFactor = true;
            e1Pivot2.isUndefined = false;
            this.parts.push(e1);
            var iPoint: h2d.col.IPoint;
            if (!e1.destroyed && e1.lib != null && e1.groupName != null && e1.frameData != null) {
                var e1FrameData: FrameData = e1.frameData;
                e1.rawTile.setPosition(e1FrameData.x, e1FrameData.y);
                e1.rawTile.setSize(e1FrameData.wid, e1FrameData.hei);
                var realX2: Float = e1FrameData.realX;
                var realY2: Float = e1FrameData.realY;
                var realWid: Float = e1FrameData.realWid;
                var realHei: Float = e1FrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var owner3284 = e1.pivot;
                if (!owner3284.isUndefined && !owner3284.usingFactor) {
                    iPoint.x = -Std.int(e1.pivot.coordX + realX2);
                    iPoint.y = -Std.int(e1.pivot.coordY + realY2);
                } else {
                    var owner3631 = e1.pivot;
                    if (!owner3631.isUndefined && owner3631.usingFactor) {
                        iPoint.x = -Std.int(realWid * e1.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * e1.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = e1.rawTile.width;
                var rawTileHeight: Float = e1.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var piv1 = e1.pivot;
                if (!piv1.isUndefined && !piv1.usingFactor) {
                    iPoint.x = -Std.int(e1.pivot.coordX);
                    iPoint.y = -Std.int(e1.pivot.coordY);
                } else {
                    var piv2 = e1.pivot;
                    if (!piv2.isUndefined && piv2.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * e1.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * e1.pivot.centerFactorY);
                    }
                }
            }
            e1.rawTile.dx = iPoint.x;
            e1.rawTile.dy = iPoint.y;
            d -= e1.rawTile.width;
        }
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var __dcNs: Null<Bool> = null;
        var wrapper: h2d.Object = this.wrapper;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, idProjectile, n2);
        if (wrapper != null) {
            wrapper.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.grappling = hSprite;
        var glowShader: GlowKey = (cast this.grappling.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.grappling.addShader(glowShader) : GlowKey);
        }
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 16761666 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        glowShader.setGlowDatas(colorsData);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var wrapper: h2d.Object = this.wrapper;
        if (wrapper != null && wrapper.parent != null) {
            wrapper.parent.removeChild(wrapper);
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
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_hookpull.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner3: en.mob.AmazonSurvival = this.owner;
        var owner2: en.mob.AmazonSurvival = this.owner;
        var e: Event = lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
        e.holdWhile(this.isRetracting, false, 0.1, null);
        this.onRetractStart();
    }

    public function launch(a: tool.atk.AttackData, ang: Float = 0.0, _atkType: en.mob.BallAtkType): Void {
        this.ang = ang;
        this.atkData = a;
        a.addTag(14);
        a.addTag(10);
        this.atkType = _atkType;
        this.lastCheck = null;
        var cd2: Pkg_libs_Cooldown = this.cd;
        for (item in cd2.cdList) {
            if (item.k == 666894336) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
                break;
            }
        }
        this.isBack = false;
        var handLeftX: Float;
        if (this.hand == "left") {
            handLeftX = this.owner.get_handLeftX();
            handLeftX += Math.cos(ang) * this.grapplingWid * 0.5;
            this.wx = handLeftX;
            handLeftX = this.owner.get_handLeftY();
            handLeftX += Math.sin(ang) * this.grapplingWid * 0.5;
            this.wy = handLeftX;
        } else {
            handLeftX = this.owner.get_handRightX();
            handLeftX += Math.cos(ang) * this.grapplingWid * 0.5;
            this.wx = handLeftX;
            handLeftX = this.owner.get_handRightY();
            handLeftX += Math.sin(ang) * this.grapplingWid * 0.5;
            this.wy = handLeftX;
        }
        handLeftX = 15.0 * Math.cos(ang);
        handLeftX *= this.owner.dir;
        this.dx = handLeftX;
        this.dy = 15.0 * Math.sin(ang);
        this.enableOnionTrail = true;
        var cd3: Pkg_libs_Cooldown = this.cd;
        for (item2 in cd3.cdList) {
            if (item2.k == 620756992) {
                cd3.cdList.remove(item2);
                item2.frames = 0.0;
                item2.cb = null;
                cd3.fastCheck.remove(item2.k);
                break;
            }
        }
        var cd4: Pkg_libs_Cooldown = this.cd;
        for (item3 in cd4.cdList) {
            if (item3.k == 624951296) {
                cd4.cdList.remove(item3);
                item3.frames = 0.0;
                item3.cb = null;
                cd4.fastCheck.remove(item3.k);
                break;
            }
        }
        var cd5: Pkg_libs_Cooldown = this.cd;
        for (item4 in cd5.cdList) {
            if (item4.k == 629145600) {
                cd5.cdList.remove(item4);
                item4.frames = 0.0;
                item4.cb = null;
                cd5.fastCheck.remove(item4.k);
                break;
            }
        }
        var cd6: Pkg_libs_Cooldown = this.cd;
        cd6._setCd(633339904, 0.5 * this.cd.baseFps, false, null);
        var cd7: Pkg_libs_Cooldown = this.cd;
        var cd8: Pkg_libs_Cooldown = this.cd;
        var getCdObject: CdInst = this.cd._getCdObject(633339904);
        if (getCdObject == null) {
            handLeftX = 0.0;
        } else {
            handLeftX = getCdObject.frames;
        }
        handLeftX /= this.cd.baseFps;
        handLeftX += 0.2;
        handLeftX *= cd8.baseFps;
        cd7._setCd(637534208, handLeftX, false, null);
        this.grappling.set_visible(true);
        for (p in this.parts) {
            p.set_visible(true);
        }
        if (this.audible) {
            var lAudio: LevelAudio = this.owner._level.lAudio;
            var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_hookshot.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var owner3: en.mob.AmazonSurvival = this.owner;
            var owner2: en.mob.AmazonSurvival = this.owner;
            var e: Event = lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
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
        super.postUpdate();
        if (this.owner == null || this.owner.isOutOfGame) {
            return;
        }
        this.oscil *= Math.pow(0.9, this.tmod);
        var grappling2: HSprite = this.grappling;
        grappling2.x = this.wx;
        grappling2.y = this.wy;
        var grappling3: HSprite = this.grappling;
        grappling3.scaleY = (this.dx > 0.0 ? 1.0 : -1.0);
        if (!this.cd.fastCheck.exists(637534208)) {
            if (this.hand == "right") {
                var grappling4: HSprite;
                grappling4 = this.grappling;
                var rotation: Float;
                rotation = Math.atan2(this.wy - this.owner.get_handRightY(), this.wx - this.owner.get_handRightX());
                grappling4.rotation = rotation;
            } else {
                var grappling5: HSprite;
                grappling5 = this.grappling;
                var rotation2: Float;
                rotation2 = Math.atan2(this.wy - this.owner.get_handLeftY(), this.wx - this.owner.get_handLeftX());
                grappling5.rotation = rotation2;
            }
        }
        var cr: Null<Float> = this.tensionOverride != null ? this.tensionOverride : ({
            var value: Float = (this.maxChainLength * this.ratio - this.grapplingWid) / (this.maxChainLength - this.grapplingWid);
            (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value) : Float);
        });
        var lastX: Float = 0.0;
        var lastY: Float = 0.0;
        var curve: Float = (1.0 - cast(cr, Float)) * this.maxChainLength * 0.3;
        for (i in 0...this.parts.length) {
            var cur: HSprite;
            cur = this.parts[i];
            var r: Float;
            r = i / (this.parts.length - 1);
            if (this.hand == "right") {
                var value2: Float;
                value2 = r * (this.wx - this.owner.get_handRightX()) + this.owner.get_handRightX() + Math.cos(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var value3: Float;
                value3 = Math.cos(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.x = value2 + value3 * (1.0 - i / this.parts.length);
                var value4: Float;
                value4 = r * (this.wy - this.owner.get_handRightY()) + this.owner.get_handRightY() + Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var value5: Float;
                value5 = Math.sin(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.y = value4 + value5 * (1.0 - i / this.parts.length);
            } else {
                var value6: Float;
                value6 = r * (this.wx - this.owner.get_handLeftX()) + this.owner.get_handLeftX() + Math.cos(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var value7: Float;
                value7 = Math.cos(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.x = value6 + value7 * (1.0 - i / this.parts.length);
                var value8: Float;
                value8 = r * (this.wy - this.owner.get_handLeftY()) + this.owner.get_handLeftY() + Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var value9: Float;
                value9 = Math.sin(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.y = value8 + value9 * (1.0 - i / this.parts.length);
            }
            if (i > 0) {
                var curX: Float;
                curX = cur.x;
                var curY: Float;
                curY = cur.y;
                var value10: Float;
                value10 = Math.sqrt((curX - lastX) * (curX - lastX) + (curY - lastY) * (curY - lastY));
                var iPoint: h2d.col.IPoint;
                if (!cur.destroyed && cur.lib != null && cur.groupName != null && cur.frameData != null) {
                    var curFrameData: FrameData;
                    curFrameData = cur.frameData;
                    cur.rawTile.setPosition(curFrameData.x, curFrameData.y);
                    cur.rawTile.setSize(curFrameData.wid, curFrameData.hei);
                    var realX2: Float;
                    realX2 = curFrameData.realX;
                    var realY2: Float;
                    realY2 = curFrameData.realY;
                    var realWid: Float;
                    realWid = curFrameData.realWid;
                    var realHei: Float;
                    realHei = curFrameData.realHei;
                    iPoint = new h2d.col.IPoint();
                    var checkedPivot = cur.pivot;
                    if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                        iPoint.x = -Std.int(cur.pivot.coordX + realX2);
                        iPoint.y = -Std.int(cur.pivot.coordY + realY2);
                    } else {
                        var checkedPivot2 = cur.pivot;
                        if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                            iPoint.x = -Std.int(realWid * cur.pivot.centerFactorX + realX2);
                            iPoint.y = -Std.int(realHei * cur.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = cur.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = cur.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var checkedPivot3 = cur.pivot;
                    if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                        iPoint.x = -Std.int(cur.pivot.coordX);
                        iPoint.y = -Std.int(cur.pivot.coordY);
                    } else {
                        var checkedPivot4 = cur.pivot;
                        if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                            iPoint.x = -Std.int(rawTileWidth * cur.pivot.centerFactorX);
                            iPoint.y = -Std.int(rawTileHeight * cur.pivot.centerFactorY);
                        }
                    }
                }
                cur.rawTile.dx = iPoint.x;
                cur.rawTile.dy = iPoint.y;
                var value11: Float;
                value11 = value10 / cur.rawTile.width;
                cur.scaleX = (value11 < 0.75 ? 0.75 : value11);
                var rotation3: Float;
                rotation3 = Math.atan2(cur.y - lastY, cur.x - lastX);
                cur.rotation = rotation3;
            } else {
                cur.rotation = this.ang;
            }
            lastX = cur.x;
            lastY = cur.y;
        }
        var flag: Bool;
        if (this.enableOnionTrail && this.cd.fastCheck.exists(633339904)) {
            var cd2: Pkg_libs_Cooldown = this.cd;
            var value12: Float = 0.02 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(771751936)) {
                flag2 = true;
            } else {
                cd2._setCd(771751936, value12, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var sp: HSprite = null;
            for (o in this.onions) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.grappling.lib, this.grappling.groupName, this.grappling.frame);
                var spPivot: SpritePivot;
                spPivot = sp.pivot;
                spPivot.centerFactorX = 1.0;
                spPivot.centerFactorY = 0.5;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                nativeArray = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray[0] = cast { inner: 16761666 };
                (cast sp.addShader(new GlowKey(cast hl.types.ArrayObj.alloc(nativeArray))) : GlowKey);
                this.owner._level.scroller.addChildAt(sp, Const.DP_ROOM_MAIN);
                this.onions.push(sp);
            }
            var grapplingLib: SpriteLib = this.grappling.lib;
            var grapplingGroupName: String = this.grappling.groupName;
            var grapplingFrame: Int = this.grappling.frame;
                        sp.set(grapplingLib, grapplingGroupName, grapplingFrame);
            sp.x = this.grappling.x + this.wrapper.x;
            sp.y = this.grappling.y + this.wrapper.y;
            sp.scaleX = this.grappling.scaleX;
            sp.scaleY = this.grappling.scaleY;
            sp.alpha = 0.5;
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
        for (e in this.targetGetter()) {
            var flag: Bool;
            if (e.canBeHitBy(this.owner) && !e.cd.fastCheck.exists(-1690304512) && e._team != this.owner._team) {
                if (e.affects[3].length <= 0) {
                    var owner: en.mob.AmazonSurvival;
                    owner = this.owner;
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            var value3: Float;
                            value3 = owner.cx + owner.xr - (e.cx + e.xr);
                            var value4: Float;
                            value4 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value >= Std.int(this.maxChainLength / 24.0) + 10;
                } else {
                    flag = true;
                }
            } else {
                flag = true;
            }
            if (flag) {
                continue;
            }
            var value5: Float;
            value5 = (e.cx + e.xr) * 24.0;
            var value6: Float;
            value6 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var value7: Float;
            value7 = Math.sqrt((value5 - x) * (value5 - x) + (value6 - y) * (value6 - y));
            if (this.hookRadius + e.radius >= value7) {
                tool.atk.AttackUtils.hit(this.atkData, e);
                this.oscil = 1.0;
                if (e.affects[6].length <= 0 && this.atkData.isSuccess()) {
                    var eCd: tool.Cooldown;
                    eCd = e.cd;
                    eCd._setF(-1690304512, 0.5 * e.cd.baseFps, false);
                } else {
                    this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), x, y, null, null, null);
                    var cd2: Pkg_libs_Cooldown;
                    cd2 = this.cd;
                    for (item in cd2.cdList) {
                        if (item.k == 633339904) {
                            cd2.cdList.remove(item);
                            item.frames = 0.0;
                            item.cb = null;
                            cd2.fastCheck.remove(item.k);
                            break;
                        }
                    }
                    var cd3: Pkg_libs_Cooldown;
                    cd3 = this.cd;
                    cd3._setCd(637534208, 0.06 * this.cd.baseFps, false, null);
                    this.wx = this.lastWx;
                    this.wy = this.lastWy;
                }
                break;
            }
        }
        for (entity in this.owner._level.listCurrentQuadElements) {
            var value8: Float;
            value8 = (entity.cx + entity.xr) * 24.0;
            var value9: Float;
            value9 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
            if (Math.sqrt((x - value8) * (x - value8) + (y - value9) * (y - value9)) < 24.0) {
                tool.atk.AttackUtils.hit(this.atkData, entity);
            }
        }
        if (this.lastCheck == null) {
            this.lastCheck = new tool.FPoint(x, y);
        } else {
            var lastCheck: tool.FPoint = this.lastCheck;
            lastCheck.x = x;
            lastCheck.y = y;
        }
    }

    public override function update(): Void {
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
                var flag: Bool;
                if (this.lastCheck != null) {
                    var lastCheck2: tool.FPoint;
                    lastCheck2 = this.lastCheck;
                    var wx2: Float;
                    wx2 = this.wx;
                    var wy2: Float;
                    wy2 = this.wy;
                    var x2: Float;
                    x2 = lastCheck2.x;
                    var y2: Float;
                    y2 = lastCheck2.y;
                    flag = Math.sqrt((x2 - wx2) * (x2 - wx2) + (y2 - wy2) * (y2 - wy2)) >= this.checkCollDist;
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (!flag) {
                    var shootX: Float;
                    shootX = this.owner.get_shootX();
                    var shootY: Float;
                    shootY = this.owner.get_shootY();
                    var wx3: Float;
                    wx3 = this.wx;
                    var wy3: Float;
                    wy3 = this.wy;
                    flag2 = Math.sqrt((shootX - wx3) * (shootX - wx3) + (shootY - wy3) * (shootY - wy3)) >= this.maxChainLength;
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    if (this.lastCheck == null) {
                        this.lastCheck = new tool.FPoint(this.lastWx, this.lastWy);
                    }
                    while (true) {
                        var nextCheckDiff: tool.FPoint;
                        nextCheckDiff = new tool.FPoint(this.wx - this.lastCheck.x, this.wy - this.lastCheck.y);
                        nextCheckDiff.normalize();
                        nextCheckDiff.scale(this.checkCollDist);
                        this.collisionCheck(this.lastCheck.x + nextCheckDiff.x, this.lastCheck.y + nextCheckDiff.y);
                        var lastCheck3: tool.FPoint;
                        lastCheck3 = this.lastCheck;
                        var wx4: Float;
                        wx4 = this.wx;
                        var wy4: Float;
                        wy4 = this.wy;
                        var x3: Float;
                        x3 = lastCheck3.x;
                        if (!(Math.sqrt((x3 - wx4) * (x3 - wx4) + (lastCheck3.y - wy4) * (lastCheck3.y - wy4)) >= this.checkCollDist)) {
                            break;
                        }
                    }
                }
                var shootX2: Float;
                shootX2 = this.owner.get_shootX();
                var shootY2: Float;
                shootY2 = this.owner.get_shootY();
                var wx5: Float;
                wx5 = this.wx;
                var flag3: Bool;
                if (!(Math.sqrt((shootX2 - wx5) * (shootX2 - wx5) + (shootY2 - this.wy) * (shootY2 - this.wy)) >= this.maxChainLength)) {
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var n: Int;
                    n = Std.int(this.wx / 24.0);
                    var n2: Int;
                    n2 = Std.int(this.wy / 24.0);
                    if (n >= 0 && n < map2.wid && n2 >= 0 && n2 < map2.hei) {
                        if (map2.hasCollEq(n, n2, 225, 1)) {
                            var flag4: Bool;
                            if (n >= 0 && n < map2.wid && n2 >= 0 && n2 < map2.hei) {
                                if (map2.collisions[n + n2 * map2.wid] & 8 != 0) {
                                    if (map2.hasColl(n, n2 + 1)) {
                                        flag4 = n >= 0 && n < map2.wid && n2 - 1 >= 0 && n2 - 1 < map2.hei && map2.collisions[n + (n2 - 1) * map2.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                            flag3 = !flag4;
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = true;
                }
                if (flag3) {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var n3: Int;
                    n3 = Std.int(this.wx / 24.0);
                    var n4: Int;
                    n4 = Std.int(this.wy / 24.0);
                    var flag5: Bool;
                    if (n3 >= 0 && n3 < map3.wid && n4 >= 0 && n4 < map3.hei) {
                        if (map3.hasCollEq(n3, n4, 225, 1)) {
                            var flag6: Bool;
                            if (n3 >= 0 && n3 < map3.wid && n4 >= 0 && n4 < map3.hei) {
                                if (map3.collisions[n3 + n4 * map3.wid] & 8 != 0) {
                                    if (map3.hasColl(n3, n4 + 1)) {
                                        flag6 = n3 >= 0 && n3 < map3.wid && n4 - 1 >= 0 && n4 - 1 < map3.hei && map3.collisions[n3 + (n4 - 1) * map3.wid] & 512 != 0;
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                            flag5 = !flag6;
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.wx, this.wy, 0.75, null, null);
                        this.oscil = 1.0;
                        this.wx = (this.lastWx + this.wx) / 2.0;
                        this.wy = (this.lastWy + this.wy) / 2.0;
                        this.owner._level.fx.hookedMultSurvival(this, false);
                        var cd2: Pkg_libs_Cooldown;
                        cd2 = this.cd;
                        cd2._setCd(637534208, 0.5 * this.cd.baseFps, false, null);
                        if (this.atkType == en.mob.BallAtkType.Top) {
                            this.owner.pullBack(this.atkType);
                        }
                    } else {
                        this.oscil = 0.6;
                        this.onReachNothing();
                        this.owner._level.fx.hookTensionSurvival(this);
                        var cd3: Pkg_libs_Cooldown;
                        cd3 = this.cd;
                        cd3._setCd(637534208, 0.2 * this.cd.baseFps, false, null);
                    }
                    var cd4: Pkg_libs_Cooldown;
                    cd4 = this.cd;
                    for (item in cd4.cdList) {
                        if (item.k == 633339904) {
                            cd4.cdList.remove(item);
                            item.frames = 0.0;
                            item.cb = null;
                            cd4.fastCheck.remove(item.k);
                            break;
                        }
                    }
                }
            } else {
                var flag7: Bool;
                if (!this.cd.fastCheck.exists(637534208)) {
                    var owner3: en.mob.AmazonSurvival;
                    owner3 = this.owner;
                    var wx6: Float;
                    wx6 = this.wx;
                    var wy5: Float;
                    wy5 = this.wy;
                    var value: Float;
                    value = (owner3.cx + owner3.xr) * 24.0;
                    var value2: Float;
                    value2 = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
                    flag7 = Math.sqrt((value - wx6) * (value - wx6) + (value2 - wy5) * (value2 - wy5)) > this.grapplingWid;
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    var cd5: Pkg_libs_Cooldown;
                    cd5 = this.cd;
                    var value3: Float;
                    value3 = 99999.0 * this.cd.baseFps;
                    var flag8: Bool;
                    if (cd5.fastCheck.exists(666894336)) {
                        flag8 = true;
                    } else {
                        cd5._setCd(666894336, value3, false, null);
                        flag8 = false;
                    }
                    if (!flag8) {
                        if (this.atkType != en.mob.BallAtkType.Top) {
                            this.owner.pullBack(this.atkType);
                        }
                        this.retract();
                    }
                    var angBack: Float;
                    if (this.hand == "right") {
                        angBack = Math.atan2(this.owner.get_handRightY() - this.wy, this.owner.get_handRightX() - this.wx);
                    } else {
                        angBack = Math.atan2(this.owner.get_handLeftY() - this.wy, this.owner.get_handLeftX() - this.wx);
                    }
                    this.dx = 50.0 * Math.cos(angBack);
                    this.dy = 50.0 * Math.sin(angBack);
                    this.wx += this.dx * this.tmod;
                    this.wy += this.dy * this.tmod;
                    var handRightX: Float;
                    if (this.hand == "right") {
                        handRightX = this.owner.get_handRightX();
                    } else {
                        handRightX = this.owner.get_handLeftX();
                    }
                    var handRightY: Float;
                    if (this.hand == "right") {
                        handRightY = this.owner.get_handRightY();
                    } else {
                        handRightY = this.owner.get_handLeftY();
                    }
                    var wx7: Float;
                    wx7 = this.wx;
                    var wy6: Float;
                    wy6 = this.wy;
                    var value4: Float;
                    value4 = Math.sqrt((handRightX - wx7) * (handRightX - wx7) + (handRightY - wy6) * (handRightY - wy6));
                    if (this.grapplingWid * 4 >= value4) {
                        this.isBack = true;
                        this.onRetractComplete();
                    }
                }
            }
        } else {
            this.destroyed = true;
            return;
        }
        var tensionOverride: Null<Float>;
        if (this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904)) {
            tensionOverride = cast 1;
        } else {
            tensionOverride = null;
        }
        this.tensionOverride = tensionOverride;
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
