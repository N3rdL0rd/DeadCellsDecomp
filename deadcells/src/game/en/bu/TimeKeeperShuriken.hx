// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class TimeKeeperShuriken extends en.Bullet {
    public static var __eclids: Array<Int> = [12895, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.TimeKeeperShuriken);

    public var be: en.mob.boss.TimeKeeper;
    public var angRotation: Float;
    public var ang: Float;
    public var glow: HSprite;

    public function new(be: en.mob.boss.TimeKeeper, ad: tool.atk.AttackData, ang: Float, speed: Float = 1.0) {
        this.angRotation = 0.0;
        super(be, ad, ang, speed, null);
        this.ang = ang;
        this.be = be;
        this.maxDist = 1200.0;
        this.ignoreWalls = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "shuriken", 0.5, 0.5, null, null, null, null);
        var var26: Null<Float> = 0.5;
        var var28: Null<Float> = 0.5;
        if (var28 == null) {
            var28 = 0.0;
        }
        if (var26 == null) {
            var26 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowYellow", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var26, Float);
        pivot2.centerFactorY = cast(var28, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this.glow.blendMode = h2d.BlendMode.Add;
        this.glow.alpha = 0.1;
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        glow2.scaleX = 0.75;
        glow2.posChanged = true;
        glow2.scaleY = 0.75;
        this._level.scroller.addChildAt(this.glow, this.curLayer);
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
    }

    public override function postUpdate(): Void {
        var var64: Float;
        var var72: Float;
        var var13: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var spPivot: SpritePivot;
        var be3: en.mob.boss.TimeKeeper;
        var glowInnerColor2: Null<Int>;
        var be2: en.mob.boss.TimeKeeper;
        var spPivot2: SpritePivot;
        var spLib2: SpriteLib;
        var spGroupName: String;
        var var154: LibGroup;
        var spLib: SpriteLib;
        var spGroupName2: String;
        var var158: LibGroup;
        var var161: FrameData;
        super.postUpdate();
        this.angRotation += 0.3 * super.get_tmod() * this.dir;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.angRotation;
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        if (this.spr != null) {
            var64 = this.spr.x;
        } else {
            var64 = (this.cx + this.xr) * 24.0;
        }
        glow2.x = var64;
        glow2.posChanged = true;
        if (this.spr != null) {
            var72 = this.spr.y;
        } else {
            var72 = (this.cy + this.yr) * 24.0;
        }
        glow2.y = var72;
        var cd2: tool.Cooldown = this.cd;
        var var79: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1769996288)) {
            var13 = true;
        } else {
            var var84: Float = Math.ffloor(var79 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1769996288);
            if (get2 == null || !(var84 < get2.frames) || !false) {
                if (var84 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var84;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1769996288, var84);
                        cd2.fastCheck.set(1769996288, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var13 = false;
        }
        if (!var13 && this.spr.alpha > 0.0) {
            var sp: HSprite = null;
            for (o in this.be.onions) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame, null);
                spPivot = sp.pivot;
                spPivot.centerFactorX = 0.5;
                spPivot.centerFactorY = 0.5;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                glowInnerColor2 = be3._infos.glowInnerColor;
                be2 = this.be;
                if (be2._infos == null) {
                    be2._infos = Data.mob.byId.get(be2.type);
                }
                super.setGlowColor(cast(glowInnerColor2, Int), be2._infos.glowOuterColor, null, sp);
                this._level.scroller.addChildAt(sp, Const.DP_ROOM_BACK - 1);
                this.be.onions.push(sp);
            }
            var sprLib: SpriteLib = this.spr.lib;
            var sprGroupName: String = this.spr.groupName;
            var sprFrame: Int = this.spr.frame;
            if (sprLib != null) {
                if (sprLib.pages == null || sprLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (sprGroupName == null) {
                    sp.groupName = null;
                    sp.group = null;
                    sp.frameData = null;
                }
                if (sp.allocated && sp.lib != null) {
                    sp.lib.removeChild(sp);
                }
                sp.lib = sprLib;
                if (sp.allocated) {
                    sp.lib.addChild(sp);
                }
                if (sp.pivot.isUndefined) {
                    spPivot2 = sp.pivot;
                    spPivot2.centerFactorX = sp.lib.defaultCenterX;
                    spPivot2.centerFactorY = sp.lib.defaultCenterY;
                    spPivot2.usingFactor = true;
                    spPivot2.isUndefined = false;
                }
            }
            if (sprGroupName != null && sprGroupName != sp.groupName) {
                sp.groupName = sprGroupName;
            }
            if (!sp.destroyed && sp.lib != null && sp.groupName != null) {
                spLib2 = sp.lib;
                spGroupName = sp.groupName;
                if (spGroupName == null) {
                    var154 = spLib2.currentGroup;
                } else {
                    var154 = spLib2.groups.get(spGroupName);
                }
                sp.group = var154;
                spLib = sp.lib;
                spGroupName2 = sp.groupName;
                if (spGroupName2 == null) {
                    var158 = spLib.currentGroup;
                } else {
                    var158 = spLib.groups.get(spGroupName2);
                }
                if (var158 == null) {
                    var161 = null;
                } else {
                    var161 = var158.frames[sprFrame];
                }
                sp.frameData = var161;
                if (sp.frameData == null) {
                    throw 'Unknown frame: ${sp.groupName}($sprFrame)';
                }
                if (sp.rawTile == null) {
                    sp.rawTile = sp.lib.pages[sp.frameData.page].clone();
                } else {
                    sp.rawTile.setTexture(sp.lib.pages[sp.frameData.page].innerTex);
                }
                if (sp.lastPage != sp.frameData.page && sp.onPageChange != null) {
                    sp.onPageChange();
                }
                sp.lastPage = sp.frameData.page;
                sp.setFrame(sprFrame);
            } else {
                sp.setEmptyTexture();
            }
            sp.posChanged = true;
            sp.x = this.spr.x;
            sp.posChanged = true;
            sp.y = this.spr.y;
            sp.alpha = 0.6;
            sp.posChanged = true;
            sp.rotation = this.spr.rotation;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.TimeKeeperShuriken.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.TimeKeeperShuriken.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.angRotation = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
