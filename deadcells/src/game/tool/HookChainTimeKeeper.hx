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

class HookChainTimeKeeper extends Process {
    public var wrapper: h2d.Object;
    public var owner: en.Mob;
    public var parts: Array<HSprite>;
    public var grappling: HSprite;
    public var grapplingWid: Int;
    public var hookRadius: Float;
    public var maxChainLength: Float;
    public var oscil: Float;
    public var tensionOverride: Null<Float>;
    public var ang: Float;
    public var isBack: Bool;
    public var dx: Float;
    public var dy: Float;
    public var wx: Float;
    public var wy: Float;
    public var lastWx: Float;
    public var lastWy: Float;
    public var hooked: Entity;
    public var item: tool.InventItem;
    public var atkData: tool.atk.AttackData;
    public var targetGetter: (Void -> Array<Entity>);
    public var canRetract: Bool;
    public var lastX: Float;
    public var lastY: Float;
    public var curve: Float;
    public var cr: Float;
    public var circleDebug: h2d.Graphics;
    public var circleDebug2: h2d.Graphics;
    public var onions: Array<HSprite>;

    public dynamic function onReachNothing(): Void {
    }

    public dynamic function onRetractStart(): Void {
    }

    public dynamic function onRetractComplete(hasHookedSomeone: Bool): Void {
    }

    public dynamic function onHook(e: Entity): Void {
    }

