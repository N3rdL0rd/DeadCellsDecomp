// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Anchor extends en.Bullet {
    public static var __eclids: Array<Int> = [18266, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Anchor);

    public var trailColor1: Int;
    public var trailColor2: Int;
    public var useFakePhysics: Bool;
    public var origin: tool.FPoint;
    public var baseSpd: Float;
    public var target: tool.FPoint;
    public var curvePow: Float;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;
    public var owner: Entity;
    public var firstHit: Bool;
    public var hasBeenBlocked: Bool;
    public var hasBeenCountered: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, spd: Float, cxTarget: Int, cyTarget: Int, innerColor: Int, outerColor: Int, customSfxName: String) {
        var customSfx: hxd.res.Sound = cast null;
        this.curvePow = 1.0;
        super(from, atk, 0.0, cast 0, null);
        this.dx = 0.0;
        this.dy = 0.0;
        this.radius = 12.0;
        if (customSfxName != null && customSfxName.length > 0) {
            try {
                customSfx = hxd.Res.load(customSfxName).toSound();
                this.blockSound = customSfx;
                this.hitSound = customSfx;
            } catch (var17:Dynamic) {
                this.hitSound = this.blockSound = null;
            }
        }
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
        this.initThrowUsingFakePhysics(cxTarget, cyTarget, spd);
        this.pierceCount += 99;
        this.ignoreOneWays = true;
        this.ignoreWalls = true;
        this.firstHit = true;
        this.hasBeenBlocked = false;
        this.hasBeenCountered = false;
        this.noCounterBullet = true;
        this.owner = from;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var60: LibGroup;
        var var22: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "AnchorWeapon") {
            spr2.groupName = "AnchorWeapon";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            spr2.group = var17;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var60 = lib2.currentGroup;
            } else {
                var60 = lib2.groups.get(groupName3);
            }
            if (var60 == null) {
                var22 = null;
            } else {
                var22 = var60.frames[0];
            }
            spr2.frameData = var22;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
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
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        this.sprScaleX = this.sprScaleY = 1.0;
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
        var var102: Null<Float> = 2.0;
        if (var102 == null) {
            var102 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(1161471, 1.2 * cast(var102, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onTouchGround(): Void {
        this.onBlock = (byEnt) -> {};
        var any: Bool = false;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 22099) : Array<en.inter.BreakableOneWay>)) {
            if (e.cy == this.cy + 1 && e.cx <= this.cx && e.cx + e.cwid >= this.cx) {
                any = true;
                e.kill();
            }
        }
        if (any) {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventAt((cast loader.loadCache("sfx/enm/enm_anchorguy_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            return;
        }
        super.onTouchGround();
        this.onTouchGroundCallback();
        if (!this.ammoDropped) {
            var anchorAmmo: en.bu.AnchorAmmo = this.createAnchorAmmo();
            anchorAmmo.stickInWall(this);
            this.initAnchorAmmo(anchorAmmo);
        }
        super.destroy();
    }

    public function createAnchorAmmo(): en.bu.AnchorAmmo {
        var e: en.bu.AnchorAmmo = new en.bu.AnchorAmmo(this._level, this.cx, this.cy, this.parent, this.glowInnerColor, this.glowOuterColor);
        e.init();
        this.ammoDropped = true;
        return e;
    }

    public function initAnchorAmmo(a: en.bu.AnchorAmmo): Void {
        var pivot2: SpritePivot;
        var var89: LibGroup;
        var var91: LibGroup;
        var var94: FrameData;
        var var38: Int = (this.dir >= 0 ? 1 : -1);
        if (a.onDirChange != null && a.dir != var38) {
            a.onDirChange(var38);
        }
        a.dir = var38;
        a.cx = this.cx;
        a.cy = this.cy;
        a.xr = this.xr;
        a.yr = this.yr;
        a.baseAng = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
        a.baseAng += (this.dir > 0 ? 1.57 : -1.57);
        var aSpr: HSprite = a.spr;
        var sprLib: SpriteLib = this.spr.lib;
        var sprGroupName: String = this.spr.groupName;
        var sprFrame: Int = this.spr.frame;
        if (sprLib != null) {
            if (sprLib.pages == null || sprLib.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (sprGroupName == null) {
                aSpr.groupName = null;
                aSpr.group = null;
                aSpr.frameData = null;
            }
            if (aSpr.allocated && aSpr.lib != null) {
                aSpr.lib.removeChild(aSpr);
            }
            aSpr.lib = sprLib;
            if (aSpr.allocated) {
                aSpr.lib.addChild(aSpr);
            }
            if (aSpr.pivot.isUndefined) {
                pivot2 = aSpr.pivot;
                pivot2.centerFactorX = aSpr.lib.defaultCenterX;
                pivot2.centerFactorY = aSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (sprGroupName != null && sprGroupName != aSpr.groupName) {
            aSpr.groupName = sprGroupName;
        }
        if (!aSpr.destroyed && aSpr.lib != null && aSpr.groupName != null) {
            var lib3: SpriteLib = aSpr.lib;
            var groupName2: String = aSpr.groupName;
            if (groupName2 == null) {
                var89 = lib3.currentGroup;
            } else {
                var89 = lib3.groups.get(groupName2);
            }
            aSpr.group = var89;
            var lib2: SpriteLib = aSpr.lib;
            var groupName3: String = aSpr.groupName;
            if (groupName3 == null) {
                var91 = lib2.currentGroup;
            } else {
                var91 = lib2.groups.get(groupName3);
            }
            if (var91 == null) {
                var94 = null;
            } else {
                var94 = var91.frames[sprFrame];
            }
            aSpr.frameData = var94;
            if (aSpr.frameData == null) {
                throw 'Unknown frame: ${aSpr.groupName}($sprFrame)';
            }
            if (aSpr.rawTile == null) {
                aSpr.rawTile = aSpr.lib.pages[aSpr.frameData.page].clone();
            } else {
                aSpr.rawTile.setTexture(aSpr.lib.pages[aSpr.frameData.page].innerTex);
            }
            if (aSpr.lastPage != aSpr.frameData.page && aSpr.onPageChange != null) {
                aSpr.onPageChange();
            }
            aSpr.lastPage = aSpr.frameData.page;
            aSpr.setFrame(sprFrame);
        } else {
            aSpr.setEmptyTexture();
        }
        a.spr.pivot.copyFrom(this.spr.pivot);
        var aSpr2: HSprite = a.spr;
        var var137: Float = 0.7 + Math.random() * 0.10000000000000009;
        var pivot3: SpritePivot = aSpr2.pivot;
        pivot3.centerFactorX = var137;
        pivot3.centerFactorY = 0.5;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var var144: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = var144 * 0.5;
        a.ang = a.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
    }

    public function initThrowUsingFakePhysics(cx: Float, cy: Float, spd: Float): Void {
        this.frict = 1.0;
        this.hasGravity = false;
        this.useFakePhysics = true;
        this.origin = new tool.FPoint(this.ox, this.oy);
        this.target = new tool.FPoint((cx + 0.5) * 24.0, (cy + 0.5) * 24.0);
        var var36: Int = ((cx < Std.int(this.target.x / 24.0) ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var36) {
            this.onDirChange(var36);
        }
        this.dir = var36;
        var origin2: tool.FPoint = this.origin;
        var target2: tool.FPoint = this.target;
        var x2: Float = origin2.x;
        var y3: Float = origin2.y;
        var x3: Float = target2.x;
        var y2: Float = target2.y;
        var d: Float = Math.sqrt((x2 - x3) * (x2 - x3) + (y3 - y2) * (y3 - y2));
        var var48: Float = d / 240.0;
        this.baseSpd = spd * (var48 < 0.8 ? 0.8 : (var48 > 1.0 ? 1.0 : var48));
        this.curvePow = (d >= 96.0 ? 1.0 : (d >= 48.0 ? 0.4 : 0.1));
    }

    public function disableFakePhysics(): Void {
        if (!this.useFakePhysics) {
            return;
        }
        this.useFakePhysics = false;
        this.frict = 0.85;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.gravity = 0.065 * 0.8;
    }

    public function getProgress(): Float {
        var var101: Float;
        var var140: Float;
        var oa: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
        var ta: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
        var var7: Float = oa;
        while (var7 < -3.141592653589793) {
            var7 += 6.283185307179586;
        }
        while (var7 > 3.141592653589793) {
            var7 -= 6.283185307179586;
        }
        var var58: Float = ta;
        while (var58 < -3.141592653589793) {
            var58 += 6.283185307179586;
        }
        while (var58 > 3.141592653589793) {
            var58 -= 6.283185307179586;
        }
        var var64: Float = var7 - var58;
        while (var64 < -3.141592653589793) {
            var64 += 6.283185307179586;
        }
        while (var64 > 3.141592653589793) {
            var64 -= 6.283185307179586;
        }
        var a: Float = (var64 < 0.0 ? -var64 : var64);
        var origin3: tool.FPoint = this.origin;
        var var15: Null<Float> = (this.cx + this.xr) * 24.0;
        var var16: Null<Float> = (this.cy + this.yr) * 24.0;
        if (null != null) {
            var x2: Float = origin3.x;
            var y2: Float = origin3.y;
            var var87: Float = (null.cx + null.xr) * 24.0;
            var var95: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            var101 = Math.sqrt((var87 - x2) * (var87 - x2) + (var95 - y2) * (var95 - y2));
        } else {
            var x3: Float = origin3.x;
            var y3: Float = origin3.y;
            var var104: Float = cast(var15, Float);
            var var105: Float = cast(var16, Float);
            var101 = Math.sqrt((x3 - var104) * (x3 - var104) + (y3 - var105) * (y3 - var105));
        }
        var d: Float = var101 * Math.cos(a);
        var origin2: tool.FPoint = this.origin;
        var targetX: Null<Float> = this.target.x;
        var targetY: Null<Float> = this.target.y;
        if (null != null) {
            var x4: Float = origin2.x;
            var y4: Float = origin2.y;
            var var124: Float = (null.cx + null.xr) * 24.0;
            var var134: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            var140 = Math.sqrt((var124 - x4) * (var124 - x4) + (var134 - y4) * (var134 - y4));
        } else {
            var x5: Float = origin2.x;
            var y5: Float = origin2.y;
            var var143: Float = cast(targetX, Float);
            var var144: Float = cast(targetY, Float);
            var140 = Math.sqrt((x5 - var143) * (x5 - var143) + (y5 - var144) * (y5 - var144));
        }
        var var152: Float = d / var140;
        if (var152 < 0.0) {
            return 0.0;
        }
        return (var152 > 1.0 ? 1.0 : var152);
    }

    public override function _isOutOfGame(): Bool {
        if (this.owner.isOutOfGame) {
            return super._isOutOfGame();
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        var var5: LevelMap;
        var cx2: Int;
        var var34: Int;
        var var11: LevelMap;
        var cx3: Int;
        var var53: Int;
        var var18: Bool;
        var var103: Bool;
        var var107: LevelMap;
        var var111: Int;
        var cy2: Int;
        var var131: LevelMap;
        var var135: Int;
        var cy3: Int;
        var var190: Bool;
        var var191: Bool;
        var a: Float;
        var r: Float;
        var sf: Float;
        var tdt: Float;
        super.fixedUpdate();
        if (this.useFakePhysics) {
            if (!(this.getProgress() >= 0.95)) {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                cx2 = this.cx;
                var34 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var5.wid || var34 < 0 || var34 >= var5.hei || var5.collisions[cx2 + var34 * var5.wid] & 1 != 0) {
                    if (this._level == null) {
                        var11 = null;
                    } else {
                        var11 = this._level.map;
                    }
                    cx3 = this.cx;
                    var53 = this.cy + 1;
                    if (cx3 >= 0 && cx3 < var11.wid && var53 >= 0 && var53 < var11.hei) {
                        if (var11.collisions[cx3 + var53 * var11.wid] & 8 != 0) {
                            if (cx3 < 0 || cx3 >= var11.wid || var53 + 1 < 0 || var53 + 1 >= var11.hei || var11.collisions[cx3 + (var53 + 1) * var11.wid] & 1 != 0) {
                                var18 = cx3 >= 0 && cx3 < var11.wid && var53 - 1 >= 0 && var53 - 1 < var11.hei && var11.collisions[cx3 + (var53 - 1) * var11.wid] & 512 != 0;
                            } else {
                                var18 = true;
                            }
                        } else {
                            var18 = false;
                        }
                    } else {
                        var18 = false;
                    }
                    var103 = !var18;
                } else {
                    var103 = false;
                }
            } else {
                var103 = true;
            }
            if (!var103) {
                if (this._level == null) {
                    var107 = null;
                } else {
                    var107 = this._level.map;
                }
                var111 = this.cx + this.dir;
                cy2 = this.cy;
                if (var111 < 0 || var111 >= var107.wid || cy2 < 0 || cy2 >= var107.hei || var107.collisions[var111 + cy2 * var107.wid] & 1 != 0) {
                    if (this._level == null) {
                        var131 = null;
                    } else {
                        var131 = this._level.map;
                    }
                    var135 = this.cx + this.dir;
                    cy3 = this.cy;
                    if (var135 >= 0 && var135 < var131.wid && cy3 >= 0 && cy3 < var131.hei) {
                        if (var131.collisions[var135 + cy3 * var131.wid] & 8 != 0) {
                            if (var135 < 0 || var135 >= var131.wid || cy3 + 1 < 0 || cy3 + 1 >= var131.hei || var131.collisions[var135 + (cy3 + 1) * var131.wid] & 1 != 0) {
                                var190 = var135 >= 0 && var135 < var131.wid && cy3 - 1 >= 0 && cy3 - 1 < var131.hei && var131.collisions[var135 + (cy3 - 1) * var131.wid] & 512 != 0;
                            } else {
                                var190 = true;
                            }
                        } else {
                            var190 = false;
                        }
                    } else {
                        var190 = false;
                    }
                    var191 = !var190;
                } else {
                    var191 = false;
                }
            } else {
                var191 = true;
            }
            if (var191) {
                this.disableFakePhysics();
            } else {
                a = Math.atan2(this.target.y - (this.cy + this.yr) * 24.0, this.target.x - (this.cx + this.xr) * 24.0);
                r = this.getProgress();
                sf = 1.0;
                if (this.target.y < this.origin.y - 48.0) {
                    sf *= 0.55 + 0.45 * Math.sin(3.141592653589793 * (0.5 + 0.5 * r));
                }
                tdt = (this.affects[24].length > 0 ? 0.05 : 1.0);
                this.dx = Math.cos(a) * this.baseSpd * sf * tdt;
                this.dy = (Math.sin(a) * this.baseSpd * sf - this.curvePow * 0.6) * tdt;
                this.curvePow *= Math.pow((r <= 0.7 ? 0.92 : 0.82), tdt);
            }
        }
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var28: Int = 956301312 | (e.__uid & 2097151);
        var var33: Float = Math.ffloor(this.hitFrequency * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var28);
        if (get2 == null || !(var33 < get2.frames) || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var28, var33);
                    cd2.fastCheck.set(var28, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.hasBeenBlocked) {
            return;
        }
        this.beforeHit(e, this.atk);
        if (this.atk != null && !this.atk.hasNoBaseDamage()) {
            tool.atk.AttackUtils.hit(this.atk, e);
        }
        this.onBulletHit(e, this.atk);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, super.getTailColor(), 96.0, this.hitLightIntensity, null, null);
        if (this.atk != null && this.atk.hitResult == HitResult.Block) {
            this.block(true);
        } else {
            if (this.atk != null && this.atk.hitResult != HitResult.Miss) {
                super.playHitSound();
            }
        }
    }

    public override function block(byEntity: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.destroyed || this.cd.fastCheck.exists(375390208)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(375390208);
        if (get2 == null || !(var21 < get2.frames) || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(375390208, var21);
                    cd2.fastCheck.set(375390208, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.playBlockSound();
        this.hasBeenBlocked = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Anchor.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Anchor.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.curvePow = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override dynamic function onCountered(): Void {
        if (this.hasBeenCountered) {
            return;
        }
        var hero: en.Hero = pr.Game.ME.hero;
        var targetX: Float = this.cx + hero.dir * (6.0 + Math.random() * 2.0);
        var targetY: Int = this.cy;
        this.dx = 0.0;
        this.dy = 0.0;
        this.curvePow = 1.0;
        super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.initThrowUsingFakePhysics(targetX, targetY, this.baseSpd);
        this.hasBeenBlocked = true;
        this.hasBeenCountered = true;
    }

    public dynamic function onTouchGroundCallback(): Void {
    }

}
