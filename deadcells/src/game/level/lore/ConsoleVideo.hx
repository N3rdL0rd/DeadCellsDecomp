// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
class ConsoleVideo extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.ConsoleVideo);

    public var _pt: tool.CPoint;
    public var treasure: en.inter.TreasureChest;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public function get_pt(): tool.CPoint {
        if (this._pt == null) {
            var markerPoint: tool.CPoint = super.getMarkerPoint("treasure");
            this._pt = markerPoint;
            return markerPoint;
        }
        return this._pt;
    }

    public override function initGfx(): Void {
        var var11: tool.CPoint;
        var var14: tool.CPoint;
        super.initGfx();
        if (this.treasure != null) {
            this.treasure.destroy();
        }
        var level2: pr.Level = this.level;
        if (this._pt == null) {
            var11 = super.getMarkerPoint("treasure");
            this._pt = var11;
        } else {
            var11 = this._pt;
        }
        var cx2: Int = var11.cx;
        if (this._pt == null) {
            var14 = super.getMarkerPoint("treasure");
            this._pt = var14;
        } else {
            var14 = this._pt;
        }
        var treasureChest: en.inter.TreasureChest = new en.inter.TreasureChest(level2, cx2, var14.cy, null);
        treasureChest.init();
        this.treasure = treasureChest;
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        var var88: tool.CPoint;
        var var92: tool.CPoint;
        var e1: en.GroundPart;
        var n: Int = 0;
        super.onCustomEvent(id, e);
        var h: en.Hero = pr.Game.ME.hero;
        switch (id) {
            case "end":
                h.visible = true;
                h.resetHeadMode();
            case "go":
                super.getExaminable("treas").onActivate(h, false);
            case "init":
                h.visible = true;
                h.resetHeadMode();
                this.treasure.destroy();
                var level2: pr.Level = this.level;
                if (this._pt == null) {
                    var88 = super.getMarkerPoint("treasure");
                    this._pt = var88;
                } else {
                    var88 = this._pt;
                }
                var cx2: Int = var88.cx;
                if (this._pt == null) {
                    var92 = super.getMarkerPoint("treasure");
                    this._pt = var92;
                } else {
                    var92 = this._pt;
                }
                var treasureChest: en.inter.TreasureChest = new en.inter.TreasureChest(level2, cx2, var92.cy, null);
                treasureChest.init();
                this.treasure = treasureChest;
                e = super.getExaminable("treas");
                this.get_viewport().track(e, true);
                var var97: Int = 0;
                var var100: Array<en.GroundPart> = pr.Level.inlineL41(this.level.entitiesByClass, 45246);
                while (true) {
                    if (var97 >= var100.length) {
                        break;
                    }
                    e1 = var100[var97];
                    var97++;
                    e1.destroy();
                }
            case "kill":
                this.get_viewport().shakeS(0.2, 1.5, 2.0);
                h.visible = false;
                h.setHeadMode(tool.HeadMode.None, 99999.0, null);
                this.level.lAudio.playEvent(hxd.Res.load(h.get_infos().sounds.dmg).toSound(), null, null, null);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                this.get_fx().heavyMobDeath(h, 8136483);
            case "open":
                this.get_fx().footKick(h);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
                this.get_viewport().shakeS(1.0, 0.3, 0.6);
                this.treasure.open(h);
            case "rocks":
                this.get_viewport().shakeS(0.2, 0.5, 2.0);
                var y: Int = this.get_lMap().getCeilY(h.cx, h.cy, null, null);
                for (i in 0...n) {
                    pr.Game.ME.delayer.addS(null, () -> {
        var e: en.GroundPart = new en.GroundPart(this.level, h.cx, y, null, false, false);
        e.init();
        this.level.scroller.addChildAt(e.spr, Const.DP_ROOM_FRONT_HERO);
        e.disableAllPhysics(true);
        pr.Game.ME.delayer.addS(null, () -> e.collisionMode = CollisionMode.Normal, 0.5);
        var var48: Float = (h.cx + h.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
        var var51: Int = y * 24;
        var var55: Float = 1.0 + Math.random() * 9.0;
        e.setPosPixel(var48, var51 + var55);
        e.dy = 0.1 + Math.random() * 0.19999999999999998;
        return;
    }, 0.2 * i / (35 - 1) + Math.random() * 0.06);
                }
        }
    }

    public override function postUpdate(dt: Float): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var43: tool.CPoint;
        var var52: tool.CPoint;
        super.postUpdate(dt);
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(849346560)) {
            var10 = true;
        } else {
            var var27: Float = Math.ffloor(var24 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(849346560);
            if (get2 == null || !(var27 < get2.frames) || !false) {
                if (var27 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var27;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(849346560, var27);
                        cd2.fastCheck.set(849346560, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var fx: Fx = this.get_fx();
            if (this._pt == null) {
                var43 = super.getMarkerPoint("treasure");
                this._pt = var43;
            } else {
                var43 = this._pt;
            }
            var var49: Float = (var43.cx + 0.5) * 24.0;
            if (this._pt == null) {
                var52 = super.getMarkerPoint("treasure");
                this._pt = var52;
            } else {
                var52 = this._pt;
            }
            fx.flies(var49, (var52.cy + 1) * 24 - 72.0, cast 72, 60.0);
        }
    }

    public override function getCLID(): Int {
        return ConsoleVideo.__clid;
    }
}
