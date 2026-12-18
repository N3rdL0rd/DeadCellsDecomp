// This file has been completely decompiled.
package en.mob.boss.dooku;

import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class DookuHead extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.dooku.DookuHead);
    public static var __eclids: Array<Int> = [48347, 38538];

    public var targetAngle: Float;
    public var targetPos: tool.CPoint;
    public var hero: en.Hero;
    public var dooku: en.mob.boss.DookuBeast;
    public var holdCond: (Void -> Bool);
    public var lastHeadFx: HParticle;

    public function new(lvl: pr.Level, x: Int, y: Int, dooku: en.mob.boss.DookuBeast) {
        super(lvl, x, y);
        this.hei = 24.0;
        this.radius = 24.0;
        super.setAffectS(5, 99999.0);
        super.disableAllPhysics();
        this.dooku = dooku;
        this.hero = this._level.game.hero;
        this.targetPos = new tool.CPoint(this.hero.cx, this.hero.cy);
    }

    public function get_shouldOpen(): Bool {
        return this.dooku.isLasering();
    }

    public override function init(): Void {
        super.init();
        this.sprScaleX = this.sprScaleY = 1.2;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/dookuHead.atlas"), "dookuHeadLeftDown", 0.5, 0.5, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        super.set_easeSpritePos(true);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.dooku == null || this.dooku.cd == null) {
            return;
        }
        var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.dooku.sprite.glowShader.getGlowData(0);
        super.setGlowDatas([colorData], null);
        if (this.holdCond != null && !this.holdCond()) {
            this.holdCond = null;
            this.unlockHead();
        }
        this.recoilX = this.dooku.recoilX;
        if (this.cd.fastCheck.exists(1069547520)) {
            return;
        }
        if (!this.get_shouldOpen() && !this.dooku.cd.fastCheck.exists(1614807040)) {
            var targetPos3: tool.CPoint = this.targetPos;
            targetPos3.cx = this.hero.cx;
            targetPos3.cy = this.hero.cy;
        } else {
            var targetPos2: tool.CPoint = this.targetPos;
            var var43: Int = Std.int(this.dooku.headlaserTargetX / 24.0);
            var var19: Int = Std.int(this.dooku.headlaserTargetY / 24.0);
            targetPos2.cx = var43;
            targetPos2.cy = var19;
        }
        if (this.targetPos.cy < this.cy + 1) {
            if (this.cd.fastCheck.exists(1612709888)) {
                return;
            }
            if (this.targetPos.cx < this.cx) {
                this.changeSpr("dookuHeadLeftOpen", "dookuHeadLeft");
            } else {
                this.changeSpr("dookuHeadRightOpen", "dookuHeadRight");
            }
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.rotation = 0.0;
            return;
        }
        this.setAngle();
        if (this.cd.fastCheck.exists(1612709888)) {
            return;
        }
        this.updateSpr();
    }

    public override function postUpdate(): Void {
        var newFx: String;
        super.postUpdate();
        if (this.get_shouldOpen()) {
            if (this.lastHeadFx != null && this.lastHeadFx.killed == false) {
                this.lastHeadFx.x = (this.cx + this.xr) * 24.0;
                this.lastHeadFx.y = (this.cy + this.yr) * 24.0;
                this.lastHeadFx.rotation = 0.01745329238 * (this.targetAngle / 180.0 * 50.0 - 20.0);
            } else {
                newFx = this.getFxSpr();
                if (newFx != "") {
                    this.lastHeadFx = this._level.fx.playDookuAnim(this.dooku.sbDookuFxAdd, newFx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, false, 6, 1.2, null);
                    this.lastHeadFx.onKill = function(): Void { this.lastHeadFx = null; };
                }
            }
        } else {
            if (this.lastHeadFx != null) {
                this.lastHeadFx.kill();
                this.lastHeadFx = null;
            }
        }
    }

    public function setAngle(): Void {
        this.targetAngle = Math.atan2(this.targetPos.cy - (this.cy + this.yr), this.targetPos.cx - (this.cx + this.xr)) * 57.29577951308232;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = 0.01745329238 * (this.targetAngle / 180.0 * 50.0 - 20.0);
    }

    public function updateSpr(): Void {
        if (this.isTargetBetween(0.0, 40.0)) {
            this.changeSpr("dookuHeadRightOpen", "dookuHeadRight");
        } else {
            if (this.isTargetBetween(40.0, 65.0)) {
                this.changeSpr("dookuHeadRightDownOpen", "dookuHeadRightDown");
            } else {
                if (this.isTargetBetween(65.0, 115.0, true)) {
                    this.changeSpr("dookuHeadDownOpen", "dookuHeadDown");
                } else {
                    if (this.isTargetBetween(115.0, 140.0)) {
                        this.changeSpr("dookuHeadLeftDownOpen", "dookuHeadLeftDown");
                    } else {
                        if (this.isTargetBetween(140.0, 180.0)) {
                            this.changeSpr("dookuHeadLeftOpen", "dookuHeadLeft");
                        }
                    }
                }
            }
        }
    }

    public function isTargetBetween(min: Float, max: Float, inclusive: Bool = false): Bool {
        var enlargement: Float = (this.cd.fastCheck.exists(1616904192) ? 5.0 : 0.0);
        min += enlargement;
        max -= enlargement;
        if (inclusive) {
            if (this.targetAngle >= min && max >= this.targetAngle) {
                return true;
            }
        } else {
            if (min < this.targetAngle && this.targetAngle < max) {
                return true;
            }
        }
        return false;
    }

    public function changeSpr(openMouthSpr: String, newSpr: String): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var60: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var62: LibGroup;
        var var65: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var133: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var138: LibGroup;
        var var141: FrameData;
        var cdInst: tool.Cooldown.CdInst;
        var lastSpr: String = this.spr.groupName;
        if (this.get_shouldOpen()) {
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (openMouthSpr == null) {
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
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (openMouthSpr != null && openMouthSpr != spr2.groupName) {
                spr2.groupName = openMouthSpr;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var60 = lib3.currentGroup;
                } else {
                    var60 = lib3.groups.get(groupName2);
                }
                spr2.group = var60;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var62 = lib2.currentGroup;
                } else {
                    var62 = lib2.groups.get(groupName3);
                }
                if (var62 == null) {
                    var65 = null;
                } else {
                    var65 = var62.frames[0];
                }
                spr2.frameData = var65;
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
        } else {
            var spr3: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (newSpr == null) {
                    spr3.groupName = null;
                    spr3.group = null;
                    spr3.frameData = null;
                }
                if (spr3.allocated && spr3.lib != null) {
                    spr3.lib.removeChild(spr3);
                }
                spr3.lib = null;
                if (spr3.allocated) {
                    spr3.lib.addChild(spr3);
                }
                if (spr3.pivot.isUndefined) {
                    pivot3 = spr3.pivot;
                    pivot3.centerFactorX = spr3.lib.defaultCenterX;
                    pivot3.centerFactorY = spr3.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (newSpr != null && newSpr != spr3.groupName) {
                spr3.groupName = newSpr;
            }
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
                lib4 = spr3.lib;
                groupName4 = spr3.groupName;
                if (groupName4 == null) {
                    var133 = lib4.currentGroup;
                } else {
                    var133 = lib4.groups.get(groupName4);
                }
                spr3.group = var133;
                lib5 = spr3.lib;
                groupName5 = spr3.groupName;
                if (groupName5 == null) {
                    var138 = lib5.currentGroup;
                } else {
                    var138 = lib5.groups.get(groupName5);
                }
                if (var138 == null) {
                    var141 = null;
                } else {
                    var141 = var138.frames[0];
                }
                spr3.frameData = var141;
                if (spr3.frameData == null) {
                    throw 'Unknown frame: ${spr3.groupName}(${0})';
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
                spr3.setFrame(0);
            } else {
                spr3.setEmptyTexture();
            }
        }
        if (lastSpr != this.spr.groupName) {
            this.onChangeSpr();
        }
        var cd2: tool.Cooldown = this.cd;
        var var193: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1612709888);
        if (get2 == null || !(var193 < get2.frames) || !false) {
            if (var193 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var193;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1612709888, var193);
                    cd2.fastCheck.set(1612709888, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function getFxSpr(): String {
        if (this.isTargetBetween(0.0, 40.0)) {
            return "dookuHeadRightOpenFx";
        }
        if (this.isTargetBetween(40.0, 65.0)) {
            return "dookuHeadRightDownOpenFx";
        }
        if (this.isTargetBetween(65.0, 115.0, true)) {
            return "dookuHeadDownOpenFx";
        }
        if (this.isTargetBetween(115.0, 140.0)) {
            return "dookuHeadLeftDownOpenFx";
        }
        return (this.isTargetBetween(140.0, 180.0) ? "dookuHeadLeftOpenFx" : "");
    }

    public function waitSprFor(time: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.updateSpr();
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(time * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1612709888);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1612709888, var18);
                    cd2.fastCheck.set(1612709888, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function onChangeSpr(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(0.7 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1616904192);
        if (get2 == null || !(var31 < get2.frames) || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1616904192, var31);
                    cd2.fastCheck.set(1616904192, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.get_shouldOpen()) {
            if (this.lastHeadFx != null) {
                this.lastHeadFx.kill();
                this.lastHeadFx = null;
            }
            if (this.getFxSpr() != "") {
                this.lastHeadFx = this._level.fx.playDookuAnim(this.dooku.sbDookuFxAdd, this.getFxSpr(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, false, 6, 1.2, null);
                this.lastHeadFx.onKill = function(): Void { this.lastHeadFx = null; };
            }
        }
    }

    public function targetAndLock(tCx: Int, tCy: Int): Void {
        var targetPos2: tool.CPoint = this.targetPos;
        targetPos2.cx = tCx;
        targetPos2.cy = tCy;
        this.setAngle();
        this.updateSpr();
        this.lock();
    }

    public function lock(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1069547520);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1069547520, var18);
                    cd2.fastCheck.set(1069547520, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function setAndlockSpr(newSpr: String, cond: (Void -> Bool), forcedTargetAngle: Null<Float>): Void {
        var pivot2: SpritePivot;
        var var52: LibGroup;
        var var54: LibGroup;
        var var57: FrameData;
        if (forcedTargetAngle != null) {
            this.targetAngle = cast(forcedTargetAngle, Float);
        }
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (newSpr == null) {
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
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (newSpr != null && newSpr != spr2.groupName) {
            spr2.groupName = newSpr;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var52 = lib3.currentGroup;
            } else {
                var52 = lib3.groups.get(groupName2);
            }
            spr2.group = var52;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var54 = lib2.currentGroup;
            } else {
                var54 = lib2.groups.get(groupName3);
            }
            if (var54 == null) {
                var57 = null;
            } else {
                var57 = var54.frames[0];
            }
            spr2.frameData = var57;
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
        this.holdCond = cond;
        this.lock();
    }

    public function unlockHead(): Void {
        if (this.cd.fastCheck.exists(1069547520)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1069547520);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        if (this.cd.fastCheck.exists(1612709888)) {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1612709888);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function getCLID(): Int {
        return en.mob.boss.dooku.DookuHead.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.dooku.DookuHead.__eclids;
    }
}
