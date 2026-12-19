// This file has been completely decompiled.
package en;

import level.LevelAudio;

class ShovelPaint extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ShovelPaint);
    public static var __eclids: Array<Int> = [52640, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 24.0;
        this.radius = 19.200000000000003;
        super.initLife(3.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(26, 99999.0);
        super.setAffectS(25, 99999.0);
        super.setAffectS(21, 99999.0);
        super.setAffectS(84, 99999.0);
        super.disableAllPhysics();
        this.bumpResistance = 1.0;
    }

    public override function init(): Void {
        super.init();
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
        return super.canReceiveAttack(a) && a.sourceWeapon != null && a.sourceWeapon.wInfos.item == "Shovel";
    }

    public override function onDie(): Void {
        super.onDie();
        if (!this._level.game.user.itemMeta.hasRevealedItem("ShovelKnight") && !this._level.game.hero.hasBlueprint("ShovelKnight")) {
            this._level.game.user.itemMeta.unlockItem("ShovelKnight");
            this._level.game.log.blueprint("ShovelKnight", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.4);
            this._level.fx.dust((this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 7317724);
            var var20: Null<Float> = 0.3;
            var var21: Null<Float> = cast 1;
            if (var21 == null) {
                var21 = 0.1;
            }
            if (var20 == null) {
                var20 = 0.35;
            }
            this._level.fx.customMask(7317724, cast(var20, Float), 0.04, cast(var21, Float), cast(var21, Float) * 1.5, null);
        }
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var29: hxd.res.Sound = switch (random2) {
            case 0: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break1.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 1: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break2.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 2: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break3.wav", hxd.res.Sound); }) : hxd.res.Sound);
            default: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break4.wav", hxd.res.Sound); }) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var29, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "shovelPaint", 0.5, cast 1, Const.DP_ROOM_WALLS, null, null, null);
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getCLID(): Int {
        return en.ShovelPaint.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ShovelPaint.__eclids;
    }
}
