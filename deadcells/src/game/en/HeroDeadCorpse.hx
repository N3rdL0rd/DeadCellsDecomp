// This file has been completely decompiled.
package en;

import level.LevelMap;
import tool.Consume;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
        var dir: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.baseWeight = 0.0;
        this.hasGravity = false;
        this.speed = 1.0;
        var i: Int = 0;
        for (k in from.blueprints) {
            var e: en.loot.Blueprint;
            e = new en.loot.Blueprint(this._level, this.cx, this.cy, k);
            e.init();
            var dx: Float;
            dx = -0.35 + 0.7 * i / (from.blueprints.length - 1) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            e.dx = dx;
            dx = 0.5 + Math.random() * 0.09999999999999998;
            dx = -dx;
            e.dy = dx;
            i++;
        }
        var cells: Int = this.cells;
        var n: Int = (cells > 5 ? 5 : cells);
        this.cells -= n;
        for (i in 0...n) {
            var e: en.loot.GenericCell;
            e = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
            e.init();
            e.dx = -0.4 + 0.8 * i / (n - 1) + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            e.dy = -(0.2 + Math.random() * 0.39999999999999997);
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
        if (this.cd.has("consummation")) {
            var r: Float = this.cd._getRatio(this.cd.key("consummation"));
            if (r > 0.1 && !this.cd.hasSetF("fxConsume", 1.0, false)) {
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
        var flag: Bool;
        if (this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = (0.03 + Math.random() * 0.03) * cd3.baseFps;
            var flag2: Bool;
            if (cd2.has("dropCell")) {
                flag2 = true;
            } else {
                var ffloor: Float = Math.ffloor(frames * 1000.0);
                ffloor /= 1000.0;
                var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("dropCell"));
                if (!(toolCdInst != null && ffloor < toolCdInst.frames && false)) {
                    if (ffloor <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            cd2.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            cd2.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = ffloor;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1593835520, ffloor);
                            cd2.fastCheck.set(cd2.key("dropCell"), cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var n2: Int = 3 + Std.random(3);
            var cells: Int = this.cells;
            var n: Int = (n2 < cells ? n2 : cells);
            this.cells -= n;
            for (i in 0...n) {
                var e: en.loot.GenericCell = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
                e.init();
                e.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                e.dy = -(0.2 + Math.random() * 0.39999999999999997);
            }
        }
        if (this.spr.groupName == "lethalFall") {
            var flag3: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var n3: Int = this.cy + 1;
                flag3 = levelMap.hasColl(cx2, n3) && this.yr >= ((this._level == null ? null : this._level.map)).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || (!this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
            } else {
                flag3 = false;
            }
            if (flag3) {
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
        var flag4: Bool = !this.cd.has("fatalFalling") && (this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || (!this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }))));
        var flag5: Bool;
        if (flag4) {
            var value: Float = this.dx + this.bdx;
            flag5 = (value < 0.0 ? -value : value) <= 0.03;
        } else {
            flag5 = false;
        }
        if (flag5) {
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
        cd2.setF("consummation", 0.8 * this.cd.baseFps, false);
        super.disableAllPhysics();
        super.cancelVelocities();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.HeroDeadCorpse.__eclids;
    }
}
