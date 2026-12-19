// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class GardenerSeed extends en.Interactive {
    public static var __eclids: Array<Int> = [14796, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.gardener.GardenerSeed);

    public var coll: en.mob.boss.GardenerBoss;
    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var inWall: Bool;
    public var done: Bool;
    public var pickedCx: Int;

    public function new(coll: en.mob.boss.GardenerBoss, cx: Int, cy: Int) {
        this.done = false;
        super(coll._level, cx, cy);
        this.coll = coll;
        this.inf = coll.getOldSkillInfos("seed");
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.gravity = 0.065;
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        var var13: LevelMap;
        if (this._level == null) {
            var13 = null;
        } else {
            var13 = this._level.map;
        }
        this.inWall = cx < 0 || cx >= var13.wid || cy < 0 || cy >= var13.hei || var13.collisions[cx + cy * var13.wid] & 1 != 0;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "seed_spore", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var17: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            var var54: LibGroup;
            if (groupName2 == null) {
                var54 = lib2.currentGroup;
            } else {
                var54 = lib2.groups.get(groupName2);
            }
            var var59: Int = (var17 == null ? Std.random : var17)(var54.frames.length);
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName2 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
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
            if (groupName2 != null && groupName2 != spr2.groupName) {
                spr2.groupName = groupName2;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib4: SpriteLib;
                lib4 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var var83: LibGroup;
                if (groupName3 == null) {
                    var83 = lib4.currentGroup;
                } else {
                    var83 = lib4.groups.get(groupName3);
                }
                spr2.group = var83;
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName4: String;
                groupName4 = spr2.groupName;
                var var87: LibGroup;
                if (groupName4 == null) {
                    var87 = lib3.currentGroup;
                } else {
                    var87 = lib3.groups.get(groupName4);
                }
                var var90: FrameData;
                if (var87 == null) {
                    var90 = null;
                } else {
                    var90 = var87.frames[var59];
                }
                spr2.frameData = var90;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var59)';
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
                spr2.setFrame(var59);
            } else {
                spr2.setEmptyTexture();
            }
        }
        super.set_easeSpritePos(true);
    }

    public function pushToThePickedCx(): Void {
        var diffX: Float = this.pickedCx - (this.cx + this.xr);
        this.dx = diffX / 15.0;
        var var11: Float = Math.abs(this.dx);
        if (var11 <= 0.05) {
            this.dx = 0.0;
        }
    }

    public function startLaunch(cx: Int): Void {
        super.bump(0.0, cast(this.inf.props.speed, Float) * (0.9 + Math.random() * 0.4) * -1.0, null);
        this.pickedCx = cx;
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (this.done == false) {
            this.destroy();
            this.coll.initMushroom(this.pickedCx);
            this.done = true;
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.coll.seeds.indexOf(this, null) != -1) {
            this.coll.seeds.remove(this);
        }
    }

    public override function fixedUpdate(): Void {
        var var25: Bool;
        if (this.inWall) {
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var25 = !(cx2 < 0 || cx2 >= var3.wid || cy2 < 0 || cy2 >= var3.hei || var3.collisions[cx2 + cy2 * var3.wid] & 1 != 0);
        } else {
            var25 = false;
        }
        if (var25) {
            this.inWall = false;
        }
        super.fixedUpdate();
        this.pushToThePickedCx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = 0.05 * this.cd.baseFps;
        var var9: Bool;
        var var10: Float;
        if (cd2.fastCheck.exists(1975517184)) {
            var9 = true;
        } else {
            var10 = Math.ffloor(var34 * 1000.0);
            var10 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1975517184);
            if (get2 == null || !(var10 < get2.frames) || !false) {
                if (var10 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var10;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1975517184, var10);
                        cd2.fastCheck.set(1975517184, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.mushSpores((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -0.5 + Math.random(), 7682459, null);
        }
        var var30: Bool;
        if (this._level != null) {
            var var20: LevelMap;
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            if (var20 != null) {
                var var58: LevelMap;
                if (this._level == null) {
                    var58 = null;
                } else {
                    var58 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var61: Int;
                var61 = this.cy + 1;
                var var87: LevelMap;
                var var89: Int;
                var var90: Int;
                if (cx2 < 0 || cx2 >= var58.wid || var61 < 0 || var61 >= var58.hei || var58.collisions[cx2 + var61 * var58.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var24: LevelMap;
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    var10 = var24.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var10 && this.dy == 0.0) {
                        var30 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var87 = null;
                            } else {
                                var87 = this._level.map;
                            }
                            var89 = this.cx;
                            var90 = this.cy;
                            var30 = var89 >= 0 && var89 < var87.wid && var90 >= 0 && var90 < var87.hei && var87.collisions[var89 + var90 * var87.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var87 = null;
                        } else {
                            var87 = this._level.map;
                        }
                        var89 = this.cx;
                        var90 = this.cy;
                        var30 = var89 >= 0 && var89 < var87.wid && var90 >= 0 && var90 < var87.hei && var87.collisions[var89 + var90 * var87.wid] & 512 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        if (!var30) {
            this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.GardenerSeed.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.gardener.GardenerSeed.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.done = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
