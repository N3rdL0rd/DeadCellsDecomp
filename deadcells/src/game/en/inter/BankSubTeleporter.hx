// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import ui.Text;

class BankSubTeleporter extends en.inter.SubTeleporter {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BankSubTeleporter);
    public static var __eclids: Array<Int> = [29598, 46206, 47977, 38538];

    public var activated: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, toRid: Int, id: String) {
        this.activated = false;
        super(lvl, x, y, toRid, id);
    }

    public function get_heroHasCard(): Bool {
        if (!this._level.game.hero.inventory.hasItem("BankFloor2Keycard")) {
            return this._level.game.hero.inventory.hasItem("BankFloor3Keycard");
        }
        return true;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.tpId == "MI_BankChallenge") {
            e.addActivate(GetText.inlineL113(Lang.t, "U28_END_CHALLENGE_TP_TEXT", null), null, null);
        }
        if (this.tpId != null && this.tpId.lastIndexOf("BankFloorTP", null) != -1) {
            e.addActivate(GetText.inlineL113(Lang.t, "U28_END_FLOOR_TP_TEXT", null), null, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var to: { var isTeleporter: Bool; var pt: tool.CPoint; } = super.getTarget(true);
        if (to == null) {
            super.failed(by);
            return;
        }
        if (this.tpId == null) {
            return;
        }
        var tpId2: String = this.tpId;
        switch (tpId2) {
            case "BankFloorTP1", "BankFloorTP2":
                if (!this.get_heroHasCard() && !this.activated) {
                    if (!this.cd.fastCheck.exists(8388608)) {
                        super.popText(GetText.inlineL113(Lang.t, "U28_END_TP_NEED_KEY", null), cast(Text.COLORS.get("LO"), Int));
                    }
                    return;
                }
                (pr.Level.inlineL41(this._level.entitiesByClass, 44218) : Array<en.inter.elevator.MultiFloorElevator>)[0].callFromLevel(to.pt.cy);
                this.activated = true;
                new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, null, null);
                return;
            case "MI_BankChallenge":
                new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, function() {}, () -> (pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<en.MIChallengeRoom>)[0].endChallenge(true));
                return;
            default:
                this.activated = true;
                new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, null, null);
                return;
        }
    }

    public override function getCLID(): Int {
        return en.inter.BankSubTeleporter.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.activated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankSubTeleporter.__eclids;
    }

    public static function __anon_23292(): Void {
    }
}
