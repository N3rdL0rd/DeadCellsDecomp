// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.Delayer;
import libs.data.GetText;
import libs.heaps.slib.HSprite;

class DookuInteractionProjectileWave extends en.dookuInteractions.DookuInteraction {
    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "ProjectileWave";
        this.ID = 4;
    }

    public override function initTexts(): Void {
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_PROJECTILEWAVE_01", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_PROJECTILEWAVE_02", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_PROJECTILEWAVE_03", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_PROJECTILEWAVE_04", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_PROJECTILEWAVE_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var flag: Bool;
        if (super.canTrigger() && this.parent.hero != null) {
            var parentHero: en.Hero = this.parent.hero;
            var roomAt: Room;
            if (parentHero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (parentHero._level == null ? null : parentHero._level.map);
                roomAt = levelMap.getRoomAt(parentHero.cx, parentHero.cy);
            }
            flag = roomAt != null;
        } else {
            flag = false;
        }
        var roomAt2: Room;
        if (flag) {
            var parentHero2: en.Hero = this.parent.hero;
            if (parentHero2._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (parentHero2._level == null ? null : parentHero2._level.map);
                roomAt2 = levelMap2.getRoomAt(parentHero2.cx, parentHero2.cy);
            }
        } else {
            return false;
        }
        return roomAt2.rType == "Combat";
    }

    public override function dynOnExecute(): Void {
        var dmgTier: Int = this.parent._level.map.mobDmgTier;
        var lifeTier: Int = this.parent._level.map.mobLifeTier;
        var cx: Int = Std.int(this.parent.cx + cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.offsetCx, Float) * this.parent.dir);
        var cy: Int = Std.int(this.parent.cy + cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.offsetCy, Float));
        var shootAng: Float = (this.parent.dir == -1 ? Math.PI : 0.0);
        for (i in 0...(cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.count) {
            this.parent.delayer.addS(null, (() -> {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.parent, (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.power, this.parent._level.map.mobDmgTier);
                var ctorReceiver = this.parent;
                var ctorInput: Float = cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.speed, Float);
                var b: en.bu.DookuFireBall = new en.bu.DookuFireBall(ctorReceiver, atk, shootAng, ctorInput, 16737860, false);
                b.init();
                b.set_team(this.parent._level.teamMob);
                b.dx = this.parent.dir * (cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.speed, Float) / 30.0);
                b.dy = 0.0;
                b.initOrigin(cx * 24, cy * 24 + cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.offsetY, Float) * i);
                b.maxDist = 840.0;
                b.tail = en.BulletTail.Line(16737860, 1.0, null);
                var bSpr: HSprite = b.spr;
                bSpr.scaleX = 1.0;
                bSpr.scaleY = 1.0;
                b.ignoreWalls = true;
                var p: libs.heaps.HParticle = this.parent._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.parent.dir);
            } : Void -> Void), cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.delay, Float) * i);
        }
    }
}
