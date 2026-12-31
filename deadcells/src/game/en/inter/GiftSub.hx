// This file has been completely decompiled.
package en.inter;

import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;

class GiftSub extends en.Interactive {
    public static var __eclids: Array<Int> = [44211, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 40.8;
        this.radius = 24.0;
        super.initLife(Std.int(cast 250), null);
        this.isAlwaysUpdated = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1180696576, this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(132120576, 2.5 * this.cd.baseFps, false);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function onCooldownEnd(k: String, s: Int): Void {
        super.onCooldownEnd(k, s);
        if (k == "giftTalk") {
            super.say(Lang.t.get("Ho. Ho. Ho.",null), 9181722, null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "christmasGiftSmall", 0.5, cast 1, dpRoomMain, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(132120576)) {
            var e: en.mob.Zombie = new en.mob.Zombie(this._level, this.cx, this.cy, (this._level == null ? null : this._level.map).mobDmgTier, (this._level == null ? null : this._level.map).mobLifeTier);
            e.init();
            e.setElite(false);
            e.eliteAnger();
            e.dx = -0.2;
            e.dy = -0.4;
            e.setNemesisTarget(this._level.game.hero);
            e.setAffectS(8, 1.5);
            e.setAffectS(66, 99999.0);
            e.addToLoot(LootType.InvItem(tool.InventItem.fromItem("HugeGem", null)));
            e.addToLoot(LootType.InvItem(tool.InventItem.fromItem("ChristmasKey", null)));
            var e2: en.mob.Mage360 = new en.mob.Mage360(this._level, this.cx, this.cy, (this._level == null ? null : this._level.map).mobDmgTier, (this._level == null ? null : this._level.map).mobLifeTier);
            e2.init();
            e2.setElite(true);
            e2.eliteAnger();
            e2.dx = 0.2;
            e2.dy = -0.5;
            e2.setAffectS(8, 2.0);
            e2.setAffectS(66, 99999.0);
            e2.setNemesisTarget(this._level.game.hero);
            e2.addToLoot(LootType.InvItem(tool.InventItem.fromItem("BigGem", null)));
            e2.addToLoot(LootType.InvItem(tool.InventItem.fromItem("ChristmasKey", null)));
            this._level.fx.giftExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15523809, 13640757, this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0);
            var value: Null<Float> = 0.15;
            var value2: Null<Float> = 0.6;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(5154541, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            this._level.viewport.shakeS(0.1, 0.5, 1.0);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.GiftSub.__eclids;
    }
}
