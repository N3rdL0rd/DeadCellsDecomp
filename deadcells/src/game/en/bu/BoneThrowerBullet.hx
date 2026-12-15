// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class BoneThrowerBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [35092, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.BoneThrowerBullet);

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        super(from, atk, ang, spd, null);
        this.radius = 12.0;
        super.enableDefaultGravity(null);
        this.pierceCount += 99999;
        this.ignoreWalls = true;
        this.ignoreOneWays = true;
        this.switchToMagicOnPierce = false;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var51: LibGroup;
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
        if (spr2.groupName != "femur") {
            spr2.groupName = "femur";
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
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            if (var51 == null) {
                var22 = null;
            } else {
                var22 = var51.frames[0];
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
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1725956096)) {
            var9 = true;
        } else {
            var var22: Float = Math.ffloor(var19 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1725956096);
            if (get2 == null || !(var22 < get2.frames) || !false) {
                if (var22 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var22;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1725956096, var22);
                        cd2.fastCheck.set(1725956096, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.boneSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 5987163);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var15: Float = spr2.rotation + (0.2 + Math.random() * -0.08000000000000002) * super.get_tmod() * this.dir;
        spr2.posChanged = true;
        spr2.rotation = var15;
    }

    public override function setSpriteTransform(): Void {
    }

    public override function attachFakeBulletStuck(): Void {
    }

    public override function blockOnCollision(): Void {
    }

    public override function onTouchGround(): Void {
    }

    public override function onTouchCeil(): Void {
    }

    public override function onTouchWall(wDir: Int): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BoneThrowerBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.BoneThrowerBullet.__clid;
    }
}
