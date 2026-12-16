// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
class GiftSub extends en.Interactive {
    public static var __eclids: Array<Int> = [44211, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.GiftSub);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super(lvl, x, y);
        this.hei = 40.8;
        this.radius = 24.0;
        super.initLife(Std.int(cast 250), null);
        this.isAlwaysUpdated = true;
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1180696576);
        if (get2 == null || !(var25 < get2.frames) || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1180696576, var25);
                    cd2.fastCheck.set(1180696576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var49: Float = Math.ffloor(2.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(132120576);
        if (get3 == null || !(var49 < get3.frames) || !false) {
            if (var49 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var49;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(132120576, var49);
                    cd3.fastCheck.set(132120576, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function onCooldownEnd(k: String, s: Int): Void {
        super.onCooldownEnd(k, s);
        if (k == "giftTalk") {
            super.say(GetText.inlineL113(Lang.t, "Ho. Ho. Ho.", null), 9181722, null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "christmasGiftSmall", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
    }

    public override function fixedUpdate(): Void {
        var var10: LevelMap;
        var var43: LevelMap;
        var var64: LevelMap;
        var var68: LevelMap;
        var var115: Null<Int>;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(132120576)) {
            var var7: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var mobDmgTier2: Int = var10.mobDmgTier;
            if (this._level == null) {
                var43 = null;
            } else {
                var43 = this._level.map;
            }
            var zombie: en.mob.Zombie = new en.mob.Zombie(var7, cx2, cy2, mobDmgTier2, var43.mobLifeTier);
            zombie.init();
            zombie.setElite(false);
            zombie.eliteAnger();
            zombie.dx = -0.2;
            zombie.dy = -0.4;
            zombie.setNemesisTarget(this._level.game.hero);
            zombie.setAffectS(8, 1.5);
            zombie.setAffectS(66, 99999.0);
            zombie.addToLoot(LootType.InvItem(tool.InventItem.fromItem("HugeGem", null)));
            zombie.addToLoot(LootType.InvItem(tool.InventItem.fromItem("ChristmasKey", null)));
            var var60: pr.Level = this._level;
            var cx3: Int = this.cx;
            var cy3: Int = this.cy;
            if (this._level == null) {
                var64 = null;
            } else {
                var64 = this._level.map;
            }
            var mobDmgTier3: Int = var64.mobDmgTier;
            if (this._level == null) {
                var68 = null;
            } else {
                var68 = this._level.map;
            }
            var mage360: en.mob.Mage360 = new en.mob.Mage360(var60, cx3, cy3, mobDmgTier3, var68.mobLifeTier);
            mage360.init();
            mage360.setElite(true);
            mage360.eliteAnger();
            mage360.dx = 0.2;
            mage360.dy = -0.5;
            mage360.setAffectS(8, 2.0);
            mage360.setAffectS(66, 99999.0);
            mage360.setNemesisTarget(this._level.game.hero);
            mage360.addToLoot(LootType.InvItem(tool.InventItem.fromItem("BigGem", null)));
            mage360.addToLoot(LootType.InvItem(tool.InventItem.fromItem("ChristmasKey", null)));
            var fx2: Fx = this._level.fx;
            var var99: Float = this.cx + this.xr;
            var var110: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
            if (this.lastAtkData != null) {
                var115 = this.lastAtkData.dirSourceToTarget();
            } else {
                var115 = 0;
            }
            fx2.giftExplosion(var99 * 24.0, var110, 15523809, 13640757, var115);
            var var30: Null<Float> = 0.15;
            var var31: Null<Float> = 0.6;
            if (var31 == null) {
                var31 = 0.1;
            }
            if (var30 == null) {
                var30 = 0.35;
            }
            this._level.fx.customMask(5154541, cast(var30, Float), 0.04, cast(var31, Float), cast(var31, Float) * 1.5, null);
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

    public override function getCLID(): Int {
        return en.inter.GiftSub.__clid;
    }
}
