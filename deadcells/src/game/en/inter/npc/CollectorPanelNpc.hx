// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.CollectorPanel;

class CollectorPanelNpc extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [19243, 151, 47977, 38538];

    @:s public var itemPops: Int = 0;

    public function new(lvl: pr.Level, id: NpcId) {
        super(lvl, id);
    }

    public function setDoor(wantOpen: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
            var var12: Room;
            if (e._level == null) {
                var12 = null;
            } else {
                var var13: LevelMap = (e._level == null ? null : e._level.map);
                var12 = var13.getRoomAt(e.cx, e.cy);
            }
            var var14: Room;
            if (this._level == null) {
                var14 = null;
            } else {
                var var35: LevelMap = (this._level == null ? null : this._level.map);
                var14 = var35.getRoomAt(this.cx, this.cy);
            }
            if (var12 == var14 && !e.broken) {
                if (wantOpen && e._closed) {
                    var var40: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e.open(var40, null, null);
                    break;
                }
                if (!wantOpen && !e._closed && !this._level.game.user.itemMeta.hasPermanentItem("BossRune1")) {
                    e.closeFast(null);
                    break;
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        super.closeSay();
        this.openPanel();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(522190848, 0.3 * this.cd.baseFps, false);
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        h.revealBlueprints();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Float;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var27: Float;
            if (gameHero == null) {
                var27 = 99999.0;
            } else {
                var var33: Float;
                var33 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var46: Float;
                var46 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var27 = var33 * var33 + var46 * var46;
            }
            var5 = Math.sqrt(var27);
        }
        if (var5 <= 15.0 && !this.cd._hasSetF(522190848, 2.0 * this.cd.baseFps, false)) {
            if (this._level.game.hero.cells > 0 && this._level.game.user.itemMeta.hasItemToUnlock() || this._level.game.hero.blueprints.length != 0) {
                this.setDoor(false);
            } else {
                this.setDoor(true);
            }
        }
    }

    public function getIdleAnimForPanel(listMask: h2d.Mask): HSprite {
        var __dcNs: Null<Bool> = null;
        var var3: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var7: Null<Float> = 0.5;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, "npcCollectorIdle", var3);
        if (listMask != null) {
            listMask.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        return hSprite;
    }

    public function getPanelPixelOffset(): Int {
        return 30;
    }

    public function openPanel(): Void {
        new CollectorPanel(this);
    }

    public function onPanelClose(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CollectorPanelNpc.__eclids;
    }
}
