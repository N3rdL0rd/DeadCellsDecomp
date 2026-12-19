// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.Delayer;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ArmoryButton extends en.Interactive {
    public static var __eclids: Array<Int> = [10295, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ArmoryButton);

    public var isActivated: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "switchCopper", null, null, null, null, null, null);
        super.setGlowColor(10946356, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public function deactivate(): Void {
        this.isActivated = true;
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
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchCopper_off") {
            spr2.groupName = "switchCopper_off";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var51: LibGroup;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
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

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.isActivated = true;
        this._level.fx.activateATSwitch(this, 10946356);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 10946356);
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
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchCopper_off") {
            spr2.groupName = "switchCopper_off";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var30: LibGroup;
            if (groupName2 == null) {
                var30 = lib3.currentGroup;
            } else {
                var30 = lib3.groups.get(groupName2);
            }
            spr2.group = var30;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var93: LibGroup;
            if (groupName3 == null) {
                var93 = lib2.currentGroup;
            } else {
                var93 = lib2.groups.get(groupName3);
            }
            var var35: FrameData;
            if (var93 == null) {
                var35 = null;
            } else {
                var35 = var93.frames[0];
            }
            spr2.frameData = var35;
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
        var var44: Room;
        if (this._level == null) {
            var44 = null;
        } else {
            var var45: LevelMap;
            if (this._level == null) {
                var45 = null;
            } else {
                var45 = this._level.map;
            }
            var44 = var45.getRoomAt(this.cx, this.cy);
        }
        if (var44 == null) {
            return;
        }
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            var var145: Room;
            if (item._level == null) {
                var145 = null;
            } else {
                var var147: LevelMap;
                if (item._level == null) {
                    var147 = null;
                } else {
                    var147 = item._level.map;
                }
                var145 = var147.getRoomAt(item.cx, item.cy);
            }
            var var48: Room;
            if (this._level == null) {
                var48 = null;
            } else {
                var var153: LevelMap;
                if (this._level == null) {
                    var153 = null;
                } else {
                    var153 = this._level.map;
                }
                var48 = var153.getRoomAt(this.cx, this.cy);
            }
            if (var145 == var48) {
                var var165: Float;
                var165 = item.cx + item.xr - (this.cx + this.xr);
                if ((var165 < 0.0 ? -var165 : var165) < 3.0) {
                    item.inArmory = false;
                    item.hasGravity = true;
                    item.deinterlaceBumpStrength = 0.5;
                } else {
                    var itemDelayer: Delayer;
                    itemDelayer = item.delayer;
                    var var173: (Void -> Void);
                    var173 = function() {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        var from: Float = (item.cy + item.yr) * 24.0 - item.hei * 0.5;
        var to: Float = from - 192.0;
        var t: Array<Float> = [0.0];
        var itemTw: Tweenie = item.tw;
        var var11: (Void -> Dynamic) = () -> t[0];
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (_setV) -> t[0] = cast(_setV, Float);
        var14 = var13;
        var _tween: Tween = itemTw.create_(var12, var14, null, 1.0, TType.TEaseOut, 700.0);
        var tw: Tween = _tween;
        _tween.onUpdate = () -> item.setPosPixel((item.cx + item.xr) * 24.0, from + (to - from) * t[0]);
        _tween.onEnd = () -> item.destroy();
    };
                    var itemCy: Int;
                    itemCy = item.cy;
                    var var178: Room;
                    if (item._level == null) {
                        var178 = null;
                    } else {
                        var var180: LevelMap;
                        if (item._level == null) {
                            var180 = null;
                        } else {
                            var180 = item._level.map;
                        }
                        var178 = var180.getRoomAt(item.cx, item.cy);
                    }
                    itemDelayer.addS(null, var173, 0.1 * (itemCy - (19 + var178.y)));
                }
            }
        }
        for (btn in (cast pr.Level.inlineL41(this._level.entitiesByClass, 10295) : Array<en.inter.ArmoryButton>)) {
            var var198: Room;
            if (btn._level == null) {
                var198 = null;
            } else {
                var var200: LevelMap;
                if (btn._level == null) {
                    var200 = null;
                } else {
                    var200 = btn._level.map;
                }
                var198 = var200.getRoomAt(btn.cx, btn.cy);
            }
            var var205: Room;
            if (this._level == null) {
                var205 = null;
            } else {
                var var207: LevelMap;
                if (this._level == null) {
                    var207 = null;
                } else {
                    var207 = this._level.map;
                }
                var205 = var207.getRoomAt(this.cx, this.cy);
            }
            if (var198 == var205 && btn != this) {
                btn.deactivate();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ArmoryButton.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ArmoryButton.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ArmoryButton.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isActivated = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
