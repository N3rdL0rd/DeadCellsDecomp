// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class BossPart extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.BossPart);
    public static var __eclids: Array<Int> = [10622, 23585, 56110, 38538];

    public var dc: HSprite;
    public var bossKind: String;
    public var bossName: String;
    public var forceDisplay: Bool;

    public function new(lvl: pr.Level, posX: Float, posY: Float, bossKind: String, forceDisplay: Bool = false) {
        this.forceDisplay = false;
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
        var var55: Bool;
        var var83: Bool;
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        this.dc = null;
        if (!(!this.forceDisplay && (this.bossKind == null || !this._level.game.user.userStats.hasSeenMob(this.bossKind)))) {
            var get2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
            var var53: String = "bossRests" + this.bossName;
            var frame: Int = 0;
            var55 = var53 != null && frame >= 0 && get2.groups.exists(var53) && (get2.groups.get(var53) : LibGroup).frames.length > frame;
        } else {
            var55 = false;
        }
        if (var55) {
            var rtSpriteSmooth18: Null<Bool> = null;
            var rtSpriteParent18: h2d.Object<Dynamic> = null;
            var hSprite: HSprite = new HSprite(Assets.lib.get("atlas/bossRushZone.atlas"), "bossRests" + this.bossName, 0);
            if (rtSpriteParent18 != null) {
                rtSpriteParent18.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth18 != null) {
                hSprite.smooth = rtSpriteSmooth18;
            }
            this.dc = hSprite;
        } else {
            if (this.bossName != null) {
                var get3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
                var var76: String = "bossRests" + this.bossName + "Empty";
                var frame: Int = 0;
                var83 = var76 != null && frame >= 0 && get3.groups.exists(var76) && (get3.groups.get(var76) : LibGroup).frames.length > frame;
            } else {
                var83 = false;
            }
            if (var83) {
                var rtSpriteSmooth40: Null<Bool> = null;
                var rtSpriteParent40: h2d.Object<Dynamic> = null;
                var hSprite2: HSprite = new HSprite(Assets.lib.get("atlas/bossRushZone.atlas"), "bossRests" + this.bossName + "Empty", 0);
                if (rtSpriteParent40 != null) {
                    rtSpriteParent40.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = 0.0;
                pivot3.centerFactorY = 0.0;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (rtSpriteSmooth40 != null) {
                    hSprite2.smooth = rtSpriteSmooth40;
                }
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
            en.deco.BossPart.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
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

    public override function getCLID(): Int {
        return en.deco.BossPart.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.forceDisplay ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("forceDisplay");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.BossPart.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.forceDisplay = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.forceDisplay = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossPart.__eclids;
    }
}
