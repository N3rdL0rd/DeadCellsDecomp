// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import level.Room;
import ui.HUD;
import ui.LightTip;
import ui.Pointer;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TriggeredDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [64804, 30924, 47977, 38538];

    @:s public var markerCustomId: String;

    public function new(lvl: pr.Level, x: Int, y: Int, customId: String, opened: Bool = false) {
        super(lvl, x, y);
        this.markerCustomId = customId;
        this.hei = 96.0;
        this.radius = 24.0;
        this.locked = true;
        super.set_breakable(false);
        this.autoClose = false;
        this.triggerability = Triggerability.Always;
        super.set_closed(!opened);
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (roomAt.rTemplate == "CemCavernExit") {
            var userStory: tool.StoryManager = this._level.game.user.story;
            var counter: Null<Int> = (userStory.counters.exists("cavernDoorOpened") ? userStory.counters.get("cavernDoorOpened") : 0);
            if (counter == 1) {
                super.set_closed(false);
            }
        }
        var roomAt2: Room;
        if (this._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
        }
        if (roomAt2.rType == "Collector") {
            super.initLife(Std.int(cast 2), null);
            super.setAffectS(26, 99999.0);
            super.set_breakable(true);
            var user: User = (this._level == null ? null : this._level.game.user);
            if (user.br_numActivated() == 5) {
                this.broken = true;
                super.set_closed(false);
                this.life = 0;
            }
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this._closed) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (!levelMap.hasMarker("NoMinimap", this.cx, this.cy)) {
                HUD.ME.minimap.track(this, 14300965, "minimapMagicGate", null, null, null, null, null);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this._breakable) {
            super.initDoorSkin((this.broken ? "collectorDoorBroken" : "collectorDoor"), "collectorDoorSide", "hingeBigDoors", null, 7, null);
            this.openSideId = "collectorDoorSideOpen";
        } else {
            super.initDoorSkin("magicDoor", "magicDoorSide", "hingeBigDoors", "magicDoorGradient", null, null);
        }
        if (this._breakable) {
            super.enableBar(13336905, true);
        }
    }

    public override function onDie(): Void {
        super.onDie();
        var face: HSprite = this.face;
                face.set(null, "collectorDoorBroken");
        this.side.set_visible(false);
    }

    public override function updateDoorSkin(): Void {
        super.updateDoorSkin();
        this.side.set_visible(this.spr.visible && this.life > 0);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var msg: String;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        msg = roomAt.rType;
        if (msg == "Collector") {
            msg = GetText.inlineL113(Lang.t, "Cette porte ne s'ouvrira pas si j'ai encore des cellules sur moi.", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(msg, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown;
                    byCd = by.cd;
                    var byCd2: tool.Cooldown;
                    byCd2 = by.cd;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = by.cd.fastCheck.get(226492416);
                    byCd._setF(226492416, (get2 == null ? 0.0 : get2.frames) / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            msg = roomAt2.rTemplate;
            if (msg == "PerkShop") {
                msg = GetText.inlineL113(Lang.t, "Cette porte ne s'ouvrira pas tant que je n'aurai pas choisi des Mutations.", null);
                if (by.life > 0 && !by.destroyed) {
                    by.say(msg, null, null, null);
                    if (by.lastSay != null) {
                        var byCd3: tool.Cooldown;
                        byCd3 = by.cd;
                        var byCd4: tool.Cooldown;
                        byCd4 = by.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = by.cd.fastCheck.get(226492416);
                        byCd3._setF(226492416, (get4 == null ? 0.0 : get4.frames) / by.cd.baseFps * 0.7 * byCd4.baseFps, false);
                        by.lastSay.hideBg();
                        by.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                msg = roomAt3.rTemplate;
                if (msg == "BossRushUpChoice") {
                    msg = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_TIER_DOOR_HINT", null);
                    if (by.life > 0 && !by.destroyed) {
                        by.say(msg, null, null, null);
                        if (by.lastSay != null) {
                            var byCd5: tool.Cooldown;
                            byCd5 = by.cd;
                            var byCd6: tool.Cooldown;
                            byCd6 = by.cd;
                            var get6: tool.Cooldown.ToolCdInst;
                            get6 = by.cd.fastCheck.get(226492416);
                            byCd5._setF(226492416, (get6 == null ? 0.0 : get6.frames) / by.cd.baseFps * 0.7 * byCd6.baseFps, false);
                            by.lastSay.hideBg();
                            by.lastSay.tf.set_textColor(16777215);
                        }
                    }
                } else {
                    var msg2: String;
                    msg2 = switch (Std.random(4)) {
                        case 1: GetText.inlineL113(Lang.t, "Je ne peux pas l'ouvrir d'ici.", null);
                        case 2: GetText.inlineL113(Lang.t, "Cette porte est bloquée...", null);
                        case 3: GetText.inlineL113(Lang.t, "Un mécanisme bloque la porte.", null);
                        default: GetText.inlineL113(Lang.t, "Cette porte s'ouvre depuis un autre endroit.", null);
                    }
                    if (by.life > 0 && !by.destroyed) {
                        by.say(msg2, null, null, null);
                        if (by.lastSay != null) {
                            var byCd7: tool.Cooldown;
                            byCd7 = by.cd;
                            var byCd8: tool.Cooldown;
                            byCd8 = by.cd;
                            var get8: tool.Cooldown.ToolCdInst;
                            get8 = by.cd.fastCheck.get(226492416);
                            byCd7._setF(226492416, (get8 == null ? 0.0 : get8.frames) / by.cd.baseFps * 0.7 * byCd8.baseFps, false);
                            by.lastSay.hideBg();
                            by.lastSay.tf.set_textColor(16777215);
                        }
                    }
                }
            }
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (this._closed) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var value: Float = by.cx + by.xr - (this.cx + this.xr);
            var value2: Float = by.cy + by.yr - 0.020833333333333332 * by.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
            if (Math.sqrt(value * value + value2 * value2) >= 6.0 && !this.cd._hasSetF(-1780482048, 99999.0 * this.cd.baseFps, false)) {
                var e: Pointer;
                e = new Pointer(this, GetText.inlineL113(Lang.t, "Porte ouverte", null), 12.0, 7308211);
                e.killOnReach = true;
            }
            super.openFast(((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1), null);
            if (Std.is(trigger, en.inter.PressurePlate) && !(cast trigger : en.inter.PressurePlate).multiUse) {
                super.applyPermanentlyOpen();
            }
        } else {
            super.closeFast(null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.TriggeredDoor.__eclids;
    }
}
