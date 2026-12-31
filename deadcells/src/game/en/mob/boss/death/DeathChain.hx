// This file has been completely decompiled.
package en.mob.boss.death;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

import cine.EnterDeathArena;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import light.LightedLayers;
import level.LevelAudio.Event;

class DeathCustomChain extends tool.Chain {
    public function new() {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super(Assets.gameElements, "RottingCorps", false, null, 1);
        var hSprite: HSprite = new HSprite(Assets.gameElements, "RottingCorps", 0);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        var iPoint: h2d.col.IPoint;
        if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
            var frameData: FrameData = hSprite.frameData;
            hSprite.rawTile.setPosition(frameData.x, frameData.y);
            hSprite.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot3: SpritePivot = hSprite.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(hSprite.pivot.coordX + realX2);
                iPoint.y = -Std.int(hSprite.pivot.coordY + realY2);
            } else {
                var pivot4: SpritePivot = hSprite.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(realWid * hSprite.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * hSprite.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = hSprite.rawTile.width;
            var rawTileHeight: Float = hSprite.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot5: SpritePivot = hSprite.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                iPoint.x = -Std.int(hSprite.pivot.coordX);
                iPoint.y = -Std.int(hSprite.pivot.coordY);
            } else {
                var pivot6: SpritePivot = hSprite.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * hSprite.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                }
            }
        }
        hSprite.rawTile.dx = iPoint.x;
        hSprite.rawTile.dy = iPoint.y;
        this.segmentLength = Std.int(hSprite.rawTile.width + this.offsetX);
    }

    public override function changeLevel(level_: pr.Level, layer: Null<Int>): Void {
        super.changeLevel(level_, layer);
        level_.scroller.under(this.chainSpriteBatch);
    }
}

class DeathChain extends Entity {
    @:generated public static var __eclids: Array<Int> = [58884, 38538];

    @:s public var target: Entity;
    @:s public var originX: Float;
    @:s public var originY: Float;
    @:s public var targetReached: Bool = false;
    @:s public var active: Bool = true;
    public var gameCine: GameCinematic;
    public var chainGrabSprite: HSprite = null;
    public var chain: en.mob.boss.death.DeathChain.DeathCustomChain;

    public function new(lvl: pr.Level, x: Float, y: Float, parent: en.mob.boss.death.Death, target: Entity, gameCine: GameCinematic) {
        super(lvl, 0, 0);
        this.target = target;
        this.parent = parent;
        this.gameCine = gameCine;
        this.originX = x;
        this.originY = y;
        super.set_team(this._level.teamMob);
        super.disableAllPhysics();
        this.setPosPixel(x, y);
        this.radius = 12.0;
        this.hei = 0.0;
        this.isAlwaysUpdated = true;
    }

    public function get_parentDeath(): en.mob.boss.death.Death {
        return (cast this.parent : en.mob.boss.death.Death);
    }