    public function new(e: en.Mob, k: String, idProjectile: String, len: Float, targetGetter: (Void -> Array<Entity>), color: Null<Int>) {
        this.lastWy = 0.0;
        this.lastWx = 0.0;
        this.wy = 0.0;
        this.wx = 0.0;
        this.dy = 0.0;
        this.dx = 0.0;
        this.oscil = 0.0;
        this.grapplingWid = 10;
        super(pr.Game.ME);
        this.targetGetter = targetGetter;
        this.owner = e;
        this.maxChainLength = len;
        this.parts = ([] : Array<HSprite>);
        this.onions = ([] : Array<HSprite>);
        this.isBack = true;
        this.wrapper = new h2d.Object(null);
        this.owner._level.scroller.addChildAt(this.wrapper, Const.DP_ROOM_BACK);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        var centerFactorY: Null<Float> = 0.5;
        var __dcNs: Null<Bool> = null;
        var __dcNp: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, idProjectile, n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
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
        var grappling: HSprite = this.grappling;
        var iPoint: h2d.col.IPoint;
        if (!grappling.destroyed && grappling.lib != null && grappling.groupName != null && grappling.frameData != null) {
            var frameData: FrameData = grappling.frameData;
            grappling.rawTile.setPosition(frameData.x, frameData.y);
            grappling.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid2: Float = frameData.realWid;
            var realHei2: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var owner2194 = grappling.pivot;
            if (!owner2194.isUndefined && !owner2194.usingFactor) {
                iPoint.x = -Std.int(grappling.pivot.coordX + realX2);
                iPoint.y = -Std.int(grappling.pivot.coordY + realY2);
            } else {
                var owner2473 = grappling.pivot;
                if (!owner2473.isUndefined && owner2473.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * grappling.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * grappling.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = grappling.rawTile.width;
            var rawTileHeight: Float = grappling.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var piv3 = grappling.pivot;
            if (!piv3.isUndefined && !piv3.usingFactor) {
                iPoint.x = -Std.int(grappling.pivot.coordX);
                iPoint.y = -Std.int(grappling.pivot.coordY);
            } else {
                var piv4 = grappling.pivot;
                if (!piv4.isUndefined && piv4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * grappling.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * grappling.pivot.centerFactorY);
                }
            }
        }
        grappling.rawTile.dx = iPoint.x;
        grappling.rawTile.dy = iPoint.y;
        this.grapplingWid = grappling.rawTile.width;
        this.hookRadius = 15.0;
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
            var n2: Null<Int> = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
            var smooth: Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var e1: HSprite = new HSprite(assetsGameElements, k, n2);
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
            this.owner._level.scroller.addChildAt(e1, Const.DP_ROOM_BACK);
            var coordX: Int;
            if (color != null) {
                var e1Color: h3d.Vector = e1.color;
                var value: Null<Float> = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                coordX = Std.int(cast(value, Float) * 255.0);
                coordX = coordX << 24;
                coordX = coordX | cast(color, Int);
                e1Color.x = (coordX >> 16 & 255) / 255.0;
                e1Color.y = (coordX >> 8 & 255) / 255.0;
                e1Color.z = (coordX & 255) / 255.0;
                e1Color.w = (coordX >>> 24) / 255.0;
            }
            var e1Pivot2: SpritePivot = e1.pivot;
            e1Pivot2.centerFactorX = 1.0;
            e1Pivot2.centerFactorY = 0.5;
            e1Pivot2.usingFactor = true;
            e1Pivot2.isUndefined = false;
            this.parts.push(e1);
            var iPoint2: h2d.col.IPoint;
            if (!e1.destroyed && e1.lib != null && e1.groupName != null && e1.frameData != null) {
                var e1FrameData: FrameData = e1.frameData;
                e1.rawTile.setPosition(e1FrameData.x, e1FrameData.y);
                e1.rawTile.setSize(e1FrameData.wid, e1FrameData.hei);
                var realX3: Float = e1FrameData.realX;
                var realY3: Float = e1FrameData.realY;
                var realWid3: Float = e1FrameData.realWid;
                var realHei3: Float = e1FrameData.realHei;
                iPoint2 = new h2d.col.IPoint();
                var owner6231 = e1.pivot;
                if (!owner6231.isUndefined && !owner6231.usingFactor) {
                    coordX = Std.int(e1.pivot.coordX + realX3);
                    coordX = -coordX;
                    iPoint2.x = coordX;
                    coordX = Std.int(e1.pivot.coordY + realY3);
                    coordX = -coordX;
                    iPoint2.y = coordX;
                } else {
                    var ownerU = e1.pivot;
                    if (!ownerU.isUndefined && ownerU.usingFactor) {
                        coordX = Std.int(realWid3 * e1.pivot.centerFactorX + realX3);
                        coordX = -coordX;
                        iPoint2.x = coordX;
                        coordX = Std.int(realHei3 * e1.pivot.centerFactorY + realY3);
                        coordX = -coordX;
                        iPoint2.y = coordX;
                    }
                }
            } else {
                var rtW: Float = e1.rawTile.width;
                var rtH: Float = e1.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var piv1 = e1.pivot;
                if (!piv1.isUndefined && !piv1.usingFactor) {
                    coordX = Std.int(e1.pivot.coordX);
                    coordX = -coordX;
                    iPoint2.x = coordX;
                    coordX = Std.int(e1.pivot.coordY);
                    coordX = -coordX;
                    iPoint2.y = coordX;
                } else {
                    var piv2 = e1.pivot;
                    if (!piv2.isUndefined && piv2.usingFactor) {
                        coordX = Std.int(rtW * e1.pivot.centerFactorX);
                        coordX = -coordX;
                        iPoint2.x = coordX;
                        coordX = Std.int(rtH * e1.pivot.centerFactorY);
                        coordX = -coordX;
                        iPoint2.y = coordX;
                    }
                }
            }
            e1.rawTile.dx = iPoint2.x;
            e1.rawTile.dy = iPoint2.y;
            d -= e1.rawTile.width;
        }
        this.owner._level.scroller.addChildAt(this.grappling, Const.DP_ROOM_BACK);
        this.circleDebug = new h2d.Graphics(null);
        this.circleDebug.beginFill(65280, cast 1);
        this.circleDebug.drawCircle(0.0, 0.0, 5.0);
        this.circleDebug2 = new h2d.Graphics(null);
        this.circleDebug2.beginFill(65535, cast 1);
        this.circleDebug2.drawCircle(0.0, 0.0, 5.0);
    }

