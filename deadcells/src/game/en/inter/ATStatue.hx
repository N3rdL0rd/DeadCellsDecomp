// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Mob as Pkg_level_LevelTypes_Mob;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.NormalMap;
import shader.Stone;

class ATStatue extends Entity {
    @:generated public static var __eclids: Array<Int> = [51765, 38538];

    @:s public var lMob: Pkg_level_LevelTypes_Mob;
    @:s public var cont: Float;
    @:s public var brig: Float;
    @:s public var isReleased: Bool;
    @:s public var canBeReleased: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, lMob: Pkg_level_LevelTypes_Mob) {
        super(lvl, x, y);
        this.lMob = lMob;
        this.baseWeight = 0.0;
        this.brig = 3.0;
        this.cont = 1.25;
        this.canBeReleased = true;
        if ((cast Data.mob.byId.get(lMob.kind) : Rows.MobRow).genTags & 1 << (cast(1, Int)) != 0) {
            super.disableAllPhysics();
        }
        this.colLayer = 0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "destroy") {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var dir: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.spr = Assets.getSprMob(this.lMob.kind, false);
        if (this.spr == null) {
            throw this.lMob.kind + " is not handled for ATStatue";
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var sprLib: SpriteLib = this.spr.lib;
        var rtFirstFrame = 0;
        if (rtFirstFrame >= 0 && sprLib.groups.exists("atkA") && (sprLib.groups.get("atkA") : LibGroup).frames.length > rtFirstFrame) {
            var spr2: HSprite = this.spr;
            var rtLibA:SpriteLib = null;
            var rtFrameA = 0;
            if (rtLibA != null) {
                if (rtLibA.pages == null || rtLibA.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = rtLibA;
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
            if ("atkA" != spr2.groupName) {
                spr2.groupName = "atkA";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName2: String;
                groupName2 = spr2.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                spr2.group = currentGroup;
                var lib2: SpriteLib;
                lib2 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtFrameA]);
                spr2.frameData = frame;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($rtFrameA)';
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
                spr2.setFrame(rtFrameA);
            } else {
                spr2.setEmptyTexture();
            }
        }
        var spr3: HSprite = this.spr;
        var rtRandom:Int->Int = Std.random;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
            var rtLibB:SpriteLib = null;
            var groupName4: String = spr3.groupName;
            var rtRandom2: ((Int) -> Int) = (rtRandom == null ? Std.random : rtRandom);
            var lib4: SpriteLib = spr3.lib;
            var rtFirstB = 0;
            if (groupName4 == null || rtFirstB < 0 || !lib4.groups.exists(groupName4) || (lib4.groups.get(groupName4) : LibGroup).frames.length <= rtFirstB) {
                throw "Unknown group " + groupName4;
            }
            var currentGroup3: LibGroup = (groupName4 == null ? lib4.currentGroup : lib4.groups.get(groupName4));
            var n: Int = (rtRandom2 == null ? Std.random : rtRandom2)(currentGroup3.frames.length);
            if (rtLibB != null) {
                if (rtLibB.pages == null || rtLibB.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName4 == null) {
                    spr3.groupName = null;
                    spr3.group = null;
                    spr3.frameData = null;
                }
                if (spr3.allocated && spr3.lib != null) {
                    spr3.lib.removeChild(spr3);
                }
                spr3.lib = rtLibB;
                if (spr3.allocated) {
                    spr3.lib.addChild(spr3);
                }
                if (spr3.pivot.isUndefined) {
                    var pivot3: SpritePivot;
                    pivot3 = spr3.pivot;
                    pivot3.centerFactorX = spr3.lib.defaultCenterX;
                    pivot3.centerFactorY = spr3.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (groupName4 != null && groupName4 != spr3.groupName) {
                spr3.groupName = groupName4;
            }
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
                var lib5: SpriteLib;
                lib5 = spr3.lib;
                var groupName5: String;
                groupName5 = spr3.groupName;
                var currentGroup4: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                spr3.group = currentGroup4;
                var lib6: SpriteLib;
                lib6 = spr3.lib;
                var groupName6: String;
                groupName6 = spr3.groupName;
                var currentGroup5: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                var frame2: FrameData = (currentGroup5 == null ? null : currentGroup5.frames[n]);
                spr3.frameData = frame2;
                if (spr3.frameData == null) {
                    throw 'Unknown frame: ${spr3.groupName}($n)';
                }
                if (spr3.rawTile == null) {
                    spr3.rawTile = spr3.lib.pages[spr3.frameData.page].clone();
                } else {
                    spr3.rawTile.setTexture(spr3.lib.pages[spr3.frameData.page].innerTex);
                }
                if (spr3.lastPage != spr3.frameData.page && spr3.onPageChange != null) {
                    spr3.onPageChange();
                }
                spr3.lastPage = spr3.frameData.page;
                spr3.setFrame(n);
            } else {
                spr3.setEmptyTexture();
            }
        }
        this.spr.get_anim().stopWithoutStateAnims(null, null);
        (cast this.spr.addShader(new Stone(this.cont, this.brig)) : Stone);
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_BACK);
        if (this.lMob.kind == "Shielder") {
            var sprPivot2: SpritePivot = this.spr.pivot;
            sprPivot2.centerFactorX = 0.5;
            sprPivot2.centerFactorY = 1.0;
            sprPivot2.usingFactor = true;
            sprPivot2.isUndefined = false;
        }
        this.nrmShader = (cast this.spr.getShader(NormalMap) : NormalMap);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        var spr4: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null && spr4.frameData != null) {
            var frameData2: FrameData = spr4.frameData;
            spr4.rawTile.setPosition(frameData2.x, frameData2.y);
            spr4.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var rtPivot = spr4.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                iPoint.x = -Std.int(spr4.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr4.pivot.coordY + realY2);
            } else {
                var rtPivot = spr4.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * spr4.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr4.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr4.rawTile.width;
            var rawTileHeight: Float = spr4.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var rtPivot = spr4.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                iPoint.x = -Std.int(spr4.pivot.coordX);
                iPoint.y = -Std.int(spr4.pivot.coordY);
            } else {
                var rtPivot = spr4.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr4.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr4.pivot.centerFactorY);
                }
            }
        }
        spr4.rawTile.dx = iPoint.x;
        spr4.rawTile.dy = iPoint.y;
        this.hei = spr4.rawTile.height;
        var spr5: HSprite = this.spr;
        var iPoint2: h2d.col.IPoint;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var rtPivot = spr5.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                iPoint2.x = -Std.int(spr5.pivot.coordX + realX3);
                iPoint2.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                var rtPivot = spr5.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr5.rawTile.width;
            var rawTileHeight2: Float = spr5.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var rtPivot = spr5.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                iPoint2.x = -Std.int(spr5.pivot.coordX);
                iPoint2.y = -Std.int(spr5.pivot.coordY);
            } else {
                var rtPivot = spr5.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * spr5.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = iPoint2.x;
        spr5.rawTile.dy = iPoint2.y;
        this.radius = spr5.rawTile.width >> 1;
    }

    public function release(): Void {
        this.isReleased = true;
        this._level.cm.__beginNewQueue();
        this._level.cm.__add(function() { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/temple_enmpop.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null); }, 0, null);
        this._level.cm.__add(function() {
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getCeilY(this.cx, this.cy, null, null) * 24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
        }, 0, null);
        this._level.cm.__add(function() {}, 100, null);
        this._level.cm.__add(function() {
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getCeilY(this.cx, this.cy, null, null) * 24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
        }, 0, null);
        this._level.cm.__add(function() {}, 100, null);
        this._level.cm.__add(function() {
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getCeilY(this.cx, this.cy, null, null) * 24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
        }, 0, null);
        this._level.cm.__add(function() {}, 100, null);
        this._level.cm.__add(function() {}, 200, null);
        this._level.cm.__add(() -> this._level.viewport.shakeS(0.0, 0.5, 0.3), 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, null), 0, null);
        this._level.cm.__add(function() {
        Tweenie.inlineL357(this.tw, function(): Dynamic { return this.sprAlpha; }, function(_setV: Dynamic): Void { this.set_sprAlpha(cast(_setV, Float)); }, null, 0.0, 200.0);
    }, 0, null);
        this._level.cm.__add(function() {
        this.isReleased = true;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(52428800, 0.2 * this.cd.baseFps, false);
        var attachMob: en.Mob = this._level.attachMob(this.lMob);
        attachMob.setPosCase(this.cx, this.cy, null, null);
        var dir: Int = (this.dir >= 0 ? 1 : -1);
        if (attachMob.onDirChange != null && attachMob.dir != dir) {
            attachMob.onDirChange(dir);
        }
        @:bypassAccessor attachMob.dir = dir;
        attachMob.hidden = false;
        attachMob.enableRepelling();
        attachMob.visible = true;
    }, 0, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.atManager == null) {
            throw "There is not Ancient Temple Manager running";
        }
        if (this.canBeReleased && !this.isReleased && this._level.atManager.isOpened) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value < 10.0) {
                this.release();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ATStatue.__eclids;
    }
}