    public override function init(): Void {
        super.init();
        this.chain = new en.mob.boss.death.DeathChain.DeathCustomChain();
        this.chain.canCollide = false;
        this.chain.gravity = 0.0;
        this.chain.mode = tool.ChainMode.InverseKinematic;
        this.chain.init(this._level, 1, this, this.gameCine != null ? Const.DP_FOREGROUND_FX : Const.DP_ROOM_MAIN);
        this.chain.getEndX = () -> this.originX;
        this.chain.getEndY = () -> this.originY;
        this.chain.getStartX = function(): Float {
        var a: Float = Math.atan2(this.originY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.originX - (this.cx + this.xr) * 24.0);
        return (this.cx + this.xr) * 24.0 + Math.cos(a) * this.radius;
    };
        this.chain.getStartY = function(): Float {
        var a: Float = Math.atan2(this.originY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.originX - (this.cx + this.xr) * 24.0);
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(a) * this.radius;
    };
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        var e: Event = audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/env/purpleDLC_DeathChain_LoopChain.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(() -> !this.targetReached, true, 0.1, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var value: Null<Float> = 0.5;
        var value2: Null<Float> = 0.5;
        var dpForegroundFx: Null<Int> = (this.gameCine != null ? Const.DP_FOREGROUND_FX : Const.DP_ROOM_MAIN);
        super.initSprite(assetsGameElements, "RottingHand", value, value2, dpForegroundFx, null, null, null);
        this._level.scroller.under(this.spr);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.chain != null) {
            this.chain.dispose();
            this.chain = null;
        }
        if (this.target != null) {
            this.target.removeAllAffects(15);
        }
        if (this.chainGrabSprite != null) {
            var chainGrabSprite: HSprite = this.chainGrabSprite;
            if (chainGrabSprite != null && chainGrabSprite.parent != null) {
                chainGrabSprite.parent.removeChild(chainGrabSprite);
            }
            this.chainGrabSprite = null;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.gameCine == null && (this.parent == null || this.parent.life <= 0) || this.target == null || this.target.life <= 0) {
            super.destroy();
        }
        if (!this.active) {
            return;
        }
        if (!this.targetReached) {
            var target3: Entity = this.target;
            var value: Float;
            if (target3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                value2 = (this.cx + this.xr) * 24.0;
                var value3: Float;
                value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value4: Float;
                value4 = (target3.cx + target3.xr) * 24.0;
                var value5: Float;
                value5 = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5;
                value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
            }
            var a: Float;
            var speed: Float;
            if (value <= 24.0) {
                this.targetReached = true;
                this.dx = 0.0;
                this.dy = 0.0;
                var target2: Entity = this.target;
                a = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5), (this.cx + this.xr) * 24.0 - (target2.cx + target2.xr) * 24.0);
                this.setPosPixel(this.target.spr.x + Math.cos(a) * 12.0, this.target.spr.y - this.target.hei * 0.5 + Math.sin(a) * 12.0);
                var firstTimeCaught: Bool = this.parent == null || this.get_parentDeath().onHeroCaughtByChain();
                if (this.gameCine != null) {
                    this.gameCine.cm.signal("heroCaught");
                }
                if (firstTimeCaught) {
                    this.chainGrabSprite = new HSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "fx_AdelechainGrab");
                    var chainGrabSpritePivot: SpritePivot = this.chainGrabSprite.pivot;
                    chainGrabSpritePivot.centerFactorX = 0.5;
                    chainGrabSpritePivot.centerFactorY = 1.0;
                    chainGrabSpritePivot.usingFactor = true;
                    chainGrabSpritePivot.isUndefined = false;
                    var chainGrabSprite2: HSprite = this.chainGrabSprite;
                    chainGrabSprite2.x = this.target.spr.x;
                    chainGrabSprite2.y = this.target.spr.y + 72.0;
                    var chainGrabSprite3: HSprite = this.chainGrabSprite;
                    chainGrabSprite3.scaleX = (this.target.dir > 0 ? 1.0 : -1.0);
                    if (this.gameCine != null && Std.is(this.gameCine, EnterDeathArena)) {
                        this.chainGrabSprite.setFrame(this.chainGrabSprite.group.frames.length - 1);
                    } else {
                        var play: AnimManager = this.chainGrabSprite.get_anim().play("fx_AdelechainGrab", null, null);
                        if (!play.destroyed && play.stack.length > 0) {
                            play.stack[play.stack.length - 1].speed = 0.5;
                        }
                        play.stopOnLastFrame();
                    }
                    this._level.scroller.addChildAt(this.chainGrabSprite, this.gameCine != null ? Const.DP_FOREGROUND_FX : Const.DP_ROOM_MAIN_FX);
                }
            } else {
                var target4: Entity = this.target;
                if (target4 == null) {
                    a = 0.0;
                } else {
                    a = Math.atan2((target4.cy + target4.yr) * 24.0 - target4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target4.cx + target4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var target5: Entity = this.target;
                var value6: Float;
                if (target5 == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float = (this.cx + this.xr) * 24.0;
                    var value8: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value9: Float = (target5.cx + target5.xr) * 24.0;
                    var value10: Float = (target5.cy + target5.yr) * 24.0 - target5.hei * 0.5;
                    value6 = Math.sqrt((value7 - value9) * (value7 - value9) + (value8 - value10) * (value8 - value10));
                }
                var value11: Float = value6 / 240.0;
                speed = (value11 < 0.7 ? 0.7 : (value11 > 1.5 ? 1.5 : value11));
                this.dx = speed * Math.cos(a);
                this.dy = speed * Math.sin(a);
                var dir: Int = (((this.cx + this.xr) * 24.0 - this.originX > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir) {
                    this.onDirChange(dir);
                }
                @:bypassAccessor this.dir = dir;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.chain != null) {
            this.chain.tense();
            this.chain.update();
        }
        if (this.dx != 0.0 || this.dy != 0.0) {
            var spr2: HSprite = this.spr;
            var rotation: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.originY, (this.cx + this.xr) * 24.0 - this.originX);
            spr2.rotation = rotation;
            if (Math.PI / 2.0 < this.spr.rotation) {
                var spr3: HSprite;
                spr3 = this.spr;
                spr3.rotation -= Math.PI;
            } else {
                var sprRotation: Float;
                sprRotation = this.spr.rotation;
                if (sprRotation < -Math.PI / 2.0) {
                    var spr4: HSprite;
                    spr4 = this.spr;
                    spr4.rotation += Math.PI;
                }
            }
        }
        if (this.active && this.target != null && this.chainGrabSprite != null) {
            var target: Entity = this.target;
            var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((target.cy + target.yr) * 24.0 - target.hei * 0.5), (this.cx + this.xr) * 24.0 - (target.cx + target.xr) * 24.0);
            this.setPosPixel(this.target.spr.x + Math.cos(a) * 12.0, this.target.spr.y - this.target.hei * 0.5 + Math.sin(a) * 12.0);
            var chainGrabSprite: HSprite = this.chainGrabSprite;
            chainGrabSprite.x = this.target.spr.x;
            chainGrabSprite.y = this.target.spr.y + 72.0;
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        if (this.spr != null) {
            var spr: HSprite = this.spr;
            var targetSprPosX: Float = super.get_targetSprPosX();
            var targetSprPosY: Float = super.get_targetSprPosY();
            spr.x = targetSprPosX;
            spr.y = targetSprPosY;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return DeathChain.__eclids;
    }
}
