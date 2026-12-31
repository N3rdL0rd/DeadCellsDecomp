// This file has been completely decompiled.
package en;

import level.LevelMap;
import tool.Consume;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import shader.ColorMap;

class HeroDeadCorpse extends Entity {
    @:generated public static var __eclids: Array<Int> = [22705, 38538];

    public var cine: GameCinematic;
    @:s public var speed: Float;
    @:s public var from: en.Hero;
    @:s public var cells: Int;
    public var consumeFx: Consume;

    public function new(c: GameCinematic, from: en.Hero) {
        super(from._level, from.cx, from.cy);
        var fromCells: Int = from.cells;
        this.cells = (fromCells < 30 ? fromCells : 30);
        this.cine = c;
        this.from = from;
        this.xr = from.xr;
        this.yr = from.yr;
        var var34: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var34) {
            this.onDirChange(var34);
        }
        @:bypassAccessor this.dir = var34;
        this.baseWeight = 0.0;
        this.hasGravity = false;
        this.speed = 1.0;
        var i: Int = 0;
        for (k in from.blueprints) {
            var e: en.loot.Blueprint;
            e = new en.loot.Blueprint(this._level, this.cx, this.cy, k);
            e.init();
            var var8: Float;
            var8 = -0.35 + 0.7 * i / (from.blueprints.length - 1) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            e.dx = var8;
            var8 = 0.5 + Math.random() * 0.09999999999999998;
            var8 = -var8;
            e.dy = var8;
            i++;
        }
        var cells2: Int = this.cells;
        var n: Int = (cells2 > 5 ? 5 : cells2);
        this.cells -= n;
        for (i in 0...n) {
            var e1: en.loot.GenericCell;
            e1 = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
            e1.init();
            e1.dx = -0.4 + 0.8 * i / (n - 1) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            e1.dy = -(0.2 + Math.random() * 0.39999999999999997);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var inf: Rows.SkinRow = this.from.getSkinInfo();
        super.set_easeSpritePos(true);
        var animGroup: String = "lethalHit";
        var spriteLib: SpriteLib = Assets.getHeroLib(inf);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(animGroup);
        super.initSprite(spriteLib, animGroup, 0.5, 0.5, Const.DP_FOREGROUND, true, null, normalTexture);
        var spr2: HSprite = this.spr;
        spr2.x = this.from.spr.x;
        var spr3: HSprite = this.spr;
        spr3.y = this.from.spr.y;
        var map: h3d.mat.Texture = Assets.getHeroColorMap(inf);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
        super.setGlowColor(-1118720, -65536, null, null);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function startLethalFall(): Void {
        this.spr.get_anim().play("lethalFall", null, null).loop(null);
        this.hasGravity = true;
        this.frict = 0.99;
        this.gravity *= 0.8;
        this.dx = this.dir * -0.75;
        this.dy = -0.5;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1585446912)) {
            var r: Float = this.cd._getRatio(1585446912);
            if (r > 0.1 && !this.cd._hasSetF(1591738368, 1.0, false)) {
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
                this._level.fx.heroCorpseConsume(this.spr.x, this.spr.y, r, this.dir);
            }
        }
        if (this.consumeFx != null) {
            this.consumeFx.update(super.get_tmod());
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        this._level.viewport.stopTracking();
        this.cine.cm.signal("corpseStabilized");
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.consumeFx != null) {
            this.consumeFx.dispose();
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        this.dx = -this.dx * 0.3;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cine == null && !this.destroyed) {
            super.destroy();
            return;
        }
        var var68: Bool;
        if (this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = (0.03 + Math.random() * 0.03) * cd3.baseFps;
            var var13: Bool;
            if (cd2.fastCheck.exists(1593835520)) {
                var13 = true;
            } else {
                var var11: Float = Math.ffloor(frames * 1000.0);
                var11 /= 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1593835520);
                if (!(get2 != null && var11 < get2.frames && false)) {
                    if (var11 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var11;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1593835520, var11);
                            cd2.fastCheck.set(1593835520, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var68 = !var13;
        } else {
            var68 = false;
        }
        if (var68) {
            var var72: Int = 3 + Std.random(3);
            var cells2: Int = this.cells;
            var n: Int = (var72 < cells2 ? var72 : cells2);
            this.cells -= n;
            for (i in 0...n) {
                var e: en.loot.GenericCell = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
                e.init();
                e.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                e.dy = -(0.2 + Math.random() * 0.39999999999999997);
            }
        }
        if (this.spr.groupName == "lethalFall") {
            var var39: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var var93: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var97: Int = this.cy + 1;
                var39 = var93.hasColl(cx2, var97) && this.yr >= ((this._level == null ? null : this._level.map)).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || (!this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
            } else {
                var39 = false;
            }
            if (var39) {
                this.frict = 0.92;
                this._level.viewport.shakeS(0.0, 1.0, 1.0);
                this.spr.get_anim().play("lethalSlam", null, null);
                var spr2: HSprite = this.spr;
                spr2.rotation = 0.0;
            } else {
                if (this.hasGravity) {
                    if (this.dir == -1 && this.spr.rotation < 1.2 || this.dir == 1 && this.spr.rotation > -1.2) {
                        var spr3: HSprite = this.spr;
                        spr3.rotation -= 0.05 * this.dir;
                    }
                    if (this.speed > 0.25) {
                        this.speed -= 0.02;
                        var anim: AnimManager = this.spr.get_anim();
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = this.speed;
                        }
                    }
                }
            }
            this._level.fx.tailLine(this, 12976128, 1.0, 1.0, null);
        }
        var var254: Bool = !this.cd.fastCheck.exists(264241152) && (this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || (!this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }))));
        var var50: Bool;
        if (var254) {
            var var257: Float = this.dx + this.bdx;
            var50 = (var257 < 0.0 ? -var257 : var257) <= 0.03;
        } else {
            var50 = false;
        }
        if (var50) {
            super.cancelVelocities();
            this.cine.cm.signal("corpseStabilized");
        }
    }

    public function consume(): Void {
        if (this.destroyed) {
            return;
        }
        this.consumeFx = new Consume(this.spr, true);
        this.consumeFx.consume(tool.ConsumeDir.Left, 12, 0.8, 1.5);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1585446912, 0.8 * this.cd.baseFps, false);
        super.disableAllPhysics();
        super.cancelVelocities();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.HeroDeadCorpse.__eclids;
    }
}
