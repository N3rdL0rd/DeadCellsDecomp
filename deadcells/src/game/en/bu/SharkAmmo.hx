// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.SpritePivot;
import tool.Weapon;
import en.Active;

class SharkAmmo extends en.loot.Ammo {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, parent: Entity): en.bu.SharkAmmo {
        var e: en.bu.SharkAmmo = new en.bu.SharkAmmo(lvl, x, y, i, parent);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public var victim: Entity;
    public var hero: en.Hero;
    public var hasSnapped: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, parent: Entity) {
        super(lvl, x, y, i, null);
        this.victim = null;
        this.hero = null;
        if (Std.is(parent, en.Hero)) {
            this.hero = (cast parent : en.Hero);
        }
        this.hasSnapped = false;
        var itemProps: Data.Item_props = i.getItemData().props;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("pickLock", cast(itemProps.duration2, Float) * this.cd.baseFps, false);
        this.radius *= cast(itemProps.size, Float);
        this.hei *= cast(itemProps.size, Float);
    }

    @:generated public static var __eclids: Array<Int> = [11566, 60619, 35645, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Shark_Weapon_Gnaw.atlas");
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        super.initSprite(lib, "gnaw", 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Shark_Weapon_Gnaw0_n));
        this.spr.get_anim().registerStateAnim("gnaw", 0, null, null);
    }

    public override function stickToEntity(b: en.Bullet, e: Entity): Void {
        var ang: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var value2: Float = 0.0;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var ang2: Float = ang;
        while (ang2 < -3.141592653589793) {
            ang2 += 6.283185307179586;
        }
        while (ang2 > 3.141592653589793) {
            ang2 -= 6.283185307179586;
        }
        var value4: Float = value2 - ang2;
        while (value4 < -3.141592653589793) {
            value4 += 6.283185307179586;
        }
        while (value4 > 3.141592653589793) {
            value4 -= 6.283185307179586;
        }
        var bDir: Int = ((value4 < 0.0 ? -value4 : value4) <= 1.57 ? 1 : -1);
        this.snapEntity(e, bDir);
        b.initAmmo(this);
    }

    public function snapEntity(e: Entity, bDir: Int): Void {
        var prct: Null<Float>;
        if (Std.is(e, en.Mob)) {
            super.setPosPixel((e.cx + e.xr) * 24.0 - bDir * e.radius * (Math.random() * 0.2), (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.radius * (0.2 + Math.random() * 0.3) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5 ? 1 : -1));
        } else {
            var eCellX: Float = e.cx + e.xr;
            var value2: Float = Math.random() * 7.0;
            super.setPosPixel(eCellX * 24.0 - bDir * (8.0 + value2), (this.cy + this.yr) * 24.0);
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.55;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.snappedEnt = e;
        var victimIsHero: Bool = false;
        if (Std.is(this.snappedEnt, en.Mob)) {
            this.victim = this.snappedEnt;
        } else {
            if (Std.is(this.snappedEnt, en.Hero)) {
                this.victim = this.snappedEnt;
                this.hero = (cast this.victim : en.Hero);
                victimIsHero = true;
            }
        }
        if (this.victim != null) {
            var item3: tool.InventItem = this.item;
            var inf: Data.Item = (item3.getItemData());
            var victim2: Entity = this.victim;
            victim2.dx *= 0.5;
            var victim3: Entity = this.victim;
            victim3.dy *= 0.5;
            super.cancelVelocities();
            var f: Float = this.victim.getDiminishingFactor(62, 1, 10, null);
            var value3: Float = cast(inf.props.duration, Float) * f;
            if (Std.is(this.victim, en.mob.Boss)) {
                prct = inf.props.prct;
            } else {
                prct = 1.0;
            }
            var duration: Float = value3 * cast(prct, Float);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("snapMaintain", duration * this.cd.baseFps, false);
            this.victim.setAffectS(15, duration);
            var dotDmg: Float = 0.0;
            if (this.hero != null) {
                dotDmg = this.hero.getDoTValue(this.item, inf.props.dotDps, this.victim, null);
            }
            this.hasEntityTouchChecks = false;
            if (victimIsHero) {
                this.hero.setAffectS(89, duration, dotDmg, null);
            } else {
                (cast this.victim : en.Mob).setAffectS(89, duration, dotDmg, null);
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var item4: tool.InventItem = this.item;
            cd3.setF("snapMaintain", cast(item4.getItemData().props.duration, Float) * cd4.baseFps, false);
        }
        this.snapOff = { ox: (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0, oy: (this.cy + this.yr) * 24.0 - (e.cy + e.yr) * 24.0, dir: e.dir };
        super.disableAllPhysics(this.hasEntityTouchChecks);
        super.cancelVelocities();
        this.hasSnapped = true;
    }

    public override function init(): Void {
        super.init();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.victim != null && this.cd.has("snapMaintain")) {
            var victim2: Entity = this.victim;
            victim2.dx *= 0.5;
            var victim3: Entity = this.victim;
            victim3.dy *= 0.5;
        }
    }

    public override function startMagnet(e: Entity): Void {
        super.startMagnet(e);
        this.hasEntityTouchChecks = false;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var flag: Bool;
        if (this.snappedEnt == null && Std.is(e, en.Mob) && e.canBeHitBy(this)) {
            flag = this.sightCheck(e);
        } else {
            flag = false;
        }
        if (flag) {
            var dir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
            this.dir = dir;
            var ang: Float;
            if (e == null) {
                ang = 0.0;
            } else {
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            this.baseAng = ang + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
            this.ang = this.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
            this.snapEntity(e, this.dir);
        }
    }

    public override function stickInWall(b: en.Bullet): Void {
        super.stickInWall(b);
        this._level.lAudio.playEventAt(hxd.Res.sfx.weapon.weapon_shark_hitfloor, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.SharkAmmo.__eclids;
    }

    public override dynamic function beforeFallFromEntity(): Void {
        this.victim = null;
        this.hasGravity = false;
    }
}
