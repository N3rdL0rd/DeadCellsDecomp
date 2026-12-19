// This file has been completely decompiled.
package en;
class GuacameleeChicken extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.GuacameleeChicken);
    public static var __eclids: Array<Int> = [12759, 38538];

    public var speed: Float;
    public var hasItem: Bool;
    public var shouldCollide: Bool;
    public var hasTouched: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, hasItem: Null<Bool>) {
        this.hasTouched = false;
        super(lvl, x, y);
        this.baseWeight = 0.0;
        this.hasGravity = true;
        this.radius = 24.0;
        this.hasItem = cast(hasItem, Bool);
        var var9: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var9) {
            this.onDirChange(var9);
        }
        this.dir = var9;
        var var38: Float;
        if (cast(hasItem, Bool)) {
            var38 = -0.5;
        } else {
            var38 = -(0.4 + Math.random() * 0.6);
        }
        this.dy = var38;
        var var43: Float;
        if (cast(hasItem, Bool)) {
            var43 = 0.75;
        } else {
            var43 = 0.3 + Math.random() * 0.7;
        }
        this.speed = var43;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var49: Float;
        if (cast(hasItem, Bool)) {
            var49 = 99999.0;
        } else {
            var49 = 1.0 + Math.random();
        }
        var var58: Float = Math.ffloor(var49 * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(#if deadcells_windows 845152256 #else 843055104 #end);
        if (get2 == null || !(var58 < get2.frames) || !false) {
            if (var58 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var58;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(#if deadcells_windows 845152256 #else 843055104 #end, var58);
                    cd2.fastCheck.set(#if deadcells_windows 845152256 #else 843055104 #end, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_mushroom_jump.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "chickenBlue_fly", 0.5, cast 1, null, false, null, null);
        this.spr.get_anim().registerStateAnim("chickenBlue_fly", 0, 1.0, null);
        var var29: Float;
        if (this.hasItem) {
            var29 = 1.0;
        } else {
            var29 = 0.7 + Math.random() * 0.30000000000000004;
        }
        this.sprScaleY = var29;
        this.sprScaleX = var29;
        super.setDepth(Const.DP_ROOM_WALLS);
        this.delayer.addS(null, () -> this.setDepth(Const.DP_ROOM_MAIN), 0.2);
        if (this.hasItem) {
            super.colorize(16711680, 0.3);
            this.delayer.addS(null, () -> this.shouldCollide = true, 0.4);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (Std.random(3) == 0 && !this.hasItem) {
            this.jumpOffScreen();
        } else {
            var var26: Int = (this.dir * -1 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var26) {
                this.onDirChange(var26);
            }
            this.dir = var26;
            var var7: Float;
            if (this.hasItem) {
                var7 = -0.5;
            } else {
                var7 = -(0.5 + Math.random() * 0.5);
            }
            this.dy = var7;
            var var34: Float;
            if (this.hasItem) {
                var34 = 0.5;
            } else {
                var34 = 0.3 + Math.random() * 0.7;
            }
            this.speed = var34;
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_mushroom_land.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onTouch(e: Entity): Void {
        if (this.shouldCollide && Std.is(e, en.Hero) && !this.hasTouched) {
            this._level.fx.attackAnnounce(e);
            e.lookAt(this);
            var var8: Int;
            if (e == null) {
                var8 = this.dir;
            } else {
                var8 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            e.bump(var8 * 0.4, -0.25, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_kick_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            e.spr.get_anim().stopWithStateAnims();
            this.jumpOffScreen();
            this.dropItem("PolloPower");
            this.hasTouched = true;
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "chickenJumpOffScreen") {
            this.jumpOffScreen();
        }
    }

    public override function kill(): Void {
        super.kill();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.dx = this.dir * this.speed;
        if (!this.visible) {
            this.kill();
        }
    }

    public function jumpOffScreen(): Void {
        var var1: Float;
        if (this.hasItem) {
            var1 = -0.5;
        } else {
            var1 = 0.3 + Math.random() * 0.2;
        }
        this.speed = var1;
        this.dy = -(0.5 + Math.random() * 0.09999999999999998);
        this.collisionMode = CollisionMode.None;
        super.disableRepellingForS(99999.0, true);
        super.setDepth(Const.DP_FOREGROUND);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_mushroom_land.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function dropItem(k: String): Void {
        this._level.game.user.itemMeta.unlockItem(k);
        var i: tool.InventItem = tool.InventItem.fromItem(k, this._level.map.lootLevel);
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
        e.init();
        e.onDropAsLoot();
        e.dx = 0.25 * this._level.game.hero.dir;
    }

    public override function getCLID(): Int {
        return en.GuacameleeChicken.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasTouched = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.GuacameleeChicken.__eclids;
    }
}
