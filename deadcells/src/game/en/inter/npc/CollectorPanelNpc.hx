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
            var roomAt: Room;
            if (e._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                roomAt = levelMap.getRoomAt(e.cx, e.cy);
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt == roomAt2 && !e.broken) {
                if (wantOpen && e._closed) {
                    var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e.open(dir, null, null);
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
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 15.0 && !this.cd._hasSetF(522190848, 2.0 * this.cd.baseFps, false)) {
            if (this._level.game.hero.cells > 0 && this._level.game.user.itemMeta.hasItemToUnlock() || this._level.game.hero.blueprints.length != 0) {
                this.setDoor(false);
            } else {
                this.setDoor(true);
            }
        }
    }

    public function getIdleAnimForPanel(listMask: h2d.Mask): HSprite {
        var __dcNs: Null<Bool> = null;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, "npcCollectorIdle", n);
        if (listMask != null) {
            listMask.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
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
