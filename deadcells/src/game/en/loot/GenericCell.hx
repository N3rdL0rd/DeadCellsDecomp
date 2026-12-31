// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.UpgradeCell;

class GenericCell extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, hasLight: Bool = true, scale: Float = 1.0, colorOverride: Null<Int>): en.loot.GenericCell {
        var e: en.loot.GenericCell = new en.loot.GenericCell(lvl, x, y, hasLight, scale, colorOverride);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [58390, 35645, 38538];

    @:s public var stuckToHead: Bool = false;
    @:s public var scale: Float = 1.0;
    public var cell: UpgradeCell;
    public var smokeColor: Int;
    @:s public var hasLight: Bool;
    @:s public var disableStats: Bool;
    @:s public var value: Int;
    @:s public var colorOverride: Null<Int>;

    public function new(lvl: pr.Level, x: Int, y: Int, hasLight: Bool = true, scale: Float = 1.0, colorOverride: Null<Int>) {
        super(lvl, x, y);
        if (hasLight && (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Entity>).length > 3) {
            hasLight = false;
        }
        this.colorOverride = colorOverride;
        this.sprScaleY = scale;
        this.sprScaleX = scale;
        this.hasLight = hasLight;
        this.hei = 24.0;
        this.radius = this.hei * 0.6;
        this.lifeTimer = -1.0;
        this.magnetDist = cast 7;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = false;
        this.activationPriority = 10.0;
        this.magnetMaxDurationS = 1.0;
        this.gravity = 0.065 * (0.8 + Math.random() * 0.3999999999999999);
        super.lockFor(0.7);
        this.disableStats = false;
        this.value = 1;
        var var23: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (var23.hasColl(cx2, cy2)) {
            var th: tool.TargetHelper = new tool.TargetHelper(pr.Level.inlineL41(this._level.entitiesByClass, 60929));
            th.init(this);
            th.closestTo(th.owner, 100.0, 1.0);
            if (th.hasRemaining()) {
                super.startMagnet(cast th.getBest());
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
        this.cell = new UpgradeCell(this._level.game, null, (this.sprScaleX + this.sprScaleY) * 0.5, this.colorOverride);
        var cellOutColor: Int = this.cell.outColor;
        var var70i: Int = (cellOutColor >> 16) & 255;
        var var72i: Int = (cellOutColor >> 8) & 255;
        var var74i: Int = cellOutColor & 255;
        var var70: Float = var70i / 255.0;
        var var72: Float = var72i / 255.0;
        var var74: Float = var74i / 255.0;
        var var75: Float;
        if (var72 >= var70 && var74 >= var70) {
            var75 = var70;
        } else {
            if (var74 >= var72) {
                var75 = var72;
            } else {
                var75 = var74;
            }
        }
        var var25: Float;
        if (var70 >= var72 && var70 >= var74) {
            var25 = var70;
        } else {
            if (var72 >= var74) {
                var25 = var72;
            } else {
                var25 = var74;
            }
        }
        var var26: Float = var25 - var75;
        var var27: Float = 0.0;
        var var28: Float = 0.0;
        var var30: Float = 0.0;
        if (var26 != 0.0) {
            var28 = var26 / var25;
            var var81: Float = ((var25 - var70) / 6.0 + var26 / 2.0) / var26;
            var var87: Float = ((var25 - var72) / 6.0 + var26 / 2.0) / var26;
            var var93: Float = ((var25 - var74) / 6.0 + var26 / 2.0) / var26;
            if (var70 == var25) {
                var27 = var93 - var87;
            } else {
                if (var72 == var25) {
                    var27 = 0.3333333333333333 + var81 - var93;
                } else {
                    if (var74 == var25) {
                        var27 = 0.6666666666666666 + var87 - var81;
                    }
                }
            }
            if (var27 < 0.0) {
                var27 += 1.0;
            }
            if (var27 > 1.0) {
                var27 -= 1.0;
            }
        }
        var30 = 0.08;
        var var114: Int = 0;
        var var115: Int = 0;
        var var116: Int = 0;
        var var131: Float = 0.0;
        var var132: Float = 0.0;
        var var133: Float = 0.0;
        if (var28 == 0.0) {
            var var37: Int = Math.round(var30 * 255.0);
            var114 = var37;
            var115 = var37;
            var116 = var37;
        } else {
            var var118: Float = var27 * 6.0;
            var var119: Int = Math.floor(var118);
            var var121: Float = var30 * (1.0 - var28);
            var var123: Float = var30 * (1.0 - var28 * (var118 - var119));
            var var129: Float = var30 * (1.0 - var28 * (1.0 - (var118 - var119)));
            if (var119 == 0 || var119 == 6) {
                var131 = var30;
                var132 = var129;
                var133 = var121;
            } else if (var119 == 1) {
                var131 = var123;
                var132 = var30;
                var133 = var121;
            } else if (var119 == 2) {
                var131 = var121;
                var132 = var30;
                var133 = var129;
            } else if (var119 == 3) {
                var131 = var121;
                var132 = var123;
                var133 = var30;
            } else if (var119 == 4) {
                var131 = var129;
                var132 = var121;
                var133 = var30;
            } else {
                var131 = var30;
                var132 = var121;
                var133 = var123;
            }
            var116 = Math.round(var131 * 255.0);
            var115 = Math.round(var132 * 255.0);
            var114 = Math.round(var133 * 255.0);
        }
        this.smokeColor = var116 << 16 | var115 << 8 | var114;
        this._level.scroller.addChildAt(this.cell, Const.DP_ROOM_FRONT);
        if (this.hasLight) {
            var l: tool.EntityLight = super.createConfLight("Cell");
            var cellOutColor2: Int = this.cell.outColor;
            l.invalidateDebug = true;
            l.l.setColor(cellOutColor2);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var cell2: UpgradeCell = this.cell;
        if (cell2 != null && cell2.parent != null) {
            cell2.parent.removeChild(cell2);
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        h.addCells(this.value, this.disableStats);
        (cast this.magnetedTo : en.Hero).setHeadMode(tool.HeadMode.Electric(this.cell.coreColor, this.cell.outColor), 0.5, null);
        this._level.fx.pickUpUpgrade(h, this.cell.outColor, (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Entity>).length >= 4 ? 7 : 50);
        super.destroy();
        if (!this._level.cd.fastCheck.exists(130023424)) {
            this._level.cd._setCd(130023424, 0.1 * this._level.cd.baseFps, false, null);
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playUIEvent((cast loader.loadCache("sfx/inter/absorb.wav", hxd.res.Sound) : hxd.res.Sound), null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        super.startMagnet(by);
    }

    public override function updateMagnet(pow_: Float): Void {
        var headX: Float = (cast this.magnetedTo : en.Hero).get_headX();
        var magnetedTo2: en.Hero = (cast this.magnetedTo : en.Hero);
        var tx: Float = headX + (magnetedTo2.dx + magnetedTo2.bdx) * 24.0 * 2.0;
        var headY: Float = (cast this.magnetedTo : en.Hero).get_headY();
        var magnetedTo3: en.Hero = (cast this.magnetedTo : en.Hero);
        var ty: Float = headY + (magnetedTo3.dy + magnetedTo3.bdy) * 24.0 * 2.0;
        if (!this.stuckToHead) {
            this.frict = 0.92 - 0.6 * pow_;
            var a: Float = Math.atan2(ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), tx - (this.cx + this.xr) * 24.0);
            var s: Float = 0.1 + 0.4 * pow_;
            this.dx += Math.cos(a) * s;
            this.dy += Math.sin(a) * s;
            this.scale *= 0.98;
            var var80: Float = (this.cx + this.xr) * 24.0;
            var var88: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var80 - tx) * (var80 - tx) + (var88 - ty) * (var88 - ty)) <= 4.0) {
                this.cell.setBlendMode(h2d.BlendMode.Add);
                var cell2: UpgradeCell;
                cell2 = this.cell;
                cell2.alpha *= 0.5;
                this.stuckToHead = true;
            }
        } else {
            this.dx = this.dy = 0.0;
            super.setPosPixel(this.spr.x + (tx - this.spr.x) * 0.4, this.spr.y + (ty + this.hei * this.scale * 0.5 - this.spr.y) * 0.4);
            this.scale *= 0.92;
            (cast this.magnetedTo : en.Hero).setHeadMode(tool.HeadMode.Fire(this.cell.outColor, this.cell.outColor), 0.3, null);
            if (this.scale <= 0.5) {
                this.pickUp((cast this.magnetedTo : en.Hero));
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.magneting) {
            var spr2: HSprite = this.spr;
            var var33: Float = spr2.x + Math.cos(this.__uid + pr.Game.ME.ftime * 0.01) * 2.0;
            spr2.x = var33;
            var spr3: HSprite = this.spr;
            var var49: Float = spr3.y - (3.0 + Math.sin(this.__uid + pr.Game.ME.ftime * 0.04) * 3.0);
            spr3.y = var49;
        }
        var cell2: UpgradeCell = this.cell;
        cell2.x = this.spr.x;
        var cell3: UpgradeCell = this.cell;
        cell3.y = this.spr.y - this.hei * 0.5;
        if (!this.cd._hasSetF(417333248, 0.06 * this.cd.baseFps, false)) {
            var var89: Float = this.dx + this.bdx;
            var var92: Float = this.dy + this.bdy;
            this._level.fx.cell(this.cell.x, this.cell.y, (var89 < 0.0 ? -var89 : var89) + (var92 < 0.0 ? -var92 : var92), this.smokeColor, (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Entity>).length >= 4);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.GenericCell.__eclids;
    }
}
