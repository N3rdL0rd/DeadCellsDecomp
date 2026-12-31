// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GroundPart extends Entity {
    @:generated public static var __eclids: Array<Int> = [45246, 38538];

    @:s public var bounces: Int;
    @:s public var rot: Float;
    @:s public var scaleFade: Float;
    @:s public var canDamage: Bool;
    @:s public var isWood: Bool;
    @:s public var canHit: Bool;
    @:s public var source: Entity;

    public function new(lvl: pr.Level, cx: Int, cy: Int, _source: Entity, fastDestroy: Null<Bool> = false, _isWood: Bool = false) {
        super(lvl, cx, cy);
        this.canDamage = true;
        this.bounces = 1 + Std.random(2);
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.radius = 12.0;
        this.hei = 12.0;
        this.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.dy = -0.1 + Math.random() * 0.4;
        this.frict = 0.85 + Math.random() * 0.07000000000000006;
        this.sprScaleX = this.sprScaleY = 0.8 + Math.random() * 0.30000000000000004;
        this.rot = (0.1 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
        this.isWood = _isWood;
        this.source = _source;
        this.scaleFade = 0.98 + Math.random() * 0.0050000000000000044;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(400556032, Math.random() * 0.3 * cd3.baseFps, false);
        if (!cast(fastDestroy, Bool)) {
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            cd4._setF(132120576, (10.0 + Math.random() * 5.0) * cd5.baseFps, false);
        } else {
            var cd6: tool.Cooldown = this.cd;
            var cd7: tool.Cooldown = this.cd;
            cd6._setF(132120576, (0.5 + Math.random() * 0.5) * cd7.baseFps, false);
        }
        this.detectsWater = false;
        this.hasGravity = true;
        this.colLayer = 32;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        super.initSprite(Assets.gameElements, (this.isWood ? "woodPart" : "groundPart"), 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spr2: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName2: String = spr2.groupName;
            var var17: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib2: SpriteLib = spr2.lib;
            var firstFrame:Int = 0;
                if (groupName2 == null || firstFrame < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName2;
            }
            var var57: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2));
            var var62: Int = (var17 == null ? Std.random : var17)(var57.frames.length);
                        spr2.set(overrideLib, groupName2, var62);
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var var57: Bool;
        if (this.canDamage) {
            var cd2: tool.Cooldown = this.cd;
            var var39: Int = 402653184 | (e.__uid & 2097151);
            var var40: Float = 0.5 * this.cd.baseFps;
            var var13: Bool;
            if (cd2.fastCheck.exists(var39)) {
                var13 = true;
            } else {
                cd2._setF(var39, var40, false);
                var13 = false;
            }
            var57 = !var13;
        } else {
            var57 = false;
        }
        if (var57 && e.canBeHitBy(this) && this.canHit && e._team == this._level.teamMob && Std.is(e, en.Mob) && (this.source == null || !Std.is(this.source, en.Mob))) {
            var var25: Array<Float> = [50.0];
            var rand: libs.Rand = null;
            var var81: Float;
            if (var25.length == 1) {
                if (Cdb.NO_RANDOM) {
                    var81 = var25[0];
                } else {
                    var var84: Float;
                    var84 = var25[0];
                    var var91: Float;
                    if (rand == null) {
                        var91 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var var96: Float;
                        var96 = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = var96;
                        var91 = 0.9 + ((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var var108: Float;
                    var108 = var84 * var91;
                    var var122: Float = (Type.typeof(var25[0]) == Type.ValueType.TInt ? Std.int((var108 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0))) : var108);
                    var81 = var122;
                }
            } else {
                if (rand == null) {
                    var var125: Float;
                    var125 = var25[0];
                    var var120: Float;
                    var120 = var25[1];
                    var81 = var125 + Math.random() * (var120 - var125);
                } else {
                    var var135: Float;
                    var135 = var25[0];
                    var var143: Float;
                    var143 = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = var143;
                    var81 = var135 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * (var25[1] - var135);
                }
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this, var81, null, e);
            if (a.isSuccess()) {
                e.setAffectS(8, cast 4);
            }
        }
    }

    public override function onTouchGround(): Void {
        this.canDamage = false;
        if (this.bounces > 0) {
            var spr2: HSprite = this.spr;
            var var27: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            spr2.rotation = var27;
            this.dy = -this.dy * (0.3 + Math.random() * 0.10000000000000003);
            if (!this.cd._hasSetF(404750336, 99999.0 * this.cd.baseFps, false)) {
                this.dx += (0.03 + Math.random() * 0.22) * (Std.random(2) * 2 - 1);
            } else {
                this.dx += (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
            }
            this.frict = 0.7;
        } else {
            this.rot *= 0.5;
            this.dx *= 0.5;
            this.dy = 0.0;
        }
        this.bounces--;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.rotation += ((this.rot - this.spr.rotation) * 0.16);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        this.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        this.destroy();
    }

    public override function destroy(): Void {
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.hasGravity = !this.cd.fastCheck.exists(400556032);
        if (Math.abs(this.dx) + Math.abs(this.dy) < 0.01) {
            this.canHit = false;
        } else {
            this.canHit = true;
        }
        var var21: Bool;
        if (this._level != null) {
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                var var41: LevelMap;
                if (this._level == null) {
                    var41 = null;
                } else {
                    var41 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var44: Int;
                var44 = this.cy + 1;
                var var69: LevelMap;
                var var71: Int;
                var var72: Int;
                if ((var41.hasColl(cx2, var44)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var21 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var69 = null;
                        } else {
                            var69 = this._level.map;
                        }
                        var71 = this.cx;
                        var72 = this.cy;
                        var21 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21 && !this.cd.fastCheck.exists(132120576) && !this.cd._hasSetF(406847488, 0.3 * this.cd.baseFps, false)) {
            var rtMotionSelf = this;
            rtMotionSelf.sprScaleX = rtMotionSelf.sprScaleY = (rtMotionSelf.sprScaleX + rtMotionSelf.sprScaleY) * 0.5 * 0.97;
            if ((this.sprScaleX + this.sprScaleY) * 0.5 <= 0.1) {
                this.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.GroundPart.__eclids;
    }
}
