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
        super(Assets.gameElements, "RottingCorps", false, null, 1);
        var hSprite: HSprite = new HSprite(Assets.gameElements, "RottingCorps", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var var26: h2d.col.IPoint;
        if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
            var frameData2: FrameData = hSprite.frameData;
            hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
            hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var26 = new h2d.col.IPoint();
            if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                var26.x = -Std.int(hSprite.pivot.coordX + realX2);
                var26.y = -Std.int(hSprite.pivot.coordY + realY2);
            } else {
                if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                    var26.x = -Std.int(realWid2 * hSprite.pivot.centerFactorX + realX2);
                    var26.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = hSprite.rawTile.width;
            var rawTileHeight: Float = hSprite.rawTile.height;
            var26 = new h2d.col.IPoint();
            if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                var26.x = -Std.int(hSprite.pivot.coordX);
                var26.y = -Std.int(hSprite.pivot.coordY);
            } else {
                if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                    var26.x = -Std.int(rawTileWidth * hSprite.pivot.centerFactorX);
                    var26.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                }
            }
        }
        hSprite.rawTile.dx = var26.x;
        hSprite.rawTile.dy = var26.y;
        this.segmentLength = Std.int(hSprite.rawTile.width + this.offsetX);
    }

    public override function changeLevel(level_: pr.Level, layer: Null<Int>): Void {
        super.changeLevel(level_, layer);
        level_.scroller.under(this.chainSpriteBatch);
    }
}

