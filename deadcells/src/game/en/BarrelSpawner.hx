// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;

class BarrelSpawner extends Entity {
    @:generated public static var __eclids: Array<Int> = [24487, 38538];

    @:s public var cooldown: Float;
    @:s public var lifeSpan: Float;
    @:s public var elapsedTime: Float;
    @:s public var launchDir: Int;
    public var announced: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, cooldown: Float, lifeSpan: Float = -1.0, delay: Float = 0.0) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.cooldown = cooldown;
        this.lifeSpan = lifeSpan;
        this.dir = dir;
        this.launchDir = dir;
        this.elapsedTime += cooldown - delay;
        this.isOutOfGame = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "barrelPipe", 0.5, 0.5, Const.DP_FOREGROUND_BG, null, null, null);
        var mobInfo = Data.mob.byId.get("ExplosiveBarrel");
        super.setGlowColor(cast(mobInfo.glowInnerColor, Int), mobInfo.glowOuterColor, null, null);
        if (this.launchDir == 0) {
            var spr: HSprite = this.spr;
            spr.rotation = Math.PI * 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.elapsedTime >= this.cooldown) {
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, this.cx, this.cy, false, false);
            barrel.init();
            barrel.setPosPixel((this.cx + 0.5) * 24.0, (this.cy + 1.5) * 24.0);
            var lifeSpan: Float = (this.lifeSpan >= 0.0 ? this.lifeSpan : 99999.0);
            barrel.duration = lifeSpan;
            barrel.durationOverriden = true;
            barrel.dir = this.launchDir;
            barrel.activate();
            barrel.bounce(true);
            barrel.bdy = 0.0;
            if (this.launchDir == 0) {
                barrel.bdx = 0.0;
            } else {
                barrel.bump(this.launchDir * 0.3, 0.0, null);
                var barrelSpr: HSprite = barrel.spr;
                barrelSpr.rotation = Math.PI * 0.5;
            }
            this.elapsedTime = 0.0;
            this.announced = false;
        } else {
            if (!this.announced && this.elapsedTime >= this.cooldown - Const.value0("MobAttackAnnounce")) {
                var flag: Bool;
                if (this._level.viewport != null) {
                    var viewport: Viewport;
                    viewport = this._level.viewport;
                    var dx: Float = (this.cx + this.xr) * 24.0 - viewport.x;
                    if (((viewport.wid >> 1) + -25 : Float) >= (dx < 0.0 ? -dx : dx)) {
                        var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
                        flag = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + -25 : Float);
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
                if (flag) {
                    this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0 + this.launchDir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
                } else {
                    var flag2: Bool;
                    if (pr.Game.ME != null && pr.Game.ME.hero != null) {
                        var hero: en.Hero;
                        hero = pr.Game.ME.hero;
                        flag2 = this.sightCheck(hero);
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        this._level.fx.attackAnnounceOutOfScreen(this, null, null, this._level.viewport);
                    }
                }
                this.announced = true;
            }
            this.elapsedTime += 0.03333333333333333;
        }
    }

    public override function _isOutOfGame(): Bool {
        if (pr.Game.ME == null || pr.Game.ME.hero == null) {
            return true;
        }
        var hero: en.Hero = pr.Game.ME.hero;
        var room: Room = this.getRoom();
        if (hero.getRoom() != room && hero.getRoom() != null && (hero.getRoom().parent == null || hero.getRoom().parent != this.getRoom())) {
            if (hero.getRoom().children != null) {
                return hero.getRoom().children.indexOf(this.getRoom(), null) == -1;
            }
            return true;
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.BarrelSpawner.__eclids;
    }
}
