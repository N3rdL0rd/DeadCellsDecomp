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
    public var wrapper: h2d.Object<Dynamic>;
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
    public var targetGetter: (Void -> Array<Dynamic>);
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

    public function new(e: Entity, k: String, idProjectile: String, len: Float, targetGetter: (Void -> Array<Dynamic>)) {
        var var82: LibGroup;
        var var49: h2d.col.IPoint;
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
        this.wrapper = new h2d.Object<Dynamic>(null);
        this.owner._level.scroller.addChildAt(this.wrapper, Const.DP_ROOM_BACK);
        var d: Float = this.maxChainLength - this.grapplingWid;
        while (d > 0.0) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var wrapper2: h2d.Object<Dynamic> = this.wrapper;
            if (k == null || 0 < 0 || !assetsGameElements.groups.exists(k) || (assetsGameElements.groups.get(k) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + k;
            }
            if (k == null) {
                var82 = assetsGameElements.currentGroup;
            } else {
                var82 = assetsGameElements.groups.get(k);
            }
            var var36: ((Int) -> Int) = (null == null ? Std.random : null);
            var var30: Int = var82.frames.length;
            var30 = var36(var82.frames.length);
            var var37: Null<Int> = var30;
            if (var37 == null) {
                var37 = 0;
            }
            var e1: HSprite = new HSprite(assetsGameElements, k, var37, null);
            if (wrapper2 != null) {
                wrapper2.addChild(e1);
            }
            var e1Pivot: SpritePivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (null != null) {
                e1.smooth = null;
            }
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
        var var175: Null<Int> = 0;
        var var55: Null<Float> = cast 1;
        var var56: Null<Float> = 0.5;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        if (var56 == null) {
            var56 = 0.0;
        }
        if (var55 == null) {
            var55 = 0.0;
        }
        if (var175 == null) {
            var175 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, idProjectile, var175, null);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite);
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
    }

    public function colorize(c: Int): Void {
        var eColor: h3d.Vector;
        var var12: Null<Float>;
        var var22: Int;
        for (e in this.parts) {
            eColor = e.color;
            var12 = 1.0;
            if (var12 == null) {
                var12 = 1.0;
            }
            var22 = Std.int(cast(var12, Float) * 255.0) << 24 | c;
            eColor.x = (var22 >> 16 & 255) / 255.0;
            eColor.y = (var22 >> 8 & 255) / 255.0;
            eColor.z = (var22 & 255) / 255.0;
            eColor.w = (var22 >>> 24) / 255.0;
        }
        var grapplingColor: h3d.Vector = this.grappling.color;
        var var48: Null<Float> = 1.0;
        if (var48 == null) {
            var48 = 1.0;
        }
        var var57: Int = Std.int(cast(var48, Float) * 255.0) << 24 | c;
        grapplingColor.x = (var57 >> 16 & 255) / 255.0;
        grapplingColor.y = (var57 >> 8 & 255) / 255.0;
        grapplingColor.z = (var57 & 255) / 255.0;
        grapplingColor.w = (var57 >>> 24) / 255.0;
    }

    public override function onDispose(): Void {
        super.onDispose();
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        if (wrapper2 != null && wrapper2.parent != null) {
            wrapper2.parent.removeChild(wrapper2);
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
        var var105: CdInst;
        var var17: Float;
        var var148: CdInst;
        this.atkData = a;
        a.addTag(14);
        a.addTag(10);
        if (dir == null) {
            this.dir = (this.owner.dir < 0 ? -1 : 1);
        } else {
            this.dir = (cast(dir, Int) < 0 ? -1 : 1);
        }
        var cd2: Pkg_libs_Cooldown = this.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 620756992) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
        var cd3: Pkg_libs_Cooldown = this.cd;
        for (var60 in cd3.cdList) {
            if (var60.k == 624951296) {
                cd3.cdList.remove(var60);
                var60.frames = 0.0;
                var60.cb = null;
                cd3.fastCheck.remove(var60.k);
                break;
            }
        }
        var cd4: Pkg_libs_Cooldown = this.cd;
        for (var74 in cd4.cdList) {
            if (var74.k == 629145600) {
                cd4.cdList.remove(var74);
                var74.frames = 0.0;
                var74.cb = null;
                cd4.fastCheck.remove(var74.k);
                break;
            }
        }
        var cd5: Pkg_libs_Cooldown = this.cd;
        var var88: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var var90: CdInst = cd5._getCdObject(633339904);
        if (var90 == null || !(var88 < var90.frames) || !false) {
            if (var88 <= 0.0) {
                if (var90 != null) {
                    cd5.cdList.remove(var90);
                    var90.frames = 0.0;
                    var90.cb = null;
                    cd5.fastCheck.remove(var90.k);
                }
            } else {
                cd5.fastCheck.set(633339904, true);
                if (var90 != null) {
                    var90.frames = var88;
                } else {
                    cd5.cdList.push(new CdInst(633339904, var88));
                }
            }
            if (null != null) {
                if (var88 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var105 = cd5._getCdObject(633339904);
                    if (var105 == null) {
                        throw 'cannot bind onComplete(${633339904}): cooldown ${633339904} isn\'t running';
                    }
                    var105.cb = null;
                }
            }
        }
        var cd6: Pkg_libs_Cooldown = this.cd;
        var cd7: Pkg_libs_Cooldown = this.cd;
        var var120: CdInst = this.cd._getCdObject(633339904);
        if (var120 == null) {
            var17 = 0.0;
        } else {
            var17 = var120.frames;
        }
        var17 /= this.cd.baseFps;
        var17 += 0.2;
        var17 *= cd7.baseFps;
        var var130: Float = Math.ffloor(var17 * 1000.0) / 1000.0;
        var var132: CdInst = cd6._getCdObject(637534208);
        if (var132 == null || !(var130 < var132.frames) || !false) {
            if (var130 <= 0.0) {
                if (var132 != null) {
                    cd6.cdList.remove(var132);
                    var132.frames = 0.0;
                    var132.cb = null;
                    cd6.fastCheck.remove(var132.k);
                }
            } else {
                cd6.fastCheck.set(637534208, true);
                if (var132 != null) {
                    var132.frames = var130;
                } else {
                    cd6.cdList.push(new CdInst(637534208, var130));
                }
            }
            if (null != null) {
                if (var130 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var148 = cd6._getCdObject(637534208);
                    if (var148 == null) {
                        throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                    }
                    var148.cb = null;
                }
            }
        }
        if (this.audible) {
            var lAudio2: LevelAudio = this.owner._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_hookshot.wav", hxd.res.Sound) : hxd.res.Sound);
            var owner3: Entity = this.owner;
            var owner2: Entity = this.owner;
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
        if (!this.destroyed && !this.cd.fastCheck.exists(633339904)) {
            return !this.cd.fastCheck.exists(637534208);
        }
        return false;
    }

    public override function postUpdate(): Void {
        var cr: Null<Float>;
        var var102: Float;
        var cur: HSprite;
        var r: Float;
        var var134: Float;
        var var145: Float;
        var curX: Float;
        var curY: Float;
        var var162: Float;
        var curFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var32: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var239: Float;
        var var247: Float;
        var cd2: Pkg_libs_Cooldown;
        var var256: Float;
        var var44: Bool;
        var var263: Float;
        var var46: CdInst;
        var var278: CdInst;
        var var290: Bool;
        var sp: HSprite;
        var spPivot: SpritePivot;
        var grapplingLib: SpriteLib;
        var grapplingGroupName: String;
        var grapplingFrame: Int;
        var spPivot2: SpritePivot;
        var spLib2: SpriteLib;
        var spGroupName: String;
        var var343: LibGroup;
        var spLib: SpriteLib;
        var spGroupName2: String;
        var var346: LibGroup;
        var var349: FrameData;
        var grapplingX: Float;
        var wrapperX: Float;
        var grapplingY: Float;
        var wrapperY: Float;
        super.postUpdate();
        if (this.owner != null && !this.owner.isOutOfGame) {
            this.oscil *= Math.pow(0.9, this.tmod);
            if (!this.visible) {
                this.wrapper.set_visible(false);
                return;
            }
            this.wrapper.set_visible(this.ratio > 0.0);
            var wrapper2: h2d.Object<Dynamic> = this.wrapper;
            var shootX: Float = this.owner.get_shootX();
            var shootY: Float = this.owner.get_shootY();
            wrapper2.posChanged = true;
            wrapper2.x = shootX;
            wrapper2.posChanged = true;
            wrapper2.y = shootY;
            var grappling2: HSprite = this.grappling;
            grappling2.posChanged = true;
            grappling2.x = this.dir * (this.maxChainLength * this.ratio);
            var grappling3: HSprite = this.grappling;
            grappling3.posChanged = true;
            grappling3.scaleX = this.dir;
            if (this.tensionOverride != null) {
                cr = this.tensionOverride;
            } else {
                var102 = (this.maxChainLength * this.ratio - this.grapplingWid) / (this.maxChainLength - this.grapplingWid);
                cr = (var102 < 0.0 ? 0.0 : (var102 > 1.0 ? 1.0 : var102));
            }
            var lastX: Float = 0.0;
            var lastY: Float = 0.0;
            var curve: Float = (1.0 - cast(cr, Float)) * this.maxChainLength * 0.3;
            var partsLength: Int = this.parts.length;
            for (i in 0...partsLength) {
                cur = this.parts[i];
                r = i / (this.parts.length - 1);
                cur.posChanged = true;
                cur.x = this.dir * (this.maxChainLength * this.ratio - this.grapplingWid) * r;
                var134 = Math.sin(i * 0.7 + this.ftime) * 4.0 * this.oscil;
                var145 = Math.sin(i * (1.0 - cast(cr, Float))) * 13.0 * (1.0 - cast(cr, Float));
                cur.posChanged = true;
                cur.y = var134 + var145 * (1.0 - i / this.parts.length);
                curX = cur.x;
                curY = cur.y;
                var162 = Math.sqrt((curX - lastX) * (curX - lastX) + (curY - lastY) * (curY - lastY));
                if (!cur.destroyed && cur.lib != null && cur.groupName != null && cur.frameData != null) {
                    curFrameData = cur.frameData;
                    cur.rawTile.setPosition(curFrameData.x, curFrameData.y);
                    cur.rawTile.setSize(curFrameData.wid, curFrameData.hei);
                    realX2 = curFrameData.realX;
                    realY2 = curFrameData.realY;
                    realWid2 = curFrameData.realWid;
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
                    rawTileWidth = cur.rawTile.width;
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
                var239 = var162 / cur.rawTile.width;
                cur.posChanged = true;
                cur.scaleX = (var239 < 0.4 ? 0.4 : var239);
                var247 = Math.atan2(cur.y - lastY, cur.x - lastX);
                cur.posChanged = true;
                cur.rotation = var247;
                lastX = cur.x;
                lastY = cur.y;
            }
            if (this.enableOnionTrail && this.cd.fastCheck.exists(633339904)) {
                cd2 = this.cd;
                var256 = 0.02 * this.cd.baseFps;
                if (cd2.fastCheck.exists(771751936)) {
                    var44 = true;
                } else {
                    var263 = Math.ffloor(var256 * 1000.0) / 1000.0;
                    var46 = cd2._getCdObject(771751936);
                    if (var46 == null || !(var263 < var46.frames) || !false) {
                        if (var263 <= 0.0) {
                            if (var46 != null) {
                                cd2.cdList.remove(var46);
                                var46.frames = 0.0;
                                var46.cb = null;
                                cd2.fastCheck.remove(var46.k);
                            }
                        } else {
                            cd2.fastCheck.set(771751936, true);
                            if (var46 != null) {
                                var46.frames = var263;
                            } else {
                                cd2.cdList.push(new CdInst(771751936, var263));
                            }
                        }
                        if (null != null) {
                            if (var263 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var278 = cd2._getCdObject(771751936);
                                if (var278 == null) {
                                    throw 'cannot bind onComplete(${771751936}): cooldown ${771751936} isn\'t running';
                                }
                                var278.cb = null;
                            }
                        }
                    }
                    var44 = false;
                }
                var290 = !var44;
            } else {
                var290 = false;
            }
            if (var290) {
                sp = null;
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
                    this.owner._level.scroller.addChildAt(sp, Const.DP_ROOM_MAIN);
                    this.onions.push(sp);
                }
                grapplingLib = this.grappling.lib;
                grapplingGroupName = this.grappling.groupName;
                grapplingFrame = this.grappling.frame;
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
                        var343 = spLib2.currentGroup;
                    } else {
                        var343 = spLib2.groups.get(spGroupName);
                    }
                    sp.group = var343;
                    spLib = sp.lib;
                    spGroupName2 = sp.groupName;
                    if (spGroupName2 == null) {
                        var346 = spLib.currentGroup;
                    } else {
                        var346 = spLib.groups.get(spGroupName2);
                    }
                    if (var346 == null) {
                        var349 = null;
                    } else {
                        var349 = var346.frames[grapplingFrame];
                    }
                    sp.frameData = var349;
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
                grapplingX = this.grappling.x;
                wrapperX = this.wrapper.x;
                sp.x = grapplingX + wrapperX;
                sp.posChanged = true;
                grapplingY = this.grappling.y;
                wrapperY = this.wrapper.y;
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
            return;
        }
    }

    public override function update(): Void {
        var var15: Float;
        var var17: Bool;
        var var175: Float;
        var map3: LevelMap;
        var var194: Int;
        var var199: Int;
        var var232: Float;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var var292: CdInst;
        var var49: Bool;
        var var338: Float;
        var var341: CdInst;
        var var362: CdInst;
        var var378: Bool;
        var var390: Bool;
        var var396: Float;
        var var399: CdInst;
        var var420: CdInst;
        var var436: Bool;
        var lAudio2: LevelAudio;
        var loadCache2: hxd.res.Sound;
        var owner5: Entity;
        var owner2: Entity;
        var e1: Event;
        var var59: Bool;
        var var490: Float;
        var var493: CdInst;
        var var514: CdInst;
        var var530: Bool;
        var owner3: Entity;
        var owner6: Entity;
        var var562: Float;
        var var566: Bool;
        var owner7: Entity;
        var var571: Float;
        var var64: Bool;
        var owner8: Entity;
        var shootX: Float;
        var dir2: Int;
        var dir3: Float;
        var maxChainLength3: Float;
        var var580: Float;
        var ratio2: Float;
        var var583: Float;
        var owner9: Entity;
        var shootY: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var591: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var597: Float;
        var eHei: Float;
        var var601: Float;
        var var608: Float;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var617: Float;
        var owner10: Entity;
        var ownerShootX: Float;
        var dir4: Int;
        var dir5: Float;
        var maxChainLength2: Float;
        var var622: Float;
        var ratio3: Float;
        var var626: Float;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var633: Float;
        var owner11: Entity;
        var ownerShootY: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var67: Bool;
        var atkData2: tool.atk.AttackData;
        var cd7: Pkg_libs_Cooldown;
        var cdList3: Array<CdInst>;
        var k3: Int;
        var cd8: Pkg_libs_Cooldown;
        var cd9: Pkg_libs_Cooldown;
        var var695: Float;
        var var698: CdInst;
        var cdList4: Array<CdInst>;
        var var719: CdInst;
        var owner12: Entity;
        var owner13: Entity;
        var lAudio3: LevelAudio;
        var loadCache3: hxd.res.Sound;
        var owner14: Entity;
        var ownerShootX2: Float;
        var dir6: Int;
        var dir7: Float;
        var maxChainLength4: Float;
        var var754: Float;
        var ratio4: Float;
        var var757: Float;
        var owner15: Entity;
        var onBlockedBy2: ((Entity) -> Void);
        var owner16: Entity;
        var lAudio4: LevelAudio;
        var loadCache4: hxd.res.Sound;
        var owner17: Entity;
        var ownerShootX3: Float;
        var dir8: Int;
        var dir9: Float;
        var maxChainLength5: Float;
        var var782: Float;
        var ratio5: Float;
        var var785: Float;
        var owner18: Entity;
        var cd10: Pkg_libs_Cooldown;
        var cdList5: Array<CdInst>;
        var k4: Int;
        var cd11: Pkg_libs_Cooldown;
        var cd12: Pkg_libs_Cooldown;
        var var819: Float;
        var var822: CdInst;
        var cdList6: Array<CdInst>;
        var var843: CdInst;
        var hookedMob: en.Mob;
        var owner19: Entity;
        var hooked2: Entity;
        var var868: Float;
        var var870: Float;
        var var880: Float;
        var var895: Float;
        var var901: Bool;
        var var907: Float;
        var var911: Bool;
        var map5: LevelMap;
        var var937: Int;
        var hookedCy: Int;
        var var964: Bool;
        var x: Float;
        var var997: Int;
        var ownerShootX4: Float;
        var var1028: Null<Float>;
        super.update();
        this.speedMod = (this.owner.affects[24].length > 0 ? 0.05 : 1.0);
        var owner4: Entity = this.owner;
        if (owner4.life > 0 && !owner4.destroyed) {
            if (!this.owner.isUnconscious()) {
                if (this.owner.affects[23].length > 0) {
                    this.hookedSomeone = false;
                    this.hooked = null;
                }
            } else {
                this.hookedSomeone = false;
                this.hooked = null;
            }
        } else {
            this.destroyed = true;
            return;
        }
        if (this.cd.fastCheck.exists(633339904)) {
            var map2: LevelMap = this.owner._level.map;
            var var111: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0);
            var15 = this.owner.get_shootY();
            var15 /= 24.0;
            var var114: Int = Std.int(var15);
            var17 = var111 < 0 || var111 >= map2.wid || var114 < 0 || var114 >= map2.hei || map2.collisions[var111 + var114 * map2.wid] & 1 != 0;
        } else {
            var17 = false;
        }
        if (var17) {
            var map4: LevelMap = this.owner._level.map;
            var var138: Int = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) - 1;
            var15 = this.owner.get_shootY();
            var15 /= 24.0;
            var var141: Int = Std.int(var15);
            var17 = var138 < 0 || var138 >= map4.wid || var141 < 0 || var141 >= map4.hei || map4.collisions[var138 + var141 * map4.wid] & 1 != 0;
            if (!var17) {
                var175 = (Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) + 0.2) * 24.0 - this.owner.get_shootX();
                this.ratio = (var175 < 0.0 ? -var175 : var175) / this.maxChainLength;
            } else {
                map3 = this.owner._level.map;
                var194 = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) + 1;
                var199 = Std.int(this.owner.get_shootY() / 24.0);
                if (!(var194 < 0 || var194 >= map3.wid || var199 < 0 || var199 >= map3.hei || map3.collisions[var194 + var199 * map3.wid] & 1 != 0)) {
                    var232 = (Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0) + 0.8) * 24.0 - this.owner.get_shootX();
                    this.ratio = (var232 < 0.0 ? -var232 : var232) / this.maxChainLength;
                }
            }
            if (this.visible) {
                this.owner._level.fx.hooked(this, false);
            }
            if (this.audible) {
                this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio, this.owner.get_shootY(), 0.75, null, null);
            }
            var cd2: Pkg_libs_Cooldown = this.cd;
            for (var43 in cd2.cdList) {
                if (var43.k == 633339904) {
                    cdList2 = cast cd2.cdList;
                    cd2.cdList.remove(var43);
                    var43.frames = 0.0;
                    var43.cb = null;
                    k2 = var43.k;
                    cd2.fastCheck.remove(var43.k);
                    break;
                }
            }
            var cd3: Pkg_libs_Cooldown = this.cd;
            var var274: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
            var var277: CdInst = cd3._getCdObject(637534208);
            if (var277 == null || !(var274 < var277.frames) || !false) {
                if (var274 <= 0.0) {
                    if (var277 != null) {
                        cd3.cdList.remove(var277);
                        var277.frames = 0.0;
                        var277.cb = null;
                        cd3.fastCheck.remove(var277.k);
                    }
                } else {
                    cd3.fastCheck.set(637534208, true);
                    if (var277 != null) {
                        var277.frames = var274;
                    } else {
                        cd3.cdList.push(new CdInst(637534208, var274));
                    }
                }
                if (null != null) {
                    if (var274 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var292 = cd3._getCdObject(637534208);
                        if (var292 == null) {
                            throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                        }
                        var292.cb = null;
                    }
                }
            }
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
        if (!this.cd.fastCheck.exists(633339904) && this.ratio > 0.0 && this.ratio <= 0.05) {
            var cd4: Pkg_libs_Cooldown = this.cd;
            var15 = 99999.0 * this.cd.baseFps;
            if (cd4.fastCheck.exists(629145600)) {
                var49 = true;
            } else {
                var338 = Math.ffloor(var15 * 1000.0) / 1000.0;
                var341 = cd4._getCdObject(629145600);
                if (var341 == null || !(var338 < var341.frames) || !false) {
                    if (var338 <= 0.0) {
                        if (var341 != null) {
                            cd4.cdList.remove(var341);
                            var341.frames = 0.0;
                            var341.cb = null;
                            cd4.fastCheck.remove(var341.k);
                        }
                    } else {
                        cd4.fastCheck.set(629145600, true);
                        if (var341 != null) {
                            var341.frames = var338;
                        } else {
                            cd4.cdList.push(new CdInst(629145600, var338));
                        }
                    }
                    if (null != null) {
                        if (var338 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var362 = cd4._getCdObject(629145600);
                            if (var362 == null) {
                                throw 'cannot bind onComplete(${629145600}): cooldown ${629145600} isn\'t running';
                            }
                            var362.cb = null;
                        }
                    }
                }
                var49 = false;
            }
            var378 = !var49;
        } else {
            var378 = false;
        }
        if (var378) {
            this.ratio = 0.0;
            this.onRetractComplete(this.hookedSomeone);
            this.hookedSomeone = false;
        }
        if (!this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904)) {
            var cd5: Pkg_libs_Cooldown = this.cd;
            var15 = 99999.0 * this.cd.baseFps;
            if (cd5.fastCheck.exists(624951296)) {
                var390 = true;
            } else {
                var396 = Math.ffloor(var15 * 1000.0) / 1000.0;
                var399 = cd5._getCdObject(624951296);
                if (var399 == null || !(var396 < var399.frames) || !false) {
                    if (var396 <= 0.0) {
                        if (var399 != null) {
                            cd5.cdList.remove(var399);
                            var399.frames = 0.0;
                            var399.cb = null;
                            cd5.fastCheck.remove(var399.k);
                        }
                    } else {
                        cd5.fastCheck.set(624951296, true);
                        if (var399 != null) {
                            var399.frames = var396;
                        } else {
                            cd5.cdList.push(new CdInst(624951296, var396));
                        }
                    }
                    if (null != null) {
                        if (var396 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var420 = cd5._getCdObject(624951296);
                            if (var420 == null) {
                                throw 'cannot bind onComplete(${624951296}): cooldown ${624951296} isn\'t running';
                            }
                            var420.cb = null;
                        }
                    }
                }
                var390 = false;
            }
            var436 = !var390;
        } else {
            var436 = false;
        }
        if (var436) {
            if (this.audible) {
                lAudio2 = this.owner._level.lAudio;
                loadCache2 = (cast hxd.Res.get_loader().loadCache("sfx/active/active_hookpull.wav", hxd.res.Sound) : hxd.res.Sound);
                owner5 = this.owner;
                owner2 = this.owner;
                e1 = lAudio2.playEventAt(loadCache2, (owner5.cx + owner5.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, null, null, null);
                e1.holdWhile(this.isRetracting, false, 0.1, null);
            }
            this.onRetractStart();
        }
        if (this.maxChainLength * this.ratio >= this.maxChainLength * 0.9 && this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904)) {
            var cd6: Pkg_libs_Cooldown = this.cd;
            var var481: Float = 99999.0 * this.cd.baseFps;
            if (cd6.fastCheck.exists(620756992)) {
                var59 = true;
            } else {
                var490 = Math.ffloor(var481 * 1000.0) / 1000.0;
                var493 = cd6._getCdObject(620756992);
                if (var493 == null || !(var490 < var493.frames) || !false) {
                    if (var490 <= 0.0) {
                        if (var493 != null) {
                            cd6.cdList.remove(var493);
                            var493.frames = 0.0;
                            var493.cb = null;
                            cd6.fastCheck.remove(var493.k);
                        }
                    } else {
                        cd6.fastCheck.set(620756992, true);
                        if (var493 != null) {
                            var493.frames = var490;
                        } else {
                            cd6.cdList.push(new CdInst(620756992, var490));
                        }
                    }
                    if (null != null) {
                        if (var490 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var514 = cd6._getCdObject(620756992);
                            if (var514 == null) {
                                throw 'cannot bind onComplete(${620756992}): cooldown ${620756992} isn\'t running';
                            }
                            var514.cb = null;
                        }
                    }
                }
                var59 = false;
            }
            var530 = !var59;
        } else {
            var530 = false;
        }
        if (var530) {
            if (this.visible) {
                this.owner._level.fx.hookTension(this);
            }
            this.oscil = 0.6;
            this.onReachNothing();
        }
        if (this.cd.fastCheck.exists(633339904)) {
            for (e in this.targetGetter()) {
                owner3 = this.owner;
                if (e.canBeHitBy(this.owner) && e._team != this.owner._team) {
                    if (e.affects[3].length <= 0) {
                        owner6 = this.owner;
                        var562 = e.cx - this.owner.cx;
                        var566 = (var562 < 0.0 ? -var562 : var562) >= 15.0;
                    } else {
                        var566 = true;
                    }
                } else {
                    var566 = true;
                }
                if (!var566) {
                    owner7 = this.owner;
                    var571 = e.cy - this.owner.cy;
                    var64 = (var571 < 0.0 ? -var571 : var571) >= 5.0;
                } else {
                    var64 = true;
                }
                if (var64) {
                    continue;
                }
                owner8 = this.owner;
                shootX = this.owner.get_shootX();
                dir2 = this.dir;
                dir3 = this.dir;
                maxChainLength3 = this.maxChainLength;
                var580 = dir3 * this.maxChainLength;
                ratio2 = this.ratio;
                var583 = shootX + var580 * this.ratio;
                owner9 = this.owner;
                shootY = this.owner.get_shootY();
                eCx = e.cx;
                eCx2 = e.cx;
                eXr = e.xr;
                var591 = (eCx2 + e.xr) * 24.0;
                eCy = e.cy;
                eCy2 = e.cy;
                eYr = e.yr;
                var597 = (eCy2 + e.yr) * 24.0;
                eHei = e.hei;
                var601 = var597 - e.hei * 0.5;
                var608 = Math.sqrt((var591 - var583) * (var591 - var583) + (var601 - shootY) * (var601 - shootY));
                if (!(this.hookRadius + e.radius >= var608)) {
                    eCx3 = e.cx;
                    eCx4 = e.cx;
                    eXr2 = e.xr;
                    var617 = (eCx4 + e.xr) * 24.0;
                    owner10 = this.owner;
                    ownerShootX = this.owner.get_shootX();
                    dir4 = this.dir;
                    dir5 = this.dir;
                    maxChainLength2 = this.maxChainLength;
                    var622 = dir5 * this.maxChainLength;
                    ratio3 = this.ratio;
                    var626 = var617 - (ownerShootX + var622 * this.ratio);
                    eCx5 = e.cx;
                    eCx6 = e.cx;
                    eXr3 = e.xr;
                    var633 = (eCx6 + e.xr) * 24.0 - lastGrapX;
                    if ((var626 > 0.0 ? 1 : (var626 < 0.0 ? -1 : 0)) != (var633 > 0.0 ? 1 : (var633 < 0.0 ? -1 : 0)) && this.owner.get_shootY() >= (e.cy + e.yr) * 24.0 - e.hei) {
                        owner11 = this.owner;
                        ownerShootY = this.owner.get_shootY();
                        eCy3 = e.cy;
                        eCy4 = e.cy;
                        eYr2 = e.yr;
                        var67 = (eCy4 + e.yr) * 24.0 >= ownerShootY;
                    } else {
                        var67 = false;
                    }
                } else {
                    var67 = true;
                }
                if (var67) {
                    atkData2 = this.atkData;
                    tool.atk.AttackUtils.hit(this.atkData, e);
                    this.oscil = 1.0;
                    if (e.affects[6].length <= 0 && this.atkData.isSuccess() && this.atkData.hitResult != HitResult.Partial) {
                        cd7 = this.cd;
                        for (var674 in cd7.cdList) {
                            if (var674.k == 633339904) {
                                cdList3 = cast cd7.cdList;
                                cd7.cdList.remove(var674);
                                var674.frames = 0.0;
                                var674.cb = null;
                                k3 = var674.k;
                                cd7.fastCheck.remove(var674.k);
                                break;
                            }
                        }
                        cd8 = this.cd;
                        cd9 = this.cd;
                        var695 = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
                        var698 = cd8._getCdObject(637534208);
                        if (var698 == null || !(var695 < var698.frames) || !false) {
                            if (var695 <= 0.0) {
                                if (var698 != null) {
                                    cdList4 = cast cd8.cdList;
                                    cd8.cdList.remove(var698);
                                    var698.frames = 0.0;
                                    var698.cb = null;
                                    cd8.fastCheck.remove(var698.k);
                                }
                            } else {
                                cd8.fastCheck.set(637534208, true);
                                if (var698 != null) {
                                    var698.frames = var695;
                                } else {
                                    cd8.cdList.push(new CdInst(637534208, var695));
                                }
                            }
                            if (null != null) {
                                if (var695 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var719 = cd8._getCdObject(637534208);
                                    if (var719 == null) {
                                        throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                                    }
                                    var719.cb = null;
                                }
                            }
                        }
                        if (this.visible) {
                            owner12 = this.owner;
                            this.owner._level.fx.hooked(this, true);
                        }
                        if (this.audible) {
                            owner13 = this.owner;
                            lAudio3 = this.owner._level.lAudio;
                            loadCache3 = (cast hxd.Res.get_loader().loadCache("sfx/env/arrow_hit.wav", hxd.res.Sound) : hxd.res.Sound);
                            owner14 = this.owner;
                            ownerShootX2 = this.owner.get_shootX();
                            dir6 = this.dir;
                            dir7 = this.dir;
                            maxChainLength4 = this.maxChainLength;
                            var754 = dir7 * this.maxChainLength;
                            ratio4 = this.ratio;
                            var757 = ownerShootX2 + var754 * this.ratio;
                            owner15 = this.owner;
                            lAudio3.playEventAt(loadCache3, var757, this.owner.get_shootY(), null, null, null);
                        }
                        e.removeAllAffects(15);
                        this.hooked = e;
                        this.hookedSomeone = true;
                        this.onHook(this.hooked);
                    } else {
                        onBlockedBy2 = this.onBlockedBy;
                        this.onBlockedBy(e);
                        if (this.audible) {
                            owner16 = this.owner;
                            lAudio4 = this.owner._level.lAudio;
                            loadCache4 = (cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound);
                            owner17 = this.owner;
                            ownerShootX3 = this.owner.get_shootX();
                            dir8 = this.dir;
                            dir9 = this.dir;
                            maxChainLength5 = this.maxChainLength;
                            var782 = dir9 * this.maxChainLength;
                            ratio5 = this.ratio;
                            var785 = ownerShootX3 + var782 * this.ratio;
                            owner18 = this.owner;
                            lAudio4.playEventAt(loadCache4, var785, this.owner.get_shootY(), null, null, null);
                        }
                        cd10 = this.cd;
                        for (var797 in cd10.cdList) {
                            if (var797.k == 633339904) {
                                cdList5 = cast cd10.cdList;
                                cd10.cdList.remove(var797);
                                var797.frames = 0.0;
                                var797.cb = null;
                                k4 = var797.k;
                                cd10.fastCheck.remove(var797.k);
                                break;
                            }
                        }
                        cd11 = this.cd;
                        cd12 = this.cd;
                        var819 = Math.ffloor(0.06 * this.cd.baseFps * 1000.0) / 1000.0;
                        var822 = cd11._getCdObject(637534208);
                        if (var822 != null && var819 < var822.frames && false) {
                            continue;
                        }
                        if (var819 <= 0.0) {
                            if (var822 != null) {
                                cdList6 = cast cd11.cdList;
                                cd11.cdList.remove(var822);
                                var822.frames = 0.0;
                                var822.cb = null;
                                cd11.fastCheck.remove(var822.k);
                            }
                        } else {
                            cd11.fastCheck.set(637534208, true);
                            if (var822 != null) {
                                var822.frames = var819;
                            } else {
                                cd11.cdList.push(new CdInst(637534208, var819));
                            }
                        }
                        if (null != null) {
                            if (var819 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var843 = cd11._getCdObject(637534208);
                                if (var843 == null) {
                                    throw 'cannot bind onComplete(${637534208}): cooldown ${637534208} isn\'t running';
                                }
                                var843.cb = null;
                            }
                        }
                    }
                }
            }
        }
        if (this.hooked != null) {
            if (Std.is(this.hooked, en.Mob)) {
                hookedMob = (cast this.hooked : en.Mob);
            } else {
                hookedMob = null;
            }
            if (!(0.0 >= this.ratio)) {
                owner19 = this.owner;
                hooked2 = this.hooked;
                if (hooked2 == null) {
                    var868 = 99999.0;
                } else {
                    if (hooked2 == null) {
                        var870 = 99999.0;
                    } else {
                        var880 = owner19.cx + owner19.xr - (hooked2.cx + hooked2.xr);
                        var895 = owner19.cy + owner19.yr - 0.020833333333333332 * owner19.hei - (hooked2.cy + hooked2.yr - 0.020833333333333332 * hooked2.hei);
                        var870 = var880 * var880 + var895 * var895;
                    }
                    var868 = Math.sqrt(var870);
                }
                var901 = var868 <= 2.0;
            } else {
                var901 = true;
            }
            if (!var901) {
                var907 = this.hooked.cy - this.owner.cy;
                var911 = (var907 < 0.0 ? -var907 : var907) >= 2.0;
            } else {
                var911 = true;
            }
            if (var911) {
                this.hooked = null;
            } else {
                if (this.hooked.affects[15].length > 0) {
                    this.hooked = null;
                } else {
                    map5 = this.owner._level.map;
                    var937 = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0);
                    hookedCy = this.hooked.cy;
                    if (var937 < 0 || var937 >= map5.wid || hookedCy < 0 || hookedCy >= map5.hei || map5.collisions[var937 + hookedCy * map5.wid] & 1 != 0 && (hookedMob == null || hookedMob != null && !hookedMob.get_flying())) {
                        this.hooked = null;
                    } else {
                        if (hookedMob != null) {
                            if (hookedMob._infos == null) {
                                hookedMob._infos = Data.mob.byId.get(hookedMob.type);
                            }
                            var964 = hookedMob._infos.props.cannotBeHooked == true;
                        } else {
                            var964 = false;
                        }
                        if (var964) {
                            x = this.hooked.get_shootX() - this.dir * this.maxChainLength * this.ratio;
                            this.owner.cx = Std.int(x / 24.0);
                            this.owner.xr = (x - this.owner.cx * 24) / 24.0;
                        } else {
                            var997 = Std.int((this.owner.get_shootX() + this.dir * this.maxChainLength * this.ratio) / 24.0);
                            this.hooked.cx = var997;
                            ownerShootX4 = this.owner.get_shootX();
                            this.hooked.xr = (ownerShootX4 + this.dir * this.maxChainLength * this.ratio - this.hooked.cx * 24) / 24.0;
                        }
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(637534208) && !this.cd.fastCheck.exists(633339904) || this.hooked != null) {
            var1028 = cast 1;
        } else {
            var1028 = null;
        }
        this.tensionOverride = var1028;
    }

}