    public function launch(a: tool.atk.AttackData, ang: Float): Void {
        this.ang = ang;
        this.atkData = a;
        a.addTag(14);
        a.addTag(10);
        var shootXHook: Float = this.owner.shootXHook();
        shootXHook += Math.cos(ang) * this.grapplingWid * 0.5;
        this.wx = shootXHook;
        shootXHook = this.owner.shootYHook();
        shootXHook += Math.sin(ang) * this.grapplingWid * 0.5;
        this.wy = shootXHook;
        this.dx = 20.0 * Math.cos(ang);
        this.dy = 20.0 * Math.sin(ang);
        var cd2: Pkg_libs_Cooldown = this.cd;
        cd2._setCd(633339904, 0.5 * this.cd.baseFps, false, null);
        this.isBack = false;
        this.grappling.set_visible(true);
        for (p in this.parts) {
            p.set_visible(true);
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_hookshot.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner3: en.Mob = this.owner;
        var owner2: en.Mob = this.owner;
        var e: Event = lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
        e.holdWhile(this.isExtending, false, 0.1, null);
        var cd3: Pkg_libs_Cooldown = this.cd;
        for (item in cd3.cdList) {
            if (item.k == 666894336) {
                cd3.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd3.fastCheck.remove(item.k);
                break;
            }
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

    public function retract(): Void {
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_hookpull.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner3: en.Mob = this.owner;
        var owner2: en.Mob = this.owner;
        var e: Event = lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
        e.holdWhile(this.isRetracting, false, 0.1, null);
        this.onRetractStart();
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hooked != null) {
            var hooked: Entity = this.hooked;
            if (hooked.life > 0 && !hooked.destroyed) {
                var hookedCd: tool.Cooldown;
                hookedCd = this.hooked.cd;
                hookedCd._unsetK(335544320);
                this.hooked.removeAllAffects(16);
            }
            this.hooked = null;
        }
        var wrapper: h2d.Object = this.wrapper;
        if (wrapper != null && wrapper.parent != null) {
            wrapper.parent.removeChild(wrapper);
        }
        this.wrapper = null;
        this.item = null;
        this.hooked = null;
        this.owner = null;
        var grappling: HSprite = this.grappling;
        if (grappling != null && grappling.parent != null) {
            grappling.parent.removeChild(grappling);
        }
        this.grappling = null;
        var e: HSprite = null;
        for (e_it in this.parts) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        for (e in this.onions) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.parts = null;
        this.onions = null;
    }

    public override function update(): Void {
        super.update();
        this.speedMod = (this.owner.affects[24].length > 0 ? 0.05 : 1.0);
        var owner2: en.Mob = this.owner;
        var flag: Bool;
        if (owner2.life <= 0 || owner2.destroyed) {
            this.destroyed = true;
            return;
        }
        if (!this.owner.isUnconscious() && this.owner.affects[23].length <= 0) {
                var owner3: en.Mob;
                owner3 = this.owner;
                flag = !(owner3.life > 0 && !owner3.destroyed);
        } else {
            flag = true;
        }
        if (flag && this.hooked != null) {
            var hooked2: Entity = this.hooked;
            if (hooked2.life > 0 && !hooked2.destroyed) {
                var hookedCd: tool.Cooldown;
                hookedCd = this.hooked.cd;
                hookedCd._unsetK(335544320);
                this.hooked.removeAllAffects(16);
            }
            this.hooked = null;
        }
        if (this.isBack) {
            this.wx = this.owner.shootXHook();
            this.wy = this.owner.shootYHook();
            this.hooked = null;
            this.grappling.set_visible(false);
            for (p in this.parts) {
                p.set_visible(false);
            }
            return;
        }
        if (this.cd.fastCheck.exists(633339904)) {
            this.dx *= Math.pow(1.1, this.tmod);
            this.dy *= Math.pow(1.1, this.tmod);
            this.lastWx = this.wx;
            this.lastWy = this.wy;
            this.wx += this.dx * this.tmod;
            this.wy += this.dy * this.tmod;
            if (this.hooked == null) {
                for (e in this.targetGetter()) {
                    var flag2: Bool;
                    if (e.canBeHitBy(this.owner) && e._team != this.owner._team && e.affects[3].length <= 0) {
                            var owner4: en.Mob;
                            owner4 = this.owner;
                            var value: Float;
                            if (e == null) {
                                value = 99999.0;
                            } else {
                                var value2: Float;
                                if (e == null) {
                                    value2 = 99999.0;
                                } else {
                                    var value3: Float;
                                    value3 = owner4.cx + owner4.xr - (e.cx + e.xr);
                                    var value4: Float;
                                    value4 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                    value2 = value3 * value3 + value4 * value4;
                                }
                                value = Math.sqrt(value2);
                            }
                            flag2 = value >= Std.int(this.maxChainLength / 24.0) + 10;
                        } else {
                            flag2 = true;
                        }
                    if (flag2) {
                        continue;
                    }
                    var wx2: Float;
                    wx2 = this.wx;
                    var wy2: Float;
                    wy2 = this.wy;
                    var value5: Float;
                    value5 = (e.cx + e.xr) * 24.0;
                    var value6: Float;
                    value6 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var value7: Float;
                    value7 = Math.sqrt((value5 - wx2) * (value5 - wx2) + (value6 - wy2) * (value6 - wy2));
                    if (this.hookRadius + e.radius >= value7) {
                        tool.atk.AttackUtils.hit(this.atkData, e);
                        this.oscil = 1.0;
                        if (e.affects[6].length <= 0 && this.atkData.isSuccess()) {
                            this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), this.wx, this.wy, null, null, null);
                            e.removeAllAffects(15);
                            this.hooked = e;
                            this.onHook(this.hooked);
                        } else {
                            this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.wx, this.wy, null, null, null);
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
            }
            var ownerShootXHook: Float = this.owner.shootXHook();
            var ownerShootYHook: Float = this.owner.shootYHook();
            var wx3: Float = this.wx;
            var ctlWy3 = this.wy;
            var hasColl: Bool;
            if (!(Math.sqrt((ownerShootXHook - wx3) * (ownerShootXHook - wx3) + (ownerShootYHook - ctlWy3) * (ownerShootYHook - ctlWy3)) >= this.maxChainLength)) {
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var n: Int;
                n = Std.int(this.wx / 24.0);
                var n2: Int;
                n2 = Std.int(this.wy / 24.0);
                hasColl = map2.hasColl(n, n2);
            } else {
                hasColl = true;
            }
            var flag3: Bool = (!hasColl ? !this.owner.sightCheckCase(Std.int(this.wx / 24.0), Std.int(this.wy / 24.0), (null:Null<Int>)) : true);
            if (flag3 || this.hooked != null) {
                if (this.hooked != null) {
                    this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), this.wx, this.wy, null, null, null);
                    this.owner._level.fx.hookedMult(this, true);
                    var hooked3: Entity;
                    hooked3 = this.hooked;
                    this.wx = (hooked3.cx + hooked3.xr) * 24.0;
                    var hooked4: Entity;
                    hooked4 = this.hooked;
                    this.wy = (hooked4.cy + hooked4.yr) * 24.0 - hooked4.hei * 0.5;
                    var cd4: Pkg_libs_Cooldown;
                    cd4 = this.cd;
                    cd4._setCd(637534208, 0.4 * this.cd.baseFps, false, null);
                } else {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var n3: Int;
                    n3 = Std.int(this.wx / 24.0);
                    var n4: Int;
                    n4 = Std.int(this.wy / 24.0);
                    var flag4: Bool = (!(map3.hasColl(n3, n4)) ? !this.owner.sightCheckCase(Std.int(this.wx / 24.0), Std.int(this.wy / 24.0), (null:Null<Int>)) : true);
                    if (flag4) {
                        this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.wx, this.wy, 0.75, null, null);
                        this.oscil = 1.0;
                        this.wx = (this.lastWx + this.wx) / 2.0;
                        this.wy = (this.lastWy + this.wy) / 2.0;
                        this.owner._level.fx.hookedMult(this, false);
                        var cd5: Pkg_libs_Cooldown;
                        cd5 = this.cd;
                        cd5._setCd(637534208, 0.2 * this.cd.baseFps, false, null);
                    } else {
                        this.oscil = 0.6;
                        this.onReachNothing();
                        this.owner._level.fx.hookTensionMult(this);
                        var cd6: Pkg_libs_Cooldown;
                        cd6 = this.cd;
                        cd6._setCd(637534208, 0.2 * this.cd.baseFps, false, null);
                    }
                }
                var cd7: Pkg_libs_Cooldown;
                cd7 = this.cd;
                for (item2 in cd7.cdList) {
                    if (item2.k == 633339904) {
                        cd7.cdList.remove(item2);
                        item2.frames = 0.0;
                        item2.cb = null;
                        cd7.fastCheck.remove(item2.k);
                        break;
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(637534208) && this.canRetract) {
                var cd8: Pkg_libs_Cooldown;
                cd8 = this.cd;
                var value8: Float;
                value8 = 99999.0 * this.cd.baseFps;
                var flag5: Bool;
                if (cd8.fastCheck.exists(666894336)) {
                    flag5 = true;
                } else {
                    cd8._setCd(666894336, value8, false, null);
                    flag5 = false;
                }
                if (!flag5) {
                    this.retract();
                }
                var angBack: Float;
                angBack = Math.atan2(this.owner.shootYHook() - this.wy, this.owner.shootXHook() - this.wx);
                this.dx = (this.hooked != null ? 30 : 50) * Math.cos(angBack);
                this.dy = (this.hooked != null ? 30 : 50) * Math.sin(angBack);
                this.wx += this.dx * this.tmod;
                this.wy += this.dy * this.tmod;
                if (this.hooked != null) {
                    if (this.hooked.affects[15].length > 0) {
                        this.hooked = null;
                    } else {
                        var map4: LevelMap;
                        map4 = this.owner._level.map;
                        var n5: Int;
                        n5 = Std.int(this.wx / 24.0);
                        var n6: Int;
                        n6 = Std.int(this.wy / 24.0);
                        if (map4.hasColl(n5, n6)) {
                            this.hooked = null;
                        } else {
                            this.hooked.setPosPixel(this.wx, this.wy + this.hooked.hei * 0.5);
                        }
                    }
                }
                var ownerShootXHook2: Float;
                ownerShootXHook2 = this.owner.shootXHook();
                var ownerShootYHook2: Float;
                ownerShootYHook2 = this.owner.shootYHook();
                var wx4: Float;
                wx4 = this.wx;
            var ctlWy4 = this.wy;
                if ((ownerShootXHook2 - wx4) * (ownerShootXHook2 - wx4) + (ownerShootYHook2 - ctlWy4) * (ownerShootYHook2 - ctlWy4) <= this.grapplingWid * this.grapplingWid) {
                    this.isBack = true;
                    this.canRetract = false;
                    this.onRetractComplete(this.hooked != null);
                    if (this.hooked != null) {
                        var hooked5: Entity;
                        hooked5 = this.hooked;
                        if (hooked5.life > 0 && !hooked5.destroyed) {
                            var hookedCd2: tool.Cooldown;
                            hookedCd2 = this.hooked.cd;
                            hookedCd2._unsetK(335544320);
                            this.hooked.removeAllAffects(16);
                        }
                        this.hooked = null;
                    }
                }
            } else {
                if (this.cd.fastCheck.exists(637534208)) {
                    this.canRetract = true;
                    var flag6: Bool;
                    if (this.hooked != null) {
                        var hooked6: Entity;
                        hooked6 = this.hooked;
                        flag6 = hooked6.life > 0 && !hooked6.destroyed;
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
                        this.hooked.setPosPixel(this.wx, this.wy + this.hooked.hei * 0.5);
                    }
                }
            }
        }
        var flag7: Bool;
        if (this.hooked != null) {
            var hooked7: Entity = this.hooked;
            flag7 = hooked7.life > 0 && !hooked7.destroyed;
        } else {
            flag7 = false;
        }
        if (flag7) {
            var hookedCd3: tool.Cooldown = this.hooked.cd;
            hookedCd3._setF(335544320, 0.1 * this.hooked.cd.baseFps, false);
            this.hooked.setAffectS(16, 0.1);
        }
        var tensionOverride: Null<Float> = (this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904) || this.hooked != null ? cast 1 : null);
        this.tensionOverride = tensionOverride;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var grappling2: HSprite = this.grappling;
        grappling2.x = this.wx;
        grappling2.y = this.wy;
        var grappling3: HSprite = this.grappling;
        grappling3.scaleY = (this.dx > 0.0 ? 1.0 : -1.0);
        if (!this.cd.fastCheck.exists(637534208)) {
            var grappling4: HSprite = this.grappling;
            var rotation: Float = Math.atan2(this.wy - this.owner.shootYHook(), this.wx - this.owner.shootXHook());
            grappling4.rotation = rotation;
        }
        this.oscil *= Math.pow(0.9, this.tmod);
        var tensionOverride: Float;
        if (this.tensionOverride != null) {
            tensionOverride = cast(this.tensionOverride, Float);
        } else {
            var ownerShootXHook: Float = this.owner.shootXHook();
            var ownerShootYHook: Float = this.owner.shootYHook();
            var wx2: Float = this.wx;
            var wy2: Float = this.wy;
            var value: Float = (Math.sqrt((ownerShootXHook - wx2) * (ownerShootXHook - wx2) + (ownerShootYHook - wy2) * (ownerShootYHook - wy2)) - this.grapplingWid) / (this.maxChainLength - this.grapplingWid);
            tensionOverride = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
        }
        this.cr = tensionOverride;
        this.lastX = 0.0;
        this.lastY = 0.0;
        this.curve = (1.0 - this.cr) * this.maxChainLength * 0.3;
        for (i in 0...this.parts.length) {
            var cur: HSprite;
            cur = this.parts[i];
            var r: Float;
            r = i / (this.parts.length - 1);
            var value2: Float;
            value2 = r * (this.wx - this.owner.shootXHook()) + this.owner.shootXHook() + Math.cos(i * 0.7 + this.ftime) * 4.0 * this.oscil;
            var value3: Float;
            value3 = Math.cos(i * (1.0 - this.cr));
            cur.x = value2 + value3 * 13.0 * (1.0 - this.cr) * (1.0 - i / this.parts.length);
            var value4: Float;
            value4 = r * (this.wy - this.owner.shootYHook()) + this.owner.shootYHook() + Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
            var value5: Float;
            value5 = Math.sin(i * (1.0 - this.cr));
            cur.y = value4 + value5 * 13.0 * (1.0 - this.cr) * (1.0 - i / this.parts.length);
            if (i > 0) {
                var curX: Float;
                curX = cur.x;
                var curY: Float;
                curY = cur.y;
                var lastX2: Float;
                lastX2 = this.lastX;
                var lastY2: Float;
                lastY2 = this.lastY;
                var value6: Float;
                value6 = Math.sqrt((curX - lastX2) * (curX - lastX2) + (curY - lastY2) * (curY - lastY2));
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
                var value7: Float;
                value7 = value6 / cur.rawTile.width;
                cur.scaleX = (value7 < 0.4 ? 0.4 : value7);
                var rotation2: Float;
                rotation2 = Math.atan2(cur.y - this.lastY, cur.x - this.lastX);
                cur.rotation = rotation2;
            } else {
                cur.rotation = this.ang;
            }
            this.lastX = cur.x;
            this.lastY = cur.y;
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(633339904)) {
            var cd2: Pkg_libs_Cooldown = this.cd;
            var value8: Float = 0.02 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(771751936)) {
                flag2 = true;
            } else {
                cd2._setCd(771751936, value8, false, null);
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
        var circleDebug3: h2d.Graphics = this.circleDebug;
        circleDebug3.x = this.wx;
        circleDebug3.y = this.wy;
        var circleDebug22: h2d.Graphics = this.circleDebug2;
        var ownerShootXHook2: Float = this.owner.shootXHook();
        var ownerShootYHook2: Float = this.owner.shootYHook();
        circleDebug22.x = ownerShootXHook2;
        circleDebug22.y = ownerShootYHook2;
    }
}
