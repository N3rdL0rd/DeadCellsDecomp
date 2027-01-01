// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class BossPart extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    @:generated public static var __eclids: Array<Int> = [10622, 23585, 56110, 38538];

    public var dc: HSprite;
    public var bossKind: String;
    public var bossName: String;
    @:s public var forceDisplay: Bool = false;

    public function new(lvl: pr.Level, posX: Float, posY: Float, bossKind: String, forceDisplay: Bool = false) {
        super(lvl, "maillon", posX, posY);
        this.bossKind = bossKind;
        if (bossKind != "AmazonTactic" && bossKind != "AmazonBrutal") {
            if (bossKind == "AmazonSurvival") {
                this.bossName = "Amazons";
            } else {
                this.bossName = bossKind;
            }
        } else {
            this.bossName = null;
        }
        this.depth = Const.DP_ROOM_BACK_FX;
        this.forceDisplay = forceDisplay;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        this.dc = null;
        var flag: Bool;
        if (!(!this.forceDisplay && (this.bossKind == null || !this._level.game.user.userStats.hasSeenMob(this.bossKind)))) {
            var lib: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
            var str: String = "bossRests" + this.bossName;
            var frame: Int = 0;
            flag = str != null && frame >= 0 && lib.groups.exists(str) && (lib.groups.get(str) : LibGroup).frames.length > frame;
        } else {
            flag = false;
        }
        if (flag) {
            var hSprite: HSprite = Assets.lib.get("atlas/bossRushZone.atlas").h_get("bossRests" + this.bossName);
            this.dc = hSprite;
        } else {
            var flag2: Bool;
            if (this.bossName != null) {
                var lib: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
                var str2: String = "bossRests" + this.bossName + "Empty";
                var frame: Int = 0;
                flag2 = str2 != null && frame >= 0 && lib.groups.exists(str2) && (lib.groups.get(str2) : LibGroup).frames.length > frame;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var hSprite2: HSprite = Assets.lib.get("atlas/bossRushZone.atlas").h_get("bossRests" + this.bossName + "Empty");
                this.dc = hSprite2;
            }
        }
        if (this.dc != null) {
            super.createLight(16777215, 0.5, 7.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            var dcPivot: SpritePivot = this.dc.pivot;
            dcPivot.centerFactorX = 0.5;
            dcPivot.centerFactorY = 0.5;
            dcPivot.usingFactor = true;
            dcPivot.isUndefined = false;
            this.cont.addChild(this.dc);
            this.nrmShader = new NormalMap(this.dc.lib.getNormalMapFromSprite(this.dc));
            (cast this.dc.addShader(this.nrmShader) : NormalMap);
            this.dc.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.dc, "MainBackWalls");
            this.cont.addChildAt(this.dc, 1);
        } else {
            for (chain in this.chains) {
                chain.remove();
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(offset);
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        super.initTingle(dir, fromHero);
        if (en.deco.BossPart.tingleSounds == null) {
            en.deco.BossPart.tingleSounds = [hxd.Res.sfx.env.chain_bottle1, hxd.Res.sfx.env.chain_bottle2, hxd.Res.sfx.env.chain_bottle3, hxd.Res.sfx.env.chain_bottle4];
        }
        if (fromHero) {
            this._level.lAudio.playEventAt(en.deco.BossPart.tingleSounds[Std.random(en.deco.BossPart.tingleSounds.length)], (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossPart.__eclids;
    }
}
