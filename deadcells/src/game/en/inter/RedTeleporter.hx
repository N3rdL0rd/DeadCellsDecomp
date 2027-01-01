// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import shader.GlowKey;

class RedTeleporter extends en.Interactive {
    public static var __eclids: Array<Int> = [23651, 47977, 38538];

    @:s public var hasBeenUsed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 72.0;
        this.hasBeenUsed = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "redTeleporter", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, Assets.gameElements.getNormalMapFromGroup("redTeleporter"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        super.setAffectS(31, 99999.0);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 16771142, animationTextureMask: hxd.Res.rgbCloud.toTexture() }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
        var l: tool.EntityLight = super.createConfLight("RedTeleporter");
        l.offY = -5.0;
        var levelMap: LevelMap = this.getLevelMap();
        var genBit: Null<Int> = null;
        var lootBit: Null<Int> = null;
        var gameplayBit: Null<Int> = 3;
        var metaBit: Null<Int> = null;
        var visualBit: Null<Int> = null;
        var flags: Data.Level_flagsProps = levelMap.infos.flagsProps;
        if ((genBit != null ? flags.genFlags.toInt() & 1 << cast(genBit, Int) != 0 : (lootBit != null ? flags.lootFlags.toInt() & 1 << cast(lootBit, Int) != 0 : (gameplayBit != null ? flags.gameplayFlags.toInt() & 1 << cast(gameplayBit, Int) != 0 : (metaBit != null ? flags.metaFlags.toInt() & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? flags.visualFlags.toInt() & 1 << cast(visualBit, Int) != 0 : true)))))
            || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != Data.Level_group.Challenge && levelMap.infos.group != Data.Level_group.Transition) {
            if (this.getRoom() != null) {
                if (this.getRoom().rType == "TeleportGate" || this.getRoom().rType == "Corridor") {
                var value: Float;
                var value2: Float;
                    var level2: pr.Level = this._level;
                    var cx: Int = this.cx;
                    if (super.get_pf() == null) {
                        value = 0.0;
                    } else {
                        var cellX: Float = this.cx + this.xr;
                        var pf: Platform = super.get_pf();
                        var value4: Float = cellX - (pf.left + pf.wid - 1 + 1);
                        value = (value4 < 0.0 ? -value4 : value4);
                    }
                    if (super.get_pf() == null) {
                        value2 = 0.0;
                    } else {
                        var value5: Float = this.cx + this.xr - super.get_pf().left;
                        value2 = (value5 < 0.0 ? -value5 : value5);
                    }
                    var perma: Null<Bool> = true;
                    if (perma == null) {
                        perma = false;
                    }
                    (new en.inter.DarknessRemover(level2, cx + 2 * (value2 < value ? 1 : -1), this.cy, cast 3, perma)).init();
                }
            }
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (!this.getLevelMap().hasMarker("NoMinimap", this.cx, this.cy)) {
            if (this.getUser().itemMeta.hasPermanentItem("TeleportKey")) {
                HUD.ME.minimap.track(this, 15540223, "minimapRune", null, null, null, null, null);
            }
            if (this.hasBeenUsed) {
                var room: Room = this.getRoom();
                for (m in room.getMarkersOfType("RedTeleporter")) {
                    var t: tool.CPoint = new tool.CPoint(this.getRoom().x + m.cx, this.getRoom().y + m.cy);
                    if (t != null && t.cx == this.cx && t.cy == this.cy) {
                        continue;
                    }
                    this.hasBeenUsed = true;
                    HUD.ME.minimap.linkBetween(this.cx, this.cy, t.cx, t.cy);
                    break;
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip;
        if (!this._level.game.hero.inventory.hasItem("TeleportKey")) {
            e = super.createLightTip(null);
            e.setDelayS(1.0);
            e.addActivate(Lang.t._("Frotter"), null, 16767232);
        } else {
            e = super.createLightTip(null);
            e.addActivate(Lang.t._("Utiliser"), null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            return by.sightCheck(this, flag);
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!by.inventory.hasItem("TeleportKey")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("used", 0.7 * this.cd.baseFps, false);
            this._level.fx.electricPillar((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 24.0, 60.0, 2071776);
            this._level.lAudio.playEventAt(hxd.Res.sfx.inter.rune_tp_rub, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            return;
        }
        for (m in this.getRoom().getMarkersOfType("RedTeleporter")) {
            var t: tool.CPoint = new tool.CPoint(this.getRoom().x + m.cx, this.getRoom().y + m.cy);
            if (t != null && t.cx == this.cx && t.cy == this.cy) {
                continue;
            }
            if (!this.hasBeenUsed) {
                this.hasBeenUsed = true;
                HUD.ME.minimap.linkBetween(this.cx, this.cy, t.cx, t.cy);
            }
            new cine.RedTeleportation(by, this, t);
            break;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y += 6.0;
        if (this.cd.has("used")) {
            var spr3: HSprite = this.spr;
            var value: Float = spr3.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1) * this.cd.getRatio("used");
            spr3.y = value;
            var rate: tool.Cooldown = this.cd;
            if (!this.cd.hasSetF("shine", (0.06 + Math.random() * 0.09) * rate.baseFps, false)) {
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * Math.random(), 2071776, 72.0, 1.0 + Math.random() * 2.0, null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RedTeleporter.__eclids;
    }
}
