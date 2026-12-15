// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
class BankNpcDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.BankNpcDoor);
    public static var __eclids: Array<Int> = [28307, 30924, 47977, 38538];

    public var isMain: Bool;
    public var shine: Bool;
    public var banker: en.inter.npc.Banker;

    public function new(lvl: pr.Level, cx: Int, cy: Int, isMain: Bool) {
        this.shine = true;
        super(lvl, cx, cy);
        this.isMain = isMain;
        this.hei = 96.0;
        this.radius = 24.0;
        super.set_closed(true);
        this.autoClose = false;
        this.locked = true;
    }

    public override function init(): Void {
        var var2: en.inter.npc.Banker;
        super.init();
        var length2: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 37380) : Array<en.inter.npc.Banker>).length;
        if (length2 > 0) {
            var2 = (pr.Level.inlineL41(this._level.entitiesByClass, 37380) : Array<en.inter.npc.Banker>)[0];
        } else {
            var2 = null;
        }
        this.banker = var2;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("prisonBossDoor", "prisonBossDoorSide", "hingeBigDoors", null, null, null);
    }

    public function openAndUnlock(dir: Int = 1): Void {
        super.open(dir, null, null);
        this.locked = false;
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.locked && this._closed && this.banker != null) {
            this.banker.onHeroActivateDoor();
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var var4: Float;
        var var9: Bool;
        var var26: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var42: Bool;
        super.postUpdate();
        if (this.shine) {
            if (this._closed && this.locked) {
                cd2 = this.cd;
                var4 = 1.4 * this.cd.baseFps;
                if (cd2.fastCheck.exists(146800640)) {
                    var9 = true;
                } else {
                    var26 = Math.ffloor(var4 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(146800640);
                    if (get2 == null || !(var26 < get2.frames) || !false) {
                        if (var26 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var26;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(146800640, var26);
                                cd2.fastCheck.set(146800640, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var9 = false;
                }
                var42 = !var9;
            } else {
                var42 = false;
            }
            if (var42) {
                this._level.fx.doorShine(this, 3342335, 0.6, 0.8);
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.BankNpcDoor.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shine = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BankNpcDoor.__eclids;
    }
}
