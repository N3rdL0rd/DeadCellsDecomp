// This file has been completely decompiled.
package en;
class GuacameleeChicken extends Entity {
    @:generated public static var __eclids: Array<Int> = [12759, 38538];

    public var speed: Float;
    public var hasItem: Bool;
    public var shouldCollide: Bool;
    public var hasTouched: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, hasItem: Null<Bool>) {
        super(lvl, x, y);
        this.baseWeight = 0.0;
        this.hasGravity = true;
        this.radius = 24.0;
        this.hasItem = cast(hasItem, Bool);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var dy: Float = (cast(hasItem, Bool) ? -0.5 : -(0.4 + Math.random() * 0.6));
        this.dy = dy;
        var speed: Float = (cast(hasItem, Bool) ? 0.75 : 0.3 + Math.random() * 0.7);
        this.speed = speed;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var value: Float = (cast(hasItem, Bool) ? 99999.0 : 1.0 + Math.random());
        var frames: Float = Math.ffloor(value * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(#if deadcells_windows 845152256 #else 843055104 #end);
        if (get2 == null || !(frames < get2.frames) || !false) {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(#if deadcells_windows 845152256 #else 843055104 #end, frames);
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
        var sprScaleY: Float = (this.hasItem ? 1.0 : 0.7 + Math.random() * 0.30000000000000004);
        this.sprScaleY = sprScaleY;
        this.sprScaleX = sprScaleY;
        super.setDepth(Const.DP_ROOM_WALLS);
        this.delayer.addS(null, () -> this.setDepth(Const.DP_ROOM_MAIN), 0.2);
        if (this.hasItem) {
            super.colorize(16711680, 0.3);
            this.delayer.addS(null, function(): Void { this.shouldCollide = true; }, 0.4);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (Std.random(3) == 0 && !this.hasItem) {
            this.jumpOffScreen();
        } else {
            var self = this;
            var dir: Int = (self.dir * -1 >= 0 ? 1 : -1);
            if (self.onDirChange != null && self.dir != dir) {
                self.onDirChange(dir);
            }
            @:bypassAccessor self.dir = dir;
            var dy: Float;
            if (this.hasItem) {
                dy = -0.5;
            } else {
                dy = -(0.5 + Math.random() * 0.5);
            }
            this.dy = dy;
            var speed: Float;
            if (this.hasItem) {
                speed = 0.5;
            } else {
                speed = 0.3 + Math.random() * 0.7;
            }
            this.speed = speed;
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_mushroom_land.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onTouch(e: Entity): Void {
        if (this.shouldCollide && Std.is(e, en.Hero) && !this.hasTouched) {
            this._level.fx.attackAnnounce(e);
            e.lookAt(this);
            var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            e.bump(dir * 0.4, -0.25, null);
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
        var speed: Float = (this.hasItem ? -0.5 : 0.3 + Math.random() * 0.2);
        this.speed = speed;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.GuacameleeChicken.__eclids;
    }
}
