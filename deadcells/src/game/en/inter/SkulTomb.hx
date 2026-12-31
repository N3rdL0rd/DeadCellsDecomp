// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class SkulTomb extends en.Interactive {
    public static var __eclids: Array<Int> = [14789, 47977, 38538];

    @:s public var isBreak: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 19.200000000000003;
        this.baseWeight = 0.0;
        super.initLife(1.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(26, 99999.0);
        super.setAffectS(25, 99999.0);
        super.setAffectS(84, 99999.0);
        super.setAffectS(21, 99999.0);
        this.bumpResistance = 1.0;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "update26_CemeteryTombSkul_Clean", 0.5, cast 1, dpRoomBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            if (by != null) {
                return !Std.is(by, en.Bullet);
            }
            return true;
        }
        return false;
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (super.canReceiveAttack(a)) {
            return a.hasTag(18);
        }
        return false;
    }

    public override function onDie(): Void {
        if (this.isBreak) {
            return;
        }
        if (this._level.game.user.itemMeta.unlockItem("Skul")) {
            this._level.game.log.blueprint("Skul", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
            this._level.fx.dust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 16777215);
            var value: Null<Float> = 0.3;
            var value2: Null<Float> = 1.5;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }
        this._level.fx.destroySkullTomb(this, 16777215);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 19.200000000000003, 16777215, null, null);
        this._level.fx.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15704666, 8859423, this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0);
        this.spr.set(null, "update26_CemeteryTombSkul_Broken");
        this._level.lAudio.playEventAt(switch (Std.random(4)) {
            case 0: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break1.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 1: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break2.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 2: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break3.wav", hxd.res.Sound); }) : hxd.res.Sound);
            default: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break4.wav", hxd.res.Sound); }) : hxd.res.Sound);
        }, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        this.isBreak = true;
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SkulTomb.__eclids;
    }
}
