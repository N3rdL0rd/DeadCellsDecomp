// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import ui.Tooltip;
class MoneyDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.MoneyDoor);
    public static var __eclids: Array<Int> = [15741, 30924, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, customId: Int) {
        super(lvl, x, y);
        this.hei = 96.0;
        this.radius = 24.0;
        if (customId == 1) {
            super.initLife(Const.scaleMobLifeToTier((cast 550 : Float), this._level.map.mobDmgTier), null);
        } else {
            super.initLife(Const.scaleMobLifeToTier((cast 290 : Float), this._level.map.mobDmgTier), null);
        }
        super.set_closed(true);
        super.set_breakable(cast(this.get_curse(), Int) > 0);
        this.locked = cast(this.get_curse(), Int) <= 0;
        this.autoClose = false;
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_gold.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public function get_price(): Null<Int> {
        var var3: Room;
        var var5: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var3 = var5.getRoomAt(this.cx, this.cy);
        }
        return var3.genData.doorCost;
    }

    public function get_curse(): Null<Int> {
        var var3: Room;
        var var5: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var3 = var5.getRoomAt(this.cx, this.cy);
        }
        return var3.genData.doorCurse;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this._breakable) {
            super.initDoorSkin("magicDoor", "magicDoorSide", "hingeBigDoors", "magicDoorGradient", null, null);
        } else {
            super.initDoorSkin((this.broken ? "goldDoorBroken" : "goldDoor"), "goldDoorSide", "hingeBigDoors", null, 7, null);
            this.openSideId = "goldDoorSideOpen";
        }
        super.setPermanentLightTip(Lang.t.untranslated(cast(this.get_price(), Int) + "{iconCoin@img}"), null, null);
        if (this._breakable) {
            super.enableBar(13336905, true);
        }
    }

    public override function updateDoorSkin(): Void {
        super.updateDoorSkin();
        this.gradient.set_visible(this.side.set_visible(this.spr.visible && this.life > 0));
        this.face.set_colorMatrix(this.hinge.set_colorMatrix(this.side.set_colorMatrix(null)));
    }

    public override function onDie(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var56: LibGroup;
        var var21: FrameData;
        super.onDie();
        var face2: HSprite = this.face;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (face2.allocated && face2.lib != null) {
                face2.lib.removeChild(face2);
            }
            face2.lib = null;
            if (face2.allocated) {
                face2.lib.addChild(face2);
            }
            if (face2.pivot.isUndefined) {
                pivot2 = face2.pivot;
                pivot2.centerFactorX = face2.lib.defaultCenterX;
                pivot2.centerFactorY = face2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (face2.groupName != "goldDoorBroken") {
            face2.groupName = "goldDoorBroken";
        }
        if (!face2.destroyed && face2.lib != null && face2.groupName != null) {
            var lib3: SpriteLib = face2.lib;
            var groupName2: String = face2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            face2.group = var16;
            var lib2: SpriteLib = face2.lib;
            var groupName3: String = face2.groupName;
            if (groupName3 == null) {
                var56 = lib2.currentGroup;
            } else {
                var56 = lib2.groups.get(groupName3);
            }
            if (var56 == null) {
                var21 = null;
            } else {
                var21 = var56.frames[0];
            }
            face2.frameData = var21;
            if (face2.frameData == null) {
                throw 'Unknown frame: ${face2.groupName}(${0})';
            }
            if (face2.rawTile == null) {
                face2.rawTile = face2.lib.pages[face2.frameData.page].clone();
            } else {
                face2.rawTile.setTexture(face2.lib.pages[face2.frameData.page].innerTex);
            }
            if (face2.lastPage != face2.frameData.page && face2.onPageChange != null) {
                face2.onPageChange();
            }
            face2.lastPage = face2.frameData.page;
            face2.setFrame(0);
        } else {
            face2.setEmptyTexture();
        }
        this._level.game.hero.curse(cast(this.get_curse(), Int), null);
        this._level.game.addScore(this, Std.int(cast 25));
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        if (this._level.game.data.money < cast(this.get_price(), Int)) {
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            return;
        }
        this.locked = false;
        by.substractMoney(cast(this.get_price(), Int));
        var price: Int = cast(this.get_price(), Int);
        by.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: price }), 16744448);
        var var73: Null<Float> = 0.2;
        var var75: Null<Float> = 0.3;
        if (var75 == null) {
            var75 = 0.1;
        }
        if (var73 == null) {
            var73 = 0.35;
        }
        this._level.fx.customMask(15979416, cast(var73, Float), 0.04, cast(var75, Float), cast(var75, Float) * 1.5, null);
        super.open(((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1), 400, 0.8);
        this._level.game.addScore(this, Std.int(cast 25));
        super.disableBar();
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: Tooltip = super.createLargeTip(null);
            e.text(GetText.inlineL113(Lang.t, "\"Payez le tribut, ou retournez sur vos pas !\"", null), 10333644, null);
            e.activate(GetText.inlineL113(Lang.t, "Payer", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        this.gradient.alpha = 0.93;
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = 0.5 * this.cd.baseFps;
        if (cd2.fastCheck.exists(864026624)) {
            var10 = true;
        } else {
            var var28: Float = Math.ffloor(var25 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(864026624);
            if (get2 == null || !(var28 < get2.frames) || !false) {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(864026624, var28);
                        cd2.fastCheck.set(864026624, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var pText2: Text = this.pText;
            var price: Int = cast(this.get_price(), Int);
            pText2.set_textColor((this._level.game.data.money >= price ? 16777100 : 16730152));
        }
        if (this._closed && cast(this.get_price(), Int) > 0 && !this.permanentLT.visible) {
            this.permanentLT.show();
        } else {
            if ((!this._closed || cast(this.get_price(), Int) <= 0) && this.permanentLT.visible) {
                this.permanentLT.hide();
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.MoneyDoor.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.MoneyDoor.__eclids;
    }
}
