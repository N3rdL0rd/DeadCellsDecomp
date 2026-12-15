// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class RepeledGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [30567, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.RepeledGrenade);

    public var item: tool.InventItem;

    public function new(h: en.Hero, g: en.Grenade, i: tool.InventItem, tier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        super(h, null);
        this.item = i;
        super.setBrutalityTier(tier);
        super.setSurvivalTier(tier);
        super.setTacticTier(tier);
        this.triggerOnTouchOpponent = false;
        this.dx = (0.95 + Math.random() * 0.10000000000000009) * 0.55 * h.dir;
        this.dy -= (0.95 + Math.random() * 0.10000000000000009) * 0.3;
        this.gravity = 0.065 * 0.6;
        this.frict = 0.99;
        var cd2: tool.Cooldown = this.cd;
        var var53: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(369098752);
        if (get2 == null || !(var53 < get2.frames) || !false) {
            if (var53 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var53;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var53);
                    cd2.fastCheck.set(369098752, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.setPosPixel((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        this._level.fx.repeledGrenade(this);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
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
        if (spr2.groupName != "repeledGrenade") {
            spr2.groupName = "repeledGrenade";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            spr2.frameData = var21;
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

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        return [this];
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RepeledGrenade.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.RepeledGrenade.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.gr.RepeledGrenade.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public dynamic function onBeforeHit(target: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function onAfterHit(target: Entity, atk: tool.atk.AttackData): Void {
    }

    public override dynamic function onTrigger(): Void {
        var ratio: Float;
        var item2: tool.InventItem;
        var var21: Array<Float>;
        var var68: Float;
        var var71: Float;
        var var27: Float;
        var var81: Float;
        var var93: Float;
        var var107: Float;
        var var110: Float;
        var var126: Float;
        var var134: Float;
        var atk: tool.atk.AttackData;
        var var156: Int;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        var range: Float = cast 5;
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        th.filterByGrenadeDistance(range, null);
        var var11: Array<Entity> = ([] : Array<Entity>);
        for (var17 in th.currents) {
            if (!var17.out) {
                var11.push(var17.e);
            }
        }
        var targets: Array<Entity> = var11;
        for (e in targets) {
            ratio = super.getIntensityFromDist(e, range);
            item2 = this.item;
            var21 = [90.0];
            if (var21.length == 1) {
                if (Cdb.NO_RANDOM) {
                    var68 = var21[0];
                } else {
                    var71 = var21[0];
                    if (null == null) {
                        var27 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var81 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var81;
                        var27 = 0.9 + ((Std.int(var81) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var93 = var71 * var27;
                    if (Type.typeof(var21[0]) == Type.ValueType.TInt) {
                        var107 = Std.int((var93 > 0.0 ? var93 + 0.5 : (var93 < 0.0 ? var93 - 0.5 : 0.0)));
                    } else {
                        var107 = var93;
                    }
                    var68 = var107;
                }
            } else {
                if (null == null) {
                    var110 = var21[0];
                    var68 = var110 + Math.random() * (var21[1] - var110);
                } else {
                    var126 = var21[0];
                    var134 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var134;
                    var68 = var126 + ((Std.int(var134) & 1073741823) : Int) % 10007 / 10007.0 * (var21[1] - var126);
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroItem(this, item2, var68 * ratio);
            this.onBeforeHit(e, atk);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                if (e == null) {
                    var156 = this.dir;
                } else {
                    var156 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                e.bump(0.3 * var156 * ratio, ratio * -0.3, null);
            }
            this.onAfterHit(e, atk);
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, range * 24.0 * 1.3, 2.5, 1.5, null);
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, range * 24.0, 300543, 4871097);
        this._level.viewport.shakeS(0.4, 0.4, 1.0);
    }
}
