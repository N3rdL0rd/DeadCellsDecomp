// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.PointLight;
import ui.Text;
class RiskOfRainRoom extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.RiskOfRainRoom);

    public var tw: Tweenie;
    public var golemLightSpr: HSprite;
    public var golemLight: PointLight;
    public var droneLightSpr: HSprite;
    public var droneLight: PointLight;
    public var stayAliveText: Text;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.tw = new Tweenie(60.0);
        this.golemLightSpr = super.getSprite("RoR_golem_light");
        this.droneLightSpr = super.getSprite("RoR_drone_light");
        this.startGolemFadeOutTw();
    }

    public override function attachSprite(sInf: { var blendMode: Int; var cx: Float; var cy: Float; var depth: Int; @:optional var flags: Null<Int>; @:optional var frame: Null<Int>; @:optional var layerConf: String; @:optional var light: String; var offsetX: Float; var offsetY: Float; @:optional var spriteId: String; }): Bool {
        var lights2: Array<PointLight>;
        var lights3: Array<PointLight>;
        if (super.attachSprite(sInf)) {
            if (sInf.light == "RiskOfRainGolem") {
                lights2 = cast this.lights;
                this.golemLight = lights2[lights2.length - 1];
            } else {
                if (sInf.light == "RiskOfRainDrone") {
                    lights3 = cast this.lights;
                    this.droneLight = lights3[lights3.length - 1];
                }
            }
        } else {
            return false;
        }
        return true;
    }

    public function startGolemFadeOutTw(): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var twDuration: Float = 1.5 + Math.random() * 0.5;
        var lightValue: Float = 0.2 + Math.random() * 0.2;
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.golemLightSpr.alpha;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.golemLightSpr.alpha = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, lightValue, twDuration * 1000.0);
        var fadeOutTw: Tween = _tween;
        _tween.onEnd = this.startGolemFadeInTw;
    }

    public function startGolemFadeInTw(): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var twDuration: Float = 1.5 + Math.random() * 0.5;
        var lightValue: Float = 0.5 + Math.random() * 0.5;
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.golemLightSpr.alpha;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.golemLightSpr.alpha = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, lightValue, twDuration * 1000.0);
        var fadeInTw: Tween = _tween;
        _tween.onEnd = this.startGolemFadeOutTw;
    }

    public override function onDropLoot(e: en.inter.Examinable, by: Entity, examinableId: String): Void {
        var chestSpritePivot: SpritePivot;
        var var19: LibGroup;
        var var54: LibGroup;
        var var24: FrameData;
        super.onDropLoot(e, by, examinableId);
        var chestSprite: HSprite = super.getSprite("RoR_chest");
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (chestSprite.allocated && chestSprite.lib != null) {
                chestSprite.lib.removeChild(chestSprite);
            }
            chestSprite.lib = null;
            if (chestSprite.allocated) {
                chestSprite.lib.addChild(chestSprite);
            }
            if (chestSprite.pivot.isUndefined) {
                chestSpritePivot = chestSprite.pivot;
                chestSpritePivot.centerFactorX = chestSprite.lib.defaultCenterX;
                chestSpritePivot.centerFactorY = chestSprite.lib.defaultCenterY;
                chestSpritePivot.usingFactor = true;
                chestSpritePivot.isUndefined = false;
            }
        }
        if (chestSprite.groupName != "RoR_chestOpen") {
            chestSprite.groupName = "RoR_chestOpen";
        }
        if (!chestSprite.destroyed && chestSprite.lib != null && chestSprite.groupName != null) {
            var chestSpriteLib2: SpriteLib = chestSprite.lib;
            var chestSpriteGroupName: String = chestSprite.groupName;
            if (chestSpriteGroupName == null) {
                var19 = chestSpriteLib2.currentGroup;
            } else {
                var19 = chestSpriteLib2.groups.get(chestSpriteGroupName);
            }
            chestSprite.group = var19;
            var chestSpriteLib: SpriteLib = chestSprite.lib;
            var chestSpriteGroupName2: String = chestSprite.groupName;
            if (chestSpriteGroupName2 == null) {
                var54 = chestSpriteLib.currentGroup;
            } else {
                var54 = chestSpriteLib.groups.get(chestSpriteGroupName2);
            }
            if (var54 == null) {
                var24 = null;
            } else {
                var24 = var54.frames[0];
            }
            chestSprite.frameData = var24;
            if (chestSprite.frameData == null) {
                throw 'Unknown frame: ${chestSprite.groupName}(${0})';
            }
            if (chestSprite.rawTile == null) {
                chestSprite.rawTile = chestSprite.lib.pages[chestSprite.frameData.page].clone();
            } else {
                chestSprite.rawTile.setTexture(chestSprite.lib.pages[chestSprite.frameData.page].innerTex);
            }
            if (chestSprite.lastPage != chestSprite.frameData.page && chestSprite.onPageChange != null) {
                chestSprite.onPageChange();
            }
            chestSprite.lastPage = chestSprite.frameData.page;
            chestSprite.setFrame(0);
        } else {
            chestSprite.setEmptyTexture();
        }
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        var stayAliveText2: Text;
        var stayAliveText3: Text;
        super.onCustomEvent(id, e);
        var h: en.Hero = pr.Game.ME.hero;
        switch (id) {
            case "magmaWorm":
                (new en.RorMagmaWorm(h._level, e.cx, e.cy)).init();
            case "rorChest":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "LaserGlaive", e.cx, e.cy);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_ror_chest.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            case "rorStayAlive":
                if (this.stayAliveText == null) {
                    this.stayAliveText = new Text(null, false, false, 1.0, null, null);
                    this.stayAliveText.set_textColor(16777215);
                    this.stayAliveText.set_textAlign(h2d.Align.Center);
                    this.stayAliveText.set_text(GetText.inlineL113(Lang.t, "U32_ROR_STAY_ALIVE", null));
                    stayAliveText2 = this.stayAliveText;
                    stayAliveText2.posChanged = true;
                    stayAliveText2.x = (e.cx + e.xr) * 24.0 - 7.199999999999999;
                    stayAliveText2.posChanged = true;
                    stayAliveText2.y = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - 146.39999999999998;
                    h._level.scroller.addChildAt(this.stayAliveText, Const.DP_FOREGROUND_FX);
                } else {
                    stayAliveText3 = this.stayAliveText;
                    if (stayAliveText3 != null && stayAliveText3.parent != null) {
                        stayAliveText3.parent.removeChild(stayAliveText3);
                    }
                }
            case "rorUkulele":
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_ror_ukulele.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function postUpdate(dt: Float): Void {
        var var13: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate(dt);
        this.tw.update(dt);
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(853540864)) {
            var13 = true;
        } else {
            var var33: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(853540864);
            if (get2 == null || !(var33 < get2.frames) || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(853540864, var33);
                        cd2.fastCheck.set(853540864, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var13 = false;
        }
        if (!var13) {
            var var60: Float = this.droneLightSpr.alpha + Math.random() * 0.5 * (Std.random(2) * 2 - 1);
            this.droneLightSpr.alpha = (var60 < 0.0 ? 0.0 : (var60 > 1.0 ? 1.0 : var60));
        }
        var lightConfDrone: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get("RiskOfRainDrone");
        var lightConfGolem: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get("RiskOfRainGolem");
        this.droneLight.shader.intensity__ = cast(lightConfDrone.intensity, Float) * this.droneLightSpr.alpha;
        this.golemLight.shader.intensity__ = cast(lightConfGolem.intensity, Float) * this.golemLightSpr.alpha;
    }

    public override function dispose(): Void {
        super.dispose();
        this.tw.destroy();
    }

    public override function getCLID(): Int {
        return RiskOfRainRoom.__clid;
    }
}