class DeathChain extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(DeathChain);
    public static var __eclids: Array<Int> = [58884, 38538];

    public var target: Entity;
    public var originX: Float;
    public var originY: Float;
    public var targetReached: Bool;
    public var active: Bool;
    public var gameCine: GameCinematic;
    public var chainGrabSprite: HSprite;
    public var chain: en.mob.boss.death.DeathChain.DeathCustomChain;

    public function new(lvl: pr.Level, x: Float, y: Float, parent: en.mob.boss.death.Death, target: Entity, gameCine: GameCinematic) {
        this.chainGrabSprite = null;
        this.active = true;
        this.targetReached = false;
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
        var chain2: en.mob.boss.death.DeathChain.DeathCustomChain = this.chain;
        var var6: pr.Level = this._level;
        var var9: Null<Int>;
        if (this.gameCine != null) {
            var9 = Const.DP_FOREGROUND_FX;
        } else {
            var9 = Const.DP_ROOM_MAIN;
        }
        chain2.init(var6, 1, this, var9);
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
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var e: Event = audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/env/purpleDLC_DeathChain_LoopChain.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(() -> !this.targetReached, true, 0.1, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var6: Null<Float> = 0.5;
        var var7: Null<Float> = 0.5;
        var var8: Null<Int>;
        if (this.gameCine != null) {
            var8 = Const.DP_FOREGROUND_FX;
        } else {
            var8 = Const.DP_ROOM_MAIN;
        }
        super.initSprite(assetsGameElements, "RottingHand", var6, var7, var8, null, null, null);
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
            var chainGrabSprite2: HSprite = this.chainGrabSprite;
            if (chainGrabSprite2 != null && chainGrabSprite2.parent != null) {
                chainGrabSprite2.parent.removeChild(chainGrabSprite2);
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
            var var9: Float;
            if (target3 == null) {
                var9 = 99999.0;
            } else {
                var var58: Float;
                var58 = (this.cx + this.xr) * 24.0;
                var var66: Float;
                var66 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var var72: Float;
                var72 = (target3.cx + target3.xr) * 24.0;
                var var80: Float;
                var80 = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5;
                var9 = Math.sqrt((var58 - var72) * (var58 - var72) + (var66 - var80) * (var66 - var80));
            }
            var a: Float;
            var speed: Float;
            if (var9 <= 24.0) {
                this.targetReached = true;
                this.dx = 0.0;
                this.dy = 0.0;
                var target2: Entity;
                target2 = this.target;
                a = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5), (this.cx + this.xr) * 24.0 - (target2.cx + target2.xr) * 24.0);
                this.setPosPixel(this.target.spr.x + Math.cos(a) * 12.0, this.target.spr.y - this.target.hei * 0.5 + Math.sin(a) * 12.0);
                var firstTimeCaught: Bool;
                firstTimeCaught = this.parent == null || this.get_parentDeath().onHeroCaughtByChain();
                if (this.gameCine != null) {
                    this.gameCine.cm.signal("heroCaught");
                }
                if (firstTimeCaught) {
                    this.chainGrabSprite = new HSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "fx_AdelechainGrab", 0, null);
                    var chainGrabSpritePivot: SpritePivot;
                    chainGrabSpritePivot = this.chainGrabSprite.pivot;
                    chainGrabSpritePivot.centerFactorX = 0.5;
                    chainGrabSpritePivot.centerFactorY = 1.0;
                    chainGrabSpritePivot.usingFactor = true;
                    chainGrabSpritePivot.isUndefined = false;
                    var chainGrabSprite2: HSprite;
                    chainGrabSprite2 = this.chainGrabSprite;
                    chainGrabSprite2.posChanged = true;
                    chainGrabSprite2.x = this.target.spr.x;
                    chainGrabSprite2.posChanged = true;
                    chainGrabSprite2.y = this.target.spr.y + 72.0;
                    var chainGrabSprite3: HSprite;
                    chainGrabSprite3 = this.chainGrabSprite;
                    chainGrabSprite3.posChanged = true;
                    chainGrabSprite3.scaleX = (this.target.dir > 0 ? 1.0 : -1.0);
                    if (this.gameCine != null && Std.is(this.gameCine, EnterDeathArena)) {
                        this.chainGrabSprite.setFrame(this.chainGrabSprite.group.frames.length - 1);
                    } else {
                        var play2: AnimManager;
                        play2 = this.chainGrabSprite.get_anim().play("fx_AdelechainGrab", null, null);
                        if (!play2.destroyed && play2.stack.length > 0) {
                            play2.stack[play2.stack.length - 1].speed = 0.5;
                        }
                        play2.stopOnLastFrame();
                    }
                    var scroller2: LightedLayers;
                    scroller2 = this._level.scroller;
                    var chainGrabSprite4: HSprite;
                    chainGrabSprite4 = this.chainGrabSprite;
                    var var191: Int;
                    if (this.gameCine != null) {
                        var191 = Const.DP_FOREGROUND_FX;
                    } else {
                        var191 = Const.DP_ROOM_MAIN_FX;
                    }
                    scroller2.addChildAt(chainGrabSprite4, var191);
                }
            } else {
                var target4: Entity;
                target4 = this.target;
                if (target4 == null) {
                    a = 0.0;
                } else {
                    a = Math.atan2((target4.cy + target4.yr) * 24.0 - target4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target4.cx + target4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var target5: Entity;
                target5 = this.target;
                var var230: Float;
                if (target5 == null) {
                    var230 = 99999.0;
                } else {
                    var var236: Float;
                    var236 = (this.cx + this.xr) * 24.0;
                    var var246: Float;
                    var246 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var252: Float;
                    var252 = (target5.cx + target5.xr) * 24.0;
                    var var261: Float;
                    var261 = (target5.cy + target5.yr) * 24.0 - target5.hei * 0.5;
                    var230 = Math.sqrt((var236 - var252) * (var236 - var252) + (var246 - var261) * (var246 - var261));
                }
                var var270: Float;
                var270 = var230 / 240.0;
                speed = (var270 < 0.7 ? 0.7 : (var270 > 1.5 ? 1.5 : var270));
                this.dx = speed * Math.cos(a);
                this.dy = speed * Math.sin(a);
                var var288: Int;
                var288 = (((this.cx + this.xr) * 24.0 - this.originX > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var288) {
                    this.onDirChange(var288);
                }
                this.dir = var288;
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
            var var37: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.originY, (this.cx + this.xr) * 24.0 - this.originX);
            spr2.posChanged = true;
            spr2.rotation = var37;
            if (Math.PI / 2.0 < this.spr.rotation) {
                var spr3: HSprite;
                spr3 = this.spr;
                spr3.posChanged = true;
                spr3.rotation -= Math.PI;
            } else {
                var sprRotation: Float;
                sprRotation = this.spr.rotation;
                if (sprRotation < -Math.PI / 2.0) {
                    var spr4: HSprite;
                    spr4 = this.spr;
                    spr4.posChanged = true;
                    spr4.rotation += Math.PI;
                }
            }
        }
        if (this.active && this.target != null && this.chainGrabSprite != null) {
            var target2: Entity = this.target;
            var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5), (this.cx + this.xr) * 24.0 - (target2.cx + target2.xr) * 24.0);
            this.setPosPixel(this.target.spr.x + Math.cos(a) * 12.0, this.target.spr.y - this.target.hei * 0.5 + Math.sin(a) * 12.0);
            var chainGrabSprite2: HSprite = this.chainGrabSprite;
            chainGrabSprite2.posChanged = true;
            chainGrabSprite2.x = this.target.spr.x;
            chainGrabSprite2.posChanged = true;
            chainGrabSprite2.y = this.target.spr.y + 72.0;
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            var targetSprPosX: Float = super.get_targetSprPosX();
            var targetSprPosY: Float = super.get_targetSprPosY();
            spr2.posChanged = true;
            spr2.x = targetSprPosX;
            spr2.posChanged = true;
            spr2.y = targetSprPosY;
        }
    }

    public override function getCLID(): Int {
        return DeathChain.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.target);
        var originX2: Float = this.originX;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), originX2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, originX2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var originY2: Float = this.originY;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), originY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, originY2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var60: Int = (this.targetReached ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out4.b);
        var pos2: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos2 + 1;
        b2[pos2] = var60;
        var var70: Int = (this.active ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out5.b);
        var pos3: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos3 + 1;
        b3[pos3] = var70;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("originX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("originY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("targetReached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("active");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(DeathChain.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.targetReached = false;
        this.active = true;
        this.chainGrabSprite = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.target = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.originX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.originY = float2;
        this.targetReached = __ctx.input.get(__ctx.inPos++) != 0;
        this.active = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return DeathChain.__eclids;
    }
}
