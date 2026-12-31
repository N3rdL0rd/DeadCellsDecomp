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

class HookChain extends Process {
    public var wrapper: h2d.Object;
    public var owner: Entity;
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
    public var dir: Int;
    public var hooked: Entity;
    public var hookedSomeone: Bool;
    public var item: tool.InventItem;
    public var atkData: tool.atk.AttackData;
    public var targetGetter: (Void -> Array<Entity>);
    public var enableOnionTrail: Bool;
    public var onions: Array<HSprite>;

    public dynamic function onReachNothing(): Void {
    }

    public dynamic function onReachWall(): Void {
    }

    public dynamic function onRetractStart(): Void {
    }

    public dynamic function onRetractComplete(hasHookedSomeone: Bool): Void {
    }

    public dynamic function onHook(e: Entity): Void {
    }

    public dynamic function onBlockedBy(e: Entity): Void {
    }

    public function new(e: Entity, k: String, idProjectile: String, len: Float, targetGetter: (Void -> Array<Entity>)) {
        this.oscil = 0.0;
        this.ratio = 0.0;
        this.audible = true;
        this.visible = true;
        this.grapplingWid = 10;
        super(pr.Game.ME);
        this.targetGetter = targetGetter;
        this.owner = e;
        this.maxChainLength = len;
        this.parts = ([] : Array<HSprite>);
        this.hookedSomeone = false;
        this.hookRadius = 5.0;
        this.enableOnionTrail = false;
        this.onions = ([] : Array<HSprite>);
        this.wrapper = new h2d.Object(null);
        this.owner._level.scroller.addChildAt(this.wrapper, Const.DP_ROOM_BACK);
        var d: Float = this.maxChainLength - this.grapplingWid;
        while (d > 0.0) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rnd: Int->Int = null;
            var wrapper2: h2d.Object = this.wrapper;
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
            if (wrapper2 != null) {
                wrapper2.addChild(e1);
            }
            var e1Pivot: SpritePivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (smooth != null) {
                e1.smooth = smooth;
            }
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
                var owner2932 = e1.pivot;
                if (!owner2932.isUndefined && !owner2932.usingFactor) {
                    iPoint.x = -Std.int(e1.pivot.coordX + realX2);
                    iPoint.y = -Std.int(e1.pivot.coordY + realY2);
                } else {
                    var owner3279 = e1.pivot;
                    if (!owner3279.isUndefined && owner3279.usingFactor) {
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
        var centerFactorX: Null<Float> = cast 1;
        var centerFactorY: Null<Float> = 0.5;
        var __dcNs: Null<Bool> = null;
        var wrapper3: h2d.Object = this.wrapper;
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
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite);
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
    }

    public function colorize(c: Int): Void {
        for (e in this.parts) {
            var eColor: h3d.Vector;
            eColor = e.color;
            var value: Null<Float>;
            value = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n: Int;
            n = Std.int(cast(value, Float) * 255.0) << 24 | c;
            eColor.x = (n >> 16 & 255) / 255.0;
            eColor.y = (n >> 8 & 255) / 255.0;
            eColor.z = (n & 255) / 255.0;
            eColor.w = (n >>> 24) / 255.0;
        }
        var grapplingColor: h3d.Vector = this.grappling.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | c;
        grapplingColor.x = (n2 >> 16 & 255) / 255.0;
        grapplingColor.y = (n2 >> 8 & 255) / 255.0;
        grapplingColor.z = (n2 & 255) / 255.0;
        grapplingColor.w = (n2 >>> 24) / 255.0;
    }

    public override function onDispose(): Void {
        super.onDispose();
        var wrapper: h2d.Object = this.wrapper;
        if (wrapper != null && wrapper.parent != null) {
            wrapper.parent.removeChild(wrapper);
        }
        this.wrapper = null;
        this.item = null;
        this.hooked = null;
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

    public function launch(a: tool.atk.AttackData, dir: Null<Int>): Void {
        this.atkData = a;
        a.addTag(14);
        a.addTag(10);
        if (dir == null) {
            @:bypassAccessor this.dir = (this.owner.dir < 0 ? -1 : 1);
        } else {
            @:bypassAccessor this.dir = (cast(dir, Int) < 0 ? -1 : 1);
        }
        var cd2: Pkg_libs_Cooldown = this.cd;
        for (item in cd2.cdList) {
            if (item.k == 620756992) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
                break;
            }
        }
        var cd3: Pkg_libs_Cooldown = this.cd;
        for (item2 in cd3.cdList) {
            if (item2.k == 624951296) {
                cd3.cdList.remove(item2);
                item2.frames = 0.0;
                item2.cb = null;
                cd3.fastCheck.remove(item2.k);
                break;
            }
        }
        var cd4: Pkg_libs_Cooldown = this.cd;
        for (item3 in cd4.cdList) {
            if (item3.k == 629145600) {
                cd4.cdList.remove(item3);
                item3.frames = 0.0;
                item3.cb = null;
                cd4.fastCheck.remove(item3.k);
                break;
            }
        }
        var cd5: Pkg_libs_Cooldown = this.cd;
        cd5._setCd(633339904, 0.2 * this.cd.baseFps, false, null);
        var cd6: Pkg_libs_Cooldown = this.cd;
        var cd7: Pkg_libs_Cooldown = this.cd;
        var getCdObject: CdInst = this.cd._getCdObject(633339904);
        cd6._setCd(637534208, ((getCdObject == null ? 0.0 : getCdObject.frames) / this.cd.baseFps + 0.2) * cd7.baseFps, false, null);
        if (this.audible) {
            var lAudio: LevelAudio = this.owner._level.lAudio;
            var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_hookshot.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var owner3: Entity = this.owner;
            var owner2: Entity = this.owner;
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
        if (!this.destroyed && !this.cd.fastCheck.exists(633339904)) {
            return !this.cd.fastCheck.exists(637534208);
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.owner != null && !this.owner.isOutOfGame) {
            this.oscil *= Math.pow(0.9, this.tmod);
            if (!this.visible) {
                this.wrapper.set_visible(false);
                return;
            }
            this.wrapper.set_visible(this.ratio > 0.0);
            var wrapper: h2d.Object = this.wrapper;
            var shootX: Float = this.owner.get_shootX();
            var shootY: Float = this.owner.get_shootY();
            wrapper.x = shootX;
            wrapper.y = shootY;
            var grappling2: HSprite = this.grappling;
            grappling2.x = this.dir * (this.maxChainLength * this.ratio);
            var grappling3: HSprite = this.grappling;
            grappling3.scaleX = this.dir;
            var cr: Null<Float> = this.tensionOverride != null ? this.tensionOverride : ({
                var value: Float;
                value = (this.maxChainLength * this.ratio - this.grapplingWid) / (this.maxChainLength - this.grapplingWid);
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
                cur.x = this.dir * (this.maxChainLength * this.ratio - this.grapplingWid) * r;
                var value2: Float;
                value2 = Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var value3: Float;
                value3 = Math.sin(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.y = value2 + value3 * (1.0 - i / this.parts.length);
                var curX: Float;
                curX = cur.x;
                var curY: Float;
                curY = cur.y;
                var value4: Float;
                value4 = Math.sqrt((curX - lastX) * (curX - lastX) + (curY - lastY) * (curY - lastY));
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
                var value5: Float;
                value5 = value4 / cur.rawTile.width;
                cur.scaleX = (value5 < 0.4 ? 0.4 : value5);
                var rotation: Float;
                rotation = Math.atan2(cur.y - lastY, cur.x - lastX);
                cur.rotation = rotation;
                lastX = cur.x;
                lastY = cur.y;
            }
            var flag: Bool;
            if (this.enableOnionTrail && this.cd.fastCheck.exists(633339904)) {
                var cd2: Pkg_libs_Cooldown;
                cd2 = this.cd;
                var value6: Float;
                value6 = 0.02 * this.cd.baseFps;
                var flag2: Bool;
                if (cd2.fastCheck.exists(771751936)) {
                    flag2 = true;
                } else {
                    cd2._setCd(771751936, value6, false, null);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
                var sp: HSprite;
                sp = null;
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
                    this.owner._level.scroller.addChildAt(sp, Const.DP_ROOM_MAIN);
                    this.onions.push(sp);
                }
                var grapplingLib: SpriteLib;
                grapplingLib = this.grappling.lib;
                var grapplingGroupName: String;
                grapplingGroupName = this.grappling.groupName;
                var grapplingFrame: Int;
                grapplingFrame = this.grappling.frame;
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
            return;
        }
    }

    public override function update(): Void {
        super.update();
        this.speedMod = (this.owner.affects[24].length > 0 ? 0.05 : 1.0);
        var owner4: Entity = this.owner;
        if (owner4.life <= 0 || owner4.destroyed) {
            this.destroyed = true;
            return;
        }
        if (this.owner.isUnconscious() || this.owner.affects[23].length > 0) {
            this.hookedSomeone = false;
            this.hooked = null;
        }
        var hasColl: Bool;
        if (this.cd.fastCheck.exists(633339904)) {
            var map2: LevelMap = this.owner._level.map;
            var n: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0);
            var n2: Int = Std.int(this.owner.get_shootY() / 24.0);
            hasColl = map2.hasColl(n, n2);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            var map4: LevelMap = this.owner._level.map;
            var n3: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) - 1;
            var n4: Int = Std.int(this.owner.get_shootY() / 24.0);
            hasColl = map4.hasColl(n3, n4);
            if (!hasColl) {
                var value: Float = (Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) + 0.2) * 24.0 - this.owner.get_shootX();
                this.ratio = (value < 0.0 ? -value : value) / this.maxChainLength;
            } else {
                var map3: LevelMap = this.owner._level.map;
                var n5: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) + 1;
                var n6: Int = Std.int(this.owner.get_shootY() / 24.0);
                if (!(map3.hasColl(n5, n6))) {
                    var value2: Float = (Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) + 0.8) * 24.0 - this.owner.get_shootX();
                    this.ratio = (value2 < 0.0 ? -value2 : value2) / this.maxChainLength;
                }
            }
            if (this.visible) {
                this.owner._level.fx.hooked(this, false);
            }
            if (this.audible) {
                this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio, this.owner.get_shootY(), 0.75, null, null);
            }
            var cd2: Pkg_libs_Cooldown = this.cd;
            for (item in cd2.cdList) {
                if (item.k == 633339904) {
                    cd2.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd2.fastCheck.remove(item.k);
                    break;
                }
            }
            var cd3: Pkg_libs_Cooldown = this.cd;
            cd3._setCd(637534208, 0.4 * this.cd.baseFps, false, null);
            this.onReachWall();
            this.oscil = 1.0;
        }
        var lastGrapX: Float = this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio;
        if (this.cd.fastCheck.exists(633339904)) {
            this.ratio = Pkg_libs_Cooldown.inlineL215(1.0, this.cd, 633339904);
        } else {
            if (!this.cd.fastCheck.exists(637534208)) {
                this.ratio *= 0.8;
            }
        }
        var flag: Bool;
        if (!this.cd.fastCheck.exists(633339904) && this.ratio > 0.0 && this.ratio <= 0.05) {
            var cd4: Pkg_libs_Cooldown = this.cd;
            var value3: Float = 99999.0 * this.cd.baseFps;
            var flag2: Bool;
            if (cd4.fastCheck.exists(629145600)) {
                flag2 = true;
            } else {
                cd4._setCd(629145600, value3, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            this.ratio = 0.0;
            this.onRetractComplete(this.hookedSomeone);
            this.hookedSomeone = false;
        }
        var flag3: Bool;
        if (!this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904)) {
            var cd5: Pkg_libs_Cooldown = this.cd;
            var value3: Float = 99999.0 * this.cd.baseFps;
            var flag4: Bool;
            if (cd5.fastCheck.exists(624951296)) {
                flag4 = true;
            } else {
                cd5._setCd(624951296, value3, false, null);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            if (this.audible) {
                var lAudio: LevelAudio = this.owner._level.lAudio;
                var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_hookpull.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var owner5: Entity = this.owner;
                var owner2: Entity = this.owner;
                var e1: Event = lAudio.playEventAt(loadCache, (owner5.cx + owner5.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
                e1.holdWhile(this.isRetracting, false, 0.1, null);
            }
            this.onRetractStart();
        }
        var flag5: Bool;
        if (this.maxChainLength * this.ratio >= this.maxChainLength * 0.9 && this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904)) {
            var cd6: Pkg_libs_Cooldown = this.cd;
            var value4: Float = 99999.0 * this.cd.baseFps;
            var flag6: Bool;
            if (cd6.fastCheck.exists(620756992)) {
                flag6 = true;
            } else {
                cd6._setCd(620756992, value4, false, null);
                flag6 = false;
            }
            flag5 = !flag6;
        } else {
            flag5 = false;
        }
        if (flag5) {
            if (this.visible) {
                this.owner._level.fx.hookTension(this);
            }
            this.oscil = 0.6;
            this.onReachNothing();
        }
        if (this.cd.fastCheck.exists(633339904)) {
            for (e in this.targetGetter()) {
                var flag7: Bool;
                if (e.canBeHitBy(this.owner) && e._team != this.owner._team && e.affects[3].length <= 0) {
                    var value5: Float = e.cx - this.owner.cx;
                    flag7 = (value5 < 0.0 ? -value5 : value5) >= 15.0;
                } else {
                    flag7 = true;
                }
                var flag8: Bool;
                if (!flag7) {
                    var value6: Float = e.cy - this.owner.cy;
                    flag8 = (value6 < 0.0 ? -value6 : value6) >= 5.0;
                } else {
                    flag8 = true;
                }
                if (flag8) {
                    continue;
                }
                var value7 = this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio;
                var shootY = this.owner.get_shootY();
                var value8 = (e.cx + e.xr) * 24.0;
                var value9 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                var value10: Float = Math.sqrt((value8 - value7) * (value8 - value7) + (value9 - shootY) * (value9 - shootY));
                var flag9: Bool;
                if (!(this.hookRadius + e.radius >= value10)) {
                    var value11 = (e.cx + e.xr) * 24.0 - (this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio);
                    var value12 = (e.cx + e.xr) * 24.0 - lastGrapX;
                    if ((value11 > 0.0 ? 1 : (value11 < 0.0 ? -1 : 0)) != (value12 > 0.0 ? 1 : (value12 < 0.0 ? -1 : 0)) && this.owner.get_shootY() >= (e.cy + e.yr) * 24.0 - e.hei && this.owner.get_shootY() <= (e.cy + e.yr) * 24.0) {
                        flag9 = true;
                    } else {
                        flag9 = false;
                    }
                } else {
                    flag9 = true;
                }
                if (flag9) {
                    var atkData: tool.atk.AttackData = this.atkData;
                    tool.atk.AttackUtils.hit(atkData, e);
                    this.oscil = 1.0;
                    if (e.affects[6].length <= 0 && this.atkData.isSuccess() && this.atkData.hitResult != HitResult.Partial) {
                        var cd7: Pkg_libs_Cooldown = this.cd;
                        for (item2 in cd7.cdList) {
                            if (item2.k == 633339904) {
                                cd7.cdList.remove(item2);
                                item2.frames = 0.0;
                                item2.cb = null;
                                cd7.fastCheck.remove(item2.k);
                                break;
                            }
                        }
                        var cd8: Pkg_libs_Cooldown = this.cd;
                        cd8._setCd(637534208, 0.25 * this.cd.baseFps, false, null);
                        if (this.visible) {
                            var owner12: Entity = this.owner;
                            owner12._level.fx.hooked(this, true);
                        }
                        if (this.audible) {
                            this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio, this.owner.get_shootY(), null, null, null);
                        }
                        e.removeAllAffects(15);
                        this.hooked = e;
                        this.hookedSomeone = true;
                        this.onHook(this.hooked);
                    } else {
                        this.onBlockedBy(e);
                        if (this.audible) {
                            this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio, this.owner.get_shootY(), null, null, null);
                        }
                        var cd10: Pkg_libs_Cooldown = this.cd;
                        for (item3 in cd10.cdList) {
                            if (item3.k == 633339904) {
                                cd10.cdList.remove(item3);
                                item3.frames = 0.0;
                                item3.cb = null;
                                cd10.fastCheck.remove(item3.k);
                                break;
                            }
                        }
                        var cd11: Pkg_libs_Cooldown = this.cd;
                        cd11._setCd(637534208, 0.06 * this.cd.baseFps, false, null);
                    }
                }
            }
        }
        if (this.hooked != null) {
            var hookedMob: en.Mob = (Std.is(this.hooked, en.Mob) ? (cast this.hooked : en.Mob) : null);
            var flag10: Bool;
            if (!(this.ratio <= 0.0)) {
                var owner19: Entity = this.owner;
                var hooked: Entity = this.hooked;
                var value13: Float;
                if (hooked == null) {
                    value13 = 99999.0;
                } else {
                    var value14: Float;
                    if (hooked == null) {
                        value14 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value15: Float = owner19.cx + owner19.xr - (hooked.cx + hooked.xr);
                        var value16: Float = owner19.cy + owner19.yr - rpHalf * owner19.hei - (hooked.cy + hooked.yr - rpHalf * hooked.hei);
                        value14 = value15 * value15 + value16 * value16;
                    }
                    value13 = Math.sqrt(value14);
                }
                flag10 = value13 <= 2.0;
            } else {
                flag10 = true;
            }
            var flag11: Bool;
            if (!flag10) {
                var value17: Float = this.hooked.cy - this.owner.cy;
                flag11 = (value17 < 0.0 ? -value17 : value17) >= 2.0;
            } else {
                flag11 = true;
            }
            if (flag11) {
                this.hooked = null;
            } else {
                if (this.hooked.affects[15].length > 0) {
                    this.hooked = null;
                } else {
                    var map5: LevelMap = this.owner._level.map;
                    var n7: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0);
                    var hookedCy: Int = this.hooked.cy;
                    if ((n7 >= 0 && n7 < map5.wid && hookedCy >= 0 && hookedCy < map5.hei ? map5.collisions[n7 + hookedCy * map5.wid] & 1 != 0 : true) && (hookedMob == null || hookedMob != null && !hookedMob.get_flying())) {
                        this.hooked = null;
                    } else {
                        var flag12: Bool;
                        if (hookedMob != null) {
                            if (hookedMob._infos == null) {
                                hookedMob._infos = Data.mob.byId.get(hookedMob.type);
                            }
                            flag12 = hookedMob._infos.props.cannotBeHooked == true;
                        } else {
                            flag12 = false;
                        }
                        if (flag12) {
                            var x: Float = this.hooked.get_shootX() - this.dir * this.maxChainLength * this.ratio;
                            this.owner.cx = Std.int(x / 24.0);
                            this.owner.xr = (x - this.owner.cx * 24) / 24.0;
                        } else {
                            var cx: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0);
                            this.hooked.cx = cx;
                            var ownerShootX4: Float = this.owner.get_shootX();
                            this.hooked.xr = (ownerShootX4 + this.dir * this.maxChainLength * this.ratio - this.hooked.cx * 24) / 24.0;
                        }
                    }
                }
            }
        }
        var tensionOverride: Null<Float> = (this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904) || this.hooked != null ? cast 1 : null);
        this.tensionOverride = tensionOverride;
    }
}
