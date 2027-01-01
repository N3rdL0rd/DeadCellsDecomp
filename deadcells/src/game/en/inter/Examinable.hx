// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.LoreManager;
import ui.LightTip;
import ui.Saying;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Examinable extends en.Interactive {
    public static var __eclids: Array<Int> = [6498, 47977, 38538];

    @:s public var customId: String;
    @:s public var tipLabel: String;
    @:s public var loreMan: LoreManager;
    @:s public var examineFrom: Int;
    public var icon: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String) {
        super(lvl, x, y);
        this.customId = custId;
        Lang.t.get("Inspecter", null);
        this.tipLabel = "Inspecter";
        this.activationPriority = 1.0;
        this.radius = 12.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        this.detectsWater = false;
        super.disableAllPhysics();
        super.setAffectS(31, 99999.0);
    }

    public function setTip(s: String): en.inter.Examinable {
        this.tipLabel = s;
        return this;
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (Std.is(by, en.Hero)) {
            this.onActivate((cast by : en.Hero), false);
        }
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var hSprite: HSprite = Assets.gameElements.h_get("magnifier", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.icon = hSprite;
        this._level.scroller.addChildAt(this.icon, Const.DP_CTX_UI);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: HSprite = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get(this.tipLabel, null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon2: HSprite = this.icon;
        icon2.x = (this.cx + this.xr) * 24.0;
        icon2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.icon.set_visible(this.visible && !this._level.game.hasCinematic());
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero.focused != null && this == gameHero.focused && !this.cd.has("autoUse") && !this.cd.has("noTip")) {
            var icon3: HSprite = this.icon;
            var alpha2: Float = icon3.alpha;
            var value: Float = (1.0 - this.icon.alpha) * 0.5;
            icon3.alpha = alpha2 + value;
        } else {
            var icon4: HSprite = this.icon;
            var alpha3: Float = icon4.alpha;
            var value2: Float = (0.0 - this.icon.alpha) * 0.3;
            icon4.alpha = alpha3 + value2;
        }
        if (ui.Console.ME.flags.exists("lightTip")) {
            this.icon.alpha = 0.0;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                var levelMap: LevelMap = by.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = by.getLevelMap();
                    var byCx: Int = by.cx;
                    var belowByCy: Int = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, belowByCy)) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            levelMap3 = by.getLevelMap();
                            cx = by.cx;
                            cy = by.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && !this.cd.has("autoUse")) {
            var flag2: Bool = false;
            var n2: Null<Int> = null;
            var by2: Entity = by;
            return by.sightCheck(this, flag2);
        }
        return false;
    }

    public function closeAllTexts(): Void {
        for (e in this._level.getEntities(en.inter.Examinable)) {
            e.closeSay();
        }
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.lastSay.offset(0.0, -25.0);
    }

    public function narrate(by: Entity, str: String, c: Null<Int>): Void {
        this.closeAllTexts();
        this.lastSay = new Saying(by, str, c, null, null, null, null);
        this.lastSay.offset(0.0, -25.0);
    }

    public function enableAutoUse(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("autoUse", 99999.0 * this.cd.baseFps, false);
    }

    public function hideToolTip(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("noTip", 99999.0 * this.cd.baseFps, false);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.cd.hasSetF("used", this.cd.baseFps, false)) {
            return;
        }
        if (Main.GAME_VERSION < 8) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.triggerability = Triggerability.Never;
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("autoUse");
        var cd4: tool.Cooldown = this.cd;
        cd4.unset("noTip");
        if (this.loreMan != null) {
            this.loreMan.onExaminableActivation(this.customId, this, by);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("autoUse")) {
            for (e in this._level.getEntities(en.Hero)) {
                var level2: pr.Level = this._level;
                var flag: Bool;
                if (!this._level.game.hasCinematic()) {
                    var dist: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var cx3: Int = this.cx;
                            var cx2: Float = this.cx;
                            var xr2: Float = this.xr;
                            var value3: Float = cx2 + this.xr;
                            var eCx: Int = e.cx;
                            var eCx2: Float = e.cx;
                            var eXr: Float = e.xr;
                            var value4: Float = value3 - (eCx2 + e.xr);
                            var cy2: Int = this.cy;
                            var cy3: Float = this.cy;
                            var yr2: Float = this.yr;
                            var value5: Float = cy3 + this.yr;
                            var hei: Float;
                            hei = this.hei;
                            var value6: Float = value5 - 0.020833333333333332 * this.hei;
                            var eCy: Int = e.cy;
                            var eCy2: Float = e.cy;
                            var eYr: Float = e.yr;
                            var value7: Float = eCy2 + e.yr;
                            var eHei: Float = e.hei;
                            var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                            distSq = value4 * value4 + value8 * value8;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist <= 2.0;
                } else {
                    flag = false;
                }
                var tr0Var397_2: Bool;
                if (flag) {
                    tr0Var397_2 = this.sightCheck(e);
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    this.onActivate(e, false);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Examinable.__eclids;
    }
}
