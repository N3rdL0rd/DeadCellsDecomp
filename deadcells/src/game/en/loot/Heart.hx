// This file has been completely decompiled.
package en.loot;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Heart extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, big: Bool = false): en.loot.Heart {
        var e: en.loot.Heart = new en.loot.Heart(lvl, x, y, big);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [35536, 35645, 38538];

    public var big: Bool = false;
    public var forbiddenFx: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, big: Bool = false) {
        super(lvl, x, y);
        this.big = big;
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("pickLock");
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("pickLock", 0.2 * this.cd.baseFps, false);
        this.pickDist = 1.3;
        this.tailColor = 16749082;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        this.radius = 6.0;
        this.hei = 6.0;
        this.dy = -0.1;
        this.gravity = 0.02;
    }

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "RichterHeart", null, null, null, null, null, null);
        var sprScaleY: Float = (this.big ? 1.25 : 0.75);
        this.sprScaleY = sprScaleY;
        this.sprScaleX = sprScaleY;
        super.setDepth(Const.DP_FOREGROUND);
        var hSprite: HSprite = Assets.fx.h_get("forbidden", __dcNs, this.spr);
        this.forbiddenFx = hSprite;
        var forbiddenFxPivot: SpritePivot = this.forbiddenFx.pivot;
        forbiddenFxPivot.centerFactorX = 0.5;
        forbiddenFxPivot.centerFactorY = 0.5;
        forbiddenFxPivot.usingFactor = true;
        forbiddenFxPivot.isUndefined = false;
        var forbiddenFx: HSprite = this.forbiddenFx;
        forbiddenFx.scaleX = 0.8;
        forbiddenFx.scaleY = 0.8;
        this.forbiddenFx.alpha = 0.8;
        this.forbiddenFx.set_visible(false);
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        this.pickUpFeedBack();
        h.onPickupLoot(this);
    }

    public override function pickUpFeedBack(isHero: Bool = true): Void {
        if (this.big) {
            this._level.lAudio.playEvent(hxd.Res.sfx.inter.purpleDLC_RichterMode_Heart_Big01, null, null, null);
        } else {
            this._level.lAudio.playEvent(hxd.Res.sfx.inter.purpleDLC_RichterMode_Heart, null, null, null);
        }
    }

    public override function pickUpdate(): Void {
        for (h in this._level.getEntities(en.Hero)) {
            var spr: HSprite;
            spr = this.spr;
            var sprX: Float = this.spr.x;
            var radius: Float;
            radius = this.radius;
            var value: Float = sprX + this.radius;
            var cx: Int = h.cx;
            var cx2: Float = cx;
            var hXr: Float = h.xr;
            var value2: Float = cx2 + h.xr;
            var hRadius: Float = h.radius;
            var collideWithHero: Bool = value >= value2 * 24.0 - h.radius
                && (h.cx + h.xr) * 24.0 + h.radius >= this.spr.x - this.radius
                && this.spr.y + this.radius >= (h.cy + h.yr) * 24.0 - h.hei * 0.5 - h.hei * 0.5
                && this.spr.y - this.radius < (h.cy + h.yr) * 24.0 - h.hei * 0.5 + h.hei * 0.5;
            var hActiveSkillsManager: tool.hero.HeroActiveSkillsManager = h.activeSkillsManager;
            var rSkillManager: tool.hero.activeSkills.RichterActiveSkillsManager = (cast h.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
            var tr0_var361_2: Bool;
            if (collideWithHero) {
                tr0_var361_2 = this.sightCheck(h);
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2 && super.canBePickedUpBy(h)) {
                if (rSkillManager != null && rSkillManager.hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS) {
                    this.pickUp(h);
                    super.destroy();
                } else {
                    var forbiddenFx: HSprite;
                    forbiddenFx = this.forbiddenFx;
                    this.forbiddenFx.set_visible(true);
                    var flag2: Bool;
                    if (HUD.ME.heartCounter != null) {
                        var cd2 = HUD.ME.cd;
                        var value3 = 2.0 * HUD.ME.cd.baseFps;
                        var flag3: Bool;
                        if (cd2.has("heartHighlight")) {
                            flag3 = true;
                        } else {
                            var trCb: Void -> Void = null;
                            cd2.setF("heartHighlight", value3, true, trCb);
                            flag3 = false;
                        }
                        flag2 = !flag3;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        HUD.ME.heartCounter.highlight(16711680, 0.5);
                    }
                }
                break;
            }
            this.forbiddenFx.set_visible(false);
        }
    }

    public override function startMagnet(e: Entity): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Heart.__eclids;
    }
}
