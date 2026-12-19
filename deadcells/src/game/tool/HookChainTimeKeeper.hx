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
    public var wrapper: h2d.Object<Dynamic>;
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
    public var targetGetter: (Void -> Array<Dynamic>);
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

    public function new(e: en.Mob, k: String, idProjectile: String, len: Float, targetGetter: (Void -> Array<Dynamic>), color: Null<Int>) {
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
        this.wrapper = new h2d.Object<Dynamic>(null);
        this.owner._level.scroller.addChildAt(this.wrapper, Const.DP_ROOM_BACK);
        var var25: Null<Int> = 0;
        var var26: Null<Float> = cast 1;
        var var27: Null<Float> = 0.5;
        if (var27 == null) {
            var27 = 0.0;
        }
        if (var26 == null) {
            var26 = 0.0;
        }
        if (var25 == null) {
            var25 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, idProjectile, var25, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var26, Float);
        pivot2.centerFactorY = cast(var27, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.grappling = hSprite;
        var grappling2: HSprite = this.grappling;
        var var48: h2d.col.IPoint;
        if (!grappling2.destroyed && grappling2.lib != null && grappling2.groupName != null && grappling2.frameData != null) {
            var frameData2: FrameData = grappling2.frameData;
            grappling2.rawTile.setPosition(frameData2.x, frameData2.y);
            grappling2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var48 = new h2d.col.IPoint();
            if (!grappling2.pivot.isUndefined && !grappling2.pivot.usingFactor) {
                var48.x = -Std.int(grappling2.pivot.coordX + realX2);
                var48.y = -Std.int(grappling2.pivot.coordY + realY2);
            } else {
                if (!grappling2.pivot.isUndefined && grappling2.pivot.usingFactor) {
                    var48.x = -Std.int(realWid2 * grappling2.pivot.centerFactorX + realX2);
                    var48.y = -Std.int(realHei2 * grappling2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = grappling2.rawTile.width;
            var rawTileHeight: Float = grappling2.rawTile.height;
            var48 = new h2d.col.IPoint();
            if (!grappling2.pivot.isUndefined && !grappling2.pivot.usingFactor) {
                var48.x = -Std.int(grappling2.pivot.coordX);
                var48.y = -Std.int(grappling2.pivot.coordY);
            } else {
                if (!grappling2.pivot.isUndefined && grappling2.pivot.usingFactor) {
                    var48.x = -Std.int(rawTileWidth * grappling2.pivot.centerFactorX);
                    var48.y = -Std.int(rawTileHeight * grappling2.pivot.centerFactorY);
                }
            }
        }
        grappling2.rawTile.dx = var48.x;
        grappling2.rawTile.dy = var48.y;
        this.grapplingWid = grappling2.rawTile.width;
        this.hookRadius = 15.0;
        var d: Float = this.maxChainLength - this.grapplingWid;
        while (d > 0.0) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            if (k == null || 0 < 0 || !assetsGameElements.groups.exists(k) || (assetsGameElements.groups.get(k) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + k;
            }
            var var154: LibGroup;
            if (k == null) {
                var154 = assetsGameElements.currentGroup;
            } else {
                var154 = assetsGameElements.groups.get(k);
            }
            var var60: ((Int) -> Int) = (null == null ? Std.random : null);
            var var44: Int = var154.frames.length;
            var44 = var60(var154.frames.length);
            var var158: Null<Int> = var44;
            if (var158 == null) {
                var158 = 0;
            }
            var e1: HSprite = new HSprite(assetsGameElements, k, var158, null);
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
            this.owner._level.scroller.addChildAt(e1, Const.DP_ROOM_BACK);
            var var55: Int;
            if (color != null) {
                var e1Color: h3d.Vector = e1.color;
                var var170: Null<Float> = 1.0;
                if (var170 == null) {
                    var170 = 1.0;
                }
                var55 = Std.int(cast(var170, Float) * 255.0);
                var55 = var55 << 24;
                var55 = var55 | cast(color, Int);
                e1Color.x = (var55 >> 16 & 255) / 255.0;
                e1Color.y = (var55 >> 8 & 255) / 255.0;
                e1Color.z = (var55 & 255) / 255.0;
                e1Color.w = (var55 >>> 24) / 255.0;
            }
            var e1Pivot2: SpritePivot = e1.pivot;
            e1Pivot2.centerFactorX = 1.0;
            e1Pivot2.centerFactorY = 0.5;
            e1Pivot2.usingFactor = true;
            e1Pivot2.isUndefined = false;
            this.parts.push(e1);
            var var217: h2d.col.IPoint;
            if (!e1.destroyed && e1.lib != null && e1.groupName != null && e1.frameData != null) {
                var e1FrameData: FrameData = e1.frameData;
                e1.rawTile.setPosition(e1FrameData.x, e1FrameData.y);
                e1.rawTile.setSize(e1FrameData.wid, e1FrameData.hei);
                var realX3: Float = e1FrameData.realX;
                var realY3: Float = e1FrameData.realY;
                var realWid3: Float = e1FrameData.realWid;
                var realHei3: Float = e1FrameData.realHei;
                var217 = new h2d.col.IPoint();
                if (!e1.pivot.isUndefined && !e1.pivot.usingFactor) {
                    var55 = Std.int(e1.pivot.coordX + realX3);
                    var55 = -var55;
                    var217.x = var55;
                    var55 = Std.int(e1.pivot.coordY + realY3);
                    var55 = -var55;
                    var217.y = var55;
                } else {
                    if (!e1.pivot.isUndefined && e1.pivot.usingFactor) {
                        var55 = Std.int(realWid3 * e1.pivot.centerFactorX + realX3);
                        var55 = -var55;
                        var217.x = var55;
                        var55 = Std.int(realHei3 * e1.pivot.centerFactorY + realY3);
                        var55 = -var55;
                        var217.y = var55;
                    }
                }
            } else {
                var rawTileWidth2: Float = e1.rawTile.width;
                var rawTileHeight2: Float = e1.rawTile.height;
                var217 = new h2d.col.IPoint();
                if (!e1.pivot.isUndefined && !e1.pivot.usingFactor) {
                    var55 = Std.int(e1.pivot.coordX);
                    var55 = -var55;
                    var217.x = var55;
                    var55 = Std.int(e1.pivot.coordY);
                    var55 = -var55;
                    var217.y = var55;
                } else {
                    if (!e1.pivot.isUndefined && e1.pivot.usingFactor) {
                        var55 = Std.int(rawTileWidth2 * e1.pivot.centerFactorX);
                        var55 = -var55;
                        var217.x = var55;
                        var55 = Std.int(rawTileHeight2 * e1.pivot.centerFactorY);
                        var55 = -var55;
                        var217.y = var55;
                    }
                }
            }
            e1.rawTile.dx = var217.x;
            e1.rawTile.dy = var217.y;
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
        var var3: Float = this.owner.shootXHook();
        var3 += Math.cos(ang) * this.grapplingWid * 0.5;
        this.wx = var3;
        var3 = this.owner.shootYHook();
        var3 += Math.sin(ang) * this.grapplingWid * 0.5;
        this.wy = var3;
        this.dx = 20.0 * Math.cos(ang);
        this.dy = 20.0 * Math.sin(ang);
        var cd2: Pkg_libs_Cooldown = this.cd;
        cd2._setCd(633339904, 0.5 * this.cd.baseFps, null);
        this.isBack = false;
        this.grappling.set_visible(true);
        for (p in this.parts) {
            p.set_visible(true);
        }
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_hookshot.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner3: en.Mob = this.owner;
        var owner2: en.Mob = this.owner;
        var e: Event = lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
        e.holdWhile(this.isExtending, false, 0.1, null);
        var cd3: Pkg_libs_Cooldown = this.cd;
        for (var113 in cd3.cdList) {
            if (var113.k == 666894336) {
                cd3.cdList.remove(var113);
                var113.frames = 0.0;
                var113.cb = null;
                cd3.fastCheck.remove(var113.k);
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
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_hookpull.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner3: en.Mob = this.owner;
        var owner2: en.Mob = this.owner;
        var e: Event = lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
        e.holdWhile(this.isRetracting, false, 0.1, null);
        this.onRetractStart();
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hooked != null) {
            var hooked2: Entity = this.hooked;
            if (hooked2.life > 0 && !hooked2.destroyed) {
                var hookedCd: tool.Cooldown;
                hookedCd = this.hooked.cd;
                hookedCd._unsetK(335544320);
                this.hooked.removeAllAffects(16);
            }
            this.hooked = null;
        }
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        if (wrapper2 != null && wrapper2.parent != null) {
            wrapper2.parent.removeChild(wrapper2);
        }
        this.wrapper = null;
        this.item = null;
        this.hooked = null;
        this.owner = null;
        var grappling2: HSprite = this.grappling;
        if (grappling2 != null && grappling2.parent != null) {
            grappling2.parent.removeChild(grappling2);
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
        var var89: Bool;
        if (owner2.life > 0 && !owner2.destroyed) {
            if (!this.owner.isUnconscious()) {
                if (this.owner.affects[23].length <= 0) {
                    var owner3: en.Mob;
                    owner3 = this.owner;
                    var89 = !(owner3.life > 0 && !owner3.destroyed);
                } else {
                    var89 = true;
                }
            } else {
                var89 = true;
            }
        } else {
            this.destroyed = true;
            return;
        }
        if (var89 && this.hooked != null) {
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
                    var var33: Bool;
                    if (e.canBeHitBy(this.owner) && e._team != this.owner._team) {
                        if (e.affects[3].length <= 0) {
                            var owner4: en.Mob;
                            owner4 = this.owner;
                            var var162: Float;
                            if (e == null) {
                                var162 = 99999.0;
                            } else {
                                var var164: Float;
                                if (e == null) {
                                    var164 = 99999.0;
                                } else {
                                    var var171: Float;
                                    var171 = owner4.cx + owner4.xr - (e.cx + e.xr);
                                    var var184: Float;
                                    var184 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                    var164 = var171 * var171 + var184 * var184;
                                }
                                var162 = Math.sqrt(var164);
                            }
                            var33 = var162 >= Std.int(this.maxChainLength / 24.0) + 10;
                        } else {
                            var33 = true;
                        }
                    } else {
                        var33 = true;
                    }
                    if (var33) {
                        continue;
                    }
                    var wx2: Float;
                    wx2 = this.wx;
                    var wy2: Float;
                    wy2 = this.wy;
                    var var203: Float;
                    var203 = (e.cx + e.xr) * 24.0;
                    var var213: Float;
                    var213 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var var221: Float;
                    var221 = Math.sqrt((var203 - wx2) * (var203 - wx2) + (var213 - wy2) * (var213 - wy2));
                    if (this.hookRadius + e.radius >= var221) {
                        tool.atk.AttackUtils.hit(this.atkData, e);
                        this.oscil = 1.0;
                        if (e.affects[6].length <= 0 && this.atkData.isSuccess()) {
                            this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_hit.wav", hxd.res.Sound) : hxd.res.Sound), this.wx, this.wy, null, null, null);
                            e.removeAllAffects(15);
                            this.hooked = e;
                            this.onHook(this.hooked);
                        } else {
                            this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this.wx, this.wy, null, null, null);
                            var cd2: Pkg_libs_Cooldown;
                            cd2 = this.cd;
                            for (var49 in cd2.cdList) {
                                if (var49.k == 633339904) {
                                    cd2.cdList.remove(var49);
                                    var49.frames = 0.0;
                                    var49.cb = null;
                                    cd2.fastCheck.remove(var49.k);
                                    break;
                                }
                            }
                            var cd3: Pkg_libs_Cooldown;
                            cd3 = this.cd;
                            cd3._setCd(637534208, 0.06 * this.cd.baseFps, null);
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
            var var354: Bool;
            if (!(Math.sqrt((ownerShootXHook - wx3) * (ownerShootXHook - wx3) + (ownerShootYHook - this.wy) * (ownerShootYHook - this.wy)) >= this.maxChainLength)) {
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var var335: Int;
                var335 = Std.int(this.wx / 24.0);
                var var339: Int;
                var339 = Std.int(this.wy / 24.0);
                var354 = var335 < 0 || var335 >= map2.wid || var339 < 0 || var339 >= map2.hei || map2.collisions[var335 + var339 * map2.wid] & 1 != 0;
            } else {
                var354 = true;
            }
            var var364: Bool;
            if (!var354) {
                var364 = !this.owner.sightCheckCase(Std.int(this.wx / 24.0), Std.int(this.wy / 24.0), false, null);
            } else {
                var364 = true;
            }
            if (var364 || this.hooked != null) {
                if (this.hooked != null) {
                    this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_hit.wav", hxd.res.Sound) : hxd.res.Sound), this.wx, this.wy, null, null, null);
                    this.owner._level.fx.hookedMult(this, true);
                    var hooked3: Entity;
                    hooked3 = this.hooked;
                    this.wx = (hooked3.cx + hooked3.xr) * 24.0;
                    var hooked4: Entity;
                    hooked4 = this.hooked;
                    this.wy = (hooked4.cy + hooked4.yr) * 24.0 - hooked4.hei * 0.5;
                    var cd4: Pkg_libs_Cooldown;
                    cd4 = this.cd;
                    cd4._setCd(637534208, 0.4 * this.cd.baseFps, null);
                } else {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var var458: Int;
                    var458 = Std.int(this.wx / 24.0);
                    var var462: Int;
                    var462 = Std.int(this.wy / 24.0);
                    var var490: Bool;
                    if (!(var458 < 0 || var458 >= map3.wid || var462 < 0 || var462 >= map3.hei || map3.collisions[var458 + var462 * map3.wid] & 1 != 0)) {
                        var490 = !this.owner.sightCheckCase(Std.int(this.wx / 24.0), Std.int(this.wy / 24.0), false, null);
                    } else {
                        var490 = true;
                    }
                    if (var490) {
                        this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this.wx, this.wy, 0.75, null, null);
                        this.oscil = 1.0;
                        this.wx = (this.lastWx + this.wx) / 2.0;
                        this.wy = (this.lastWy + this.wy) / 2.0;
                        this.owner._level.fx.hookedMult(this, false);
                        var cd5: Pkg_libs_Cooldown;
                        cd5 = this.cd;
                        cd5._setCd(637534208, 0.2 * this.cd.baseFps, null);
                    } else {
                        this.oscil = 0.6;
                        this.onReachNothing();
                        this.owner._level.fx.hookTensionMult(this);
                        var cd6: Pkg_libs_Cooldown;
                        cd6 = this.cd;
                        cd6._setCd(637534208, 0.2 * this.cd.baseFps, null);
                    }
                }
                var cd7: Pkg_libs_Cooldown;
                cd7 = this.cd;
                for (var631 in cd7.cdList) {
                    if (var631.k == 633339904) {
                        cd7.cdList.remove(var631);
                        var631.frames = 0.0;
                        var631.cb = null;
                        cd7.fastCheck.remove(var631.k);
                        break;
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(637534208) && this.canRetract) {
                var cd8: Pkg_libs_Cooldown;
                cd8 = this.cd;
                var var652: Float;
                var652 = 99999.0 * this.cd.baseFps;
                var var656: Bool;
                if (cd8.fastCheck.exists(666894336)) {
                    var656 = true;
                } else {
                    cd8._setCd(666894336, var652, null);
                    var656 = false;
                }
                if (!var656) {
                    this.retract();
                }
                var angBack: Float;
                angBack = Math.atan2(this.owner.shootYHook() - this.wy, this.owner.shootXHook() - this.wx);
                var var711: Int;
                var711 = (this.hooked != null ? 30 : 50);
                var var713: Float;
                var713 = Math.cos(angBack);
                this.dx = var711 * var713;
                var var716: Int;
                var716 = (this.hooked != null ? 30 : 50);
                var var718: Float;
                var718 = Math.sin(angBack);
                this.dy = var716 * var718;
                this.wx += this.dx * this.tmod;
                this.wy += this.dy * this.tmod;
                if (this.hooked != null) {
                    if (this.hooked.affects[15].length > 0) {
                        this.hooked = null;
                    } else {
                        var map4: LevelMap;
                        map4 = this.owner._level.map;
                        var var747: Int;
                        var747 = Std.int(this.wx / 24.0);
                        var var751: Int;
                        var751 = Std.int(this.wy / 24.0);
                        if (var747 < 0 || var747 >= map4.wid || var751 < 0 || var751 >= map4.hei || map4.collisions[var747 + var751 * map4.wid] & 1 != 0) {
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
                if (this.grapplingWid * this.grapplingWid >= (ownerShootXHook2 - wx4) * (ownerShootXHook2 - wx4) + (ownerShootYHook2 - this.wy) * (ownerShootYHook2 - this.wy)) {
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
                    var var830: Bool;
                    if (this.hooked != null) {
                        var hooked6: Entity;
                        hooked6 = this.hooked;
                        var830 = hooked6.life > 0 && !hooked6.destroyed;
                    } else {
                        var830 = false;
                    }
                    if (var830) {
                        this.hooked.setPosPixel(this.wx, this.wy + this.hooked.hei * 0.5);
                    }
                }
            }
        }
        var var844: Bool;
        if (this.hooked != null) {
            var hooked7: Entity = this.hooked;
            var844 = hooked7.life > 0 && !hooked7.destroyed;
        } else {
            var844 = false;
        }
        if (var844) {
            var hookedCd3: tool.Cooldown = this.hooked.cd;
            hookedCd3._setF(335544320, 0.1 * this.hooked.cd.baseFps, false);
            this.hooked.setAffectS(16, 0.1);
        }
        var var888: Null<Float>;
        if (this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904) || this.hooked != null) {
            var888 = cast 1;
        } else {
            var888 = null;
        }
        this.tensionOverride = var888;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var grappling2: HSprite = this.grappling;
        grappling2.posChanged = true;
        grappling2.x = this.wx;
        grappling2.posChanged = true;
        grappling2.y = this.wy;
        var grappling3: HSprite = this.grappling;
        grappling3.posChanged = true;
        grappling3.scaleY = (this.dx > 0.0 ? 1.0 : -1.0);
        if (!this.cd.fastCheck.exists(637534208)) {
            var grappling4: HSprite = this.grappling;
            var var81: Float = Math.atan2(this.wy - this.owner.shootYHook(), this.wx - this.owner.shootXHook());
            grappling4.posChanged = true;
            grappling4.rotation = var81;
        }
        this.oscil *= Math.pow(0.9, this.tmod);
        var var90: Float;
        if (this.tensionOverride != null) {
            var90 = cast(this.tensionOverride, Float);
        } else {
            var ownerShootXHook: Float = this.owner.shootXHook();
            var ownerShootYHook: Float = this.owner.shootYHook();
            var wx2: Float = this.wx;
            var wy2: Float = this.wy;
            var var105: Float = (Math.sqrt((ownerShootXHook - wx2) * (ownerShootXHook - wx2) + (ownerShootYHook - wy2) * (ownerShootYHook - wy2)) - this.grapplingWid) / (this.maxChainLength - this.grapplingWid);
            var90 = (var105 < 0.0 ? 0.0 : (var105 > 1.0 ? 1.0 : var105));
        }
        this.cr = var90;
        this.lastX = 0.0;
        this.lastY = 0.0;
        this.curve = (1.0 - this.cr) * this.maxChainLength * 0.3;
        var partsLength: Int = this.parts.length;
        for (i in 0...partsLength) {
            var cur: HSprite;
            cur = this.parts[i];
            var r: Float;
            r = i / (this.parts.length - 1);
            var var142: Float;
            var142 = r * (this.wx - this.owner.shootXHook()) + this.owner.shootXHook() + Math.cos(i * 0.7 + this.ftime) * 4.0 * this.oscil;
            var var148: Float;
            var148 = Math.cos(i * (1.0 - this.cr));
            cur.posChanged = true;
            cur.x = var142 + var148 * 13.0 * (1.0 - this.cr) * (1.0 - i / this.parts.length);
            var var182: Float;
            var182 = r * (this.wy - this.owner.shootYHook()) + this.owner.shootYHook() + Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
            var var188: Float;
            var188 = Math.sin(i * (1.0 - this.cr));
            cur.posChanged = true;
            cur.y = var182 + var188 * 13.0 * (1.0 - this.cr) * (1.0 - i / this.parts.length);
            if (i > 0) {
                var curX: Float;
                curX = cur.x;
                var curY: Float;
                curY = cur.y;
                var lastX2: Float;
                lastX2 = this.lastX;
                var lastY2: Float;
                lastY2 = this.lastY;
                var var217: Float;
                var217 = Math.sqrt((curX - lastX2) * (curX - lastX2) + (curY - lastY2) * (curY - lastY2));
                var var32: h2d.col.IPoint;
                if (!cur.destroyed && cur.lib != null && cur.groupName != null && cur.frameData != null) {
                    var curFrameData: FrameData;
                    curFrameData = cur.frameData;
                    cur.rawTile.setPosition(curFrameData.x, curFrameData.y);
                    cur.rawTile.setSize(curFrameData.wid, curFrameData.hei);
                    var realX2: Float;
                    realX2 = curFrameData.realX;
                    var realY2: Float;
                    realY2 = curFrameData.realY;
                    var realWid2: Float;
                    realWid2 = curFrameData.realWid;
                    var realHei2: Float;
                    realHei2 = curFrameData.realHei;
                    var32 = new h2d.col.IPoint();
                    if (!cur.pivot.isUndefined && !cur.pivot.usingFactor) {
                        var32.x = -Std.int(cur.pivot.coordX + realX2);
                        var32.y = -Std.int(cur.pivot.coordY + realY2);
                    } else {
                        if (!cur.pivot.isUndefined && cur.pivot.usingFactor) {
                            var32.x = -Std.int(realWid2 * cur.pivot.centerFactorX + realX2);
                            var32.y = -Std.int(realHei2 * cur.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = cur.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = cur.rawTile.height;
                    var32 = new h2d.col.IPoint();
                    if (!cur.pivot.isUndefined && !cur.pivot.usingFactor) {
                        var32.x = -Std.int(cur.pivot.coordX);
                        var32.y = -Std.int(cur.pivot.coordY);
                    } else {
                        if (!cur.pivot.isUndefined && cur.pivot.usingFactor) {
                            var32.x = -Std.int(rawTileWidth * cur.pivot.centerFactorX);
                            var32.y = -Std.int(rawTileHeight * cur.pivot.centerFactorY);
                        }
                    }
                }
                cur.rawTile.dx = var32.x;
                cur.rawTile.dy = var32.y;
                var var292: Float;
                var292 = var217 / cur.rawTile.width;
                cur.posChanged = true;
                cur.scaleX = (var292 < 0.4 ? 0.4 : var292);
                var var302: Float;
                var302 = Math.atan2(cur.y - this.lastY, cur.x - this.lastX);
                cur.posChanged = true;
                cur.rotation = var302;
            } else {
                cur.posChanged = true;
                cur.rotation = this.ang;
            }
            this.lastX = cur.x;
            this.lastY = cur.y;
        }
        var var348: Bool;
        if (this.cd.fastCheck.exists(633339904)) {
            var cd2: Pkg_libs_Cooldown = this.cd;
            var var314: Float = 0.02 * this.cd.baseFps;
            var var42: Bool;
            if (cd2.fastCheck.exists(771751936)) {
                var42 = true;
            } else {
                cd2._setCd(771751936, var314, null);
                var42 = false;
            }
            var348 = !var42;
        } else {
            var348 = false;
        }
        if (var348) {
            var sp: HSprite = null;
            for (o in this.onions) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.grappling.lib, this.grappling.groupName, this.grappling.frame, null);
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
                    var spPivot2: SpritePivot;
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
                var spLib2: SpriteLib;
                spLib2 = sp.lib;
                var spGroupName: String;
                spGroupName = sp.groupName;
                var var400: LibGroup;
                if (spGroupName == null) {
                    var400 = spLib2.currentGroup;
                } else {
                    var400 = spLib2.groups.get(spGroupName);
                }
                sp.group = var400;
                var spLib: SpriteLib;
                spLib = sp.lib;
                var spGroupName2: String;
                spGroupName2 = sp.groupName;
                var var403: LibGroup;
                if (spGroupName2 == null) {
                    var403 = spLib.currentGroup;
                } else {
                    var403 = spLib.groups.get(spGroupName2);
                }
                var var406: FrameData;
                if (var403 == null) {
                    var406 = null;
                } else {
                    var406 = var403.frames[grapplingFrame];
                }
                sp.frameData = var406;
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
        var circleDebug3: h2d.Graphics = this.circleDebug;
        circleDebug3.posChanged = true;
        circleDebug3.x = this.wx;
        circleDebug3.posChanged = true;
        circleDebug3.y = this.wy;
        var circleDebug22: h2d.Graphics = this.circleDebug2;
        var ownerShootXHook2: Float = this.owner.shootXHook();
        var ownerShootYHook2: Float = this.owner.shootYHook();
        circleDebug22.posChanged = true;
        circleDebug22.x = ownerShootXHook2;
        circleDebug22.posChanged = true;
        circleDebug22.y = ownerShootYHook2;
    }

}
