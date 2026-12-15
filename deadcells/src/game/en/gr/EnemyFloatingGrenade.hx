// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class EnemyFloatingGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [60246, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.EnemyFloatingGrenade);

    public var glow: HSprite;

    public function new(e: Entity) {
        super(e, null);
        super.disableAllPhysics(true);
        this.frict = 0.9;
        this.triggerOnGround = this.triggerOnTouchOpponent = this.triggerOnWall = false;
    }

    public override function throwFree(dx: Float, dy: Float): Void {
        super.throwFree(dx, dy);
        super.disableAllPhysics(true);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var59: LibGroup;
        var var22: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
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
        if (spr2.groupName != "ennemyGrenade") {
            spr2.groupName = "ennemyGrenade";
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
                var59 = lib2.currentGroup;
            } else {
                var59 = lib2.groups.get(groupName3);
            }
            if (var59 == null) {
                var22 = null;
            } else {
                var22 = var59.frames[0];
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "ennemyGrenadeGlow", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_MAIN_FX);
        var glowPivot: SpritePivot = this.glow.pivot;
        glowPivot.centerFactorX = 0.5;
        glowPivot.centerFactorY = 0.5;
        glowPivot.usingFactor = true;
        glowPivot.isUndefined = false;
        this.glow.blendMode = h2d.BlendMode.Add;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glow != null) {
            this.glow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var glow2: HSprite = this.glow;
        if (glow2 != null && glow2.parent != null) {
            glow2.parent.removeChild(glow2);
        }
        this.glow = null;
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var var48: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var64: Bool;
        super.postUpdate();
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        glow2.x = (this.cx + this.xr) * 24.0;
        glow2.posChanged = true;
        glow2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var38: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.glow.alpha = var38;
        if (super.isAboutToExplode()) {
            var cd2: tool.Cooldown = this.cd;
            var var43: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(423624704)) {
                var11 = true;
            } else {
                var48 = Math.ffloor(var43 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 == null || !(var48 < get2.frames) || !false) {
                    if (var48 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var48;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(423624704, var48);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var64 = !var11;
        } else {
            var64 = false;
        }
        if (var64) {
            this._level.fx.enemyGrenade(this, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyFloatingGrenade.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.EnemyFloatingGrenade.__clid;
    }
}
