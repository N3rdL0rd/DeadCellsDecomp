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
        var spr: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName: String = spr.groupName;
            var chooseFrame2: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib: SpriteLib = spr.lib;
            var firstFrame:Int = 0;
                if (groupName == null || firstFrame < 0 || !lib.groups.exists(groupName) || (lib.groups.get(groupName) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName;
            }
            var currentGroup: LibGroup = (groupName == null ? lib.currentGroup : lib.groups.get(groupName));
            var n: Int = (chooseFrame2 == null ? Std.random : chooseFrame2)(currentGroup.frames.length);
                        spr.set(overrideLib, groupName, n);
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var flag: Bool;
        if (this.canDamage) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 402653184 | (e.__uid & 2097151);
            var value: Float = 0.5 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                cd2._setF(n, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag && e.canBeHitBy(this) && this.canHit && e._team == this._level.teamMob && Std.is(e, en.Mob) && (this.source == null || !Std.is(this.source, en.Mob))) {
            var values: Array<Float> = [50.0];
            var rand: libs.Rand = null;
            var value2: Float;
            if (values.length == 1) {
                if (Cdb.NO_RANDOM) {
                    value2 = values[0];
                } else {
                    var value3: Float;
                    value3 = values[0];
                    var value4: Float;
                    if (rand == null) {
                        value4 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var seed: Float;
                        seed = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = seed;
                        value4 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var value5: Float;
                    value5 = value3 * value4;
                    var value6: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                    value2 = value6;
                }
            } else {
                if (rand == null) {
                    var value7: Float;
                    value7 = values[0];
                    var value8: Float;
                    value8 = values[1];
                    value2 = value7 + Math.random() * (value8 - value7);
                } else {
                    var value9: Float;
                    value9 = values[0];
                    var seed2: Float;
                    seed2 = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = seed2;
                    value2 = value9 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value9);
                }
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this, value2, null, e);
            if (a.isSuccess()) {
                e.setAffectS(8, cast 4);
            }
        }
    }

    public override function onTouchGround(): Void {
        this.canDamage = false;
        if (this.bounces > 0) {
            var spr: HSprite = this.spr;
            var rotation: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            spr.rotation = rotation;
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
        var spr: HSprite = this.spr;
        spr.rotation += ((this.rot - this.spr.rotation) * 0.16);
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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && !this.cd.fastCheck.exists(132120576) && !this.cd._hasSetF(406847488, 0.3 * this.cd.baseFps, false)) {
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
