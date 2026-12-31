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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (levelMap.hasColl(cx2, cy2)) {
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
        var n: Int = (cellOutColor >> 16) & 255;
        var n2: Int = (cellOutColor >> 8) & 255;
        var n3: Int = cellOutColor & 255;
        var value: Float = n / 255.0;
        var value2: Float = n2 / 255.0;
        var value3: Float = n3 / 255.0;
        var value4: Float;
        if (value2 >= value && value3 >= value) {
            value4 = value;
        } else {
            if (value3 >= value2) {
                value4 = value2;
            } else {
                value4 = value3;
            }
        }
        var value5: Float;
        if (value >= value2 && value >= value3) {
            value5 = value;
        } else {
            if (value2 >= value3) {
                value5 = value2;
            } else {
                value5 = value3;
            }
        }
        var value6: Float = value5 - value4;
        var value7: Float = 0.0;
        var value8: Float = 0.0;
        var value9: Float = 0.0;
        if (value6 != 0.0) {
            value8 = value6 / value5;
            var value10: Float = ((value5 - value) / 6.0 + value6 / 2.0) / value6;
            var value11: Float = ((value5 - value2) / 6.0 + value6 / 2.0) / value6;
            var value12: Float = ((value5 - value3) / 6.0 + value6 / 2.0) / value6;
            if (value == value5) {
                value7 = value12 - value11;
            } else {
                if (value2 == value5) {
                    value7 = 0.3333333333333333 + value10 - value12;
                } else {
                    if (value3 == value5) {
                        value7 = 0.6666666666666666 + value11 - value10;
                    }
                }
            }
            if (value7 < 0.0) {
                value7 += 1.0;
            }
            if (value7 > 1.0) {
                value7 -= 1.0;
            }
        }
        value9 = 0.08;
        var n4: Int = 0;
        var n5: Int = 0;
        var n6: Int = 0;
        var value13: Float = 0.0;
        var value14: Float = 0.0;
        var value15: Float = 0.0;
        if (value8 == 0.0) {
            var n7: Int = Math.round(value9 * 255.0);
            n4 = n7;
            n5 = n7;
            n6 = n7;
        } else {
            var value16: Float = value7 * 6.0;
            var value17: Int = Math.floor(value16);
            var value18: Float = value9 * (1.0 - value8);
            var value19: Float = value9 * (1.0 - value8 * (value16 - value17));
            var value20: Float = value9 * (1.0 - value8 * (1.0 - (value16 - value17)));
            if (value17 == 0 || value17 == 6) {
                value13 = value9;
                value14 = value20;
                value15 = value18;
            } else if (value17 == 1) {
                value13 = value19;
                value14 = value9;
                value15 = value18;
            } else if (value17 == 2) {
                value13 = value18;
                value14 = value9;
                value15 = value20;
            } else if (value17 == 3) {
                value13 = value18;
                value14 = value19;
                value15 = value9;
            } else if (value17 == 4) {
                value13 = value20;
                value14 = value18;
                value15 = value9;
            } else {
                value13 = value9;
                value14 = value18;
                value15 = value19;
            }
            n6 = Math.round(value13 * 255.0);
            n5 = Math.round(value14 * 255.0);
            n4 = Math.round(value15 * 255.0);
        }
        this.smokeColor = n6 << 16 | n5 << 8 | n4;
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
        var cell: UpgradeCell = this.cell;
        if (cell != null && cell.parent != null) {
            cell.parent.removeChild(cell);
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
            var value: Float = (this.cx + this.xr) * 24.0;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((value - tx) * (value - tx) + (value2 - ty) * (value2 - ty)) <= 4.0) {
                this.cell.setBlendMode(h2d.BlendMode.Add);
                var cell: UpgradeCell;
                cell = this.cell;
                cell.alpha *= 0.5;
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
            var x: Float = spr2.x + Math.cos(this.__uid + pr.Game.ME.ftime * 0.01) * 2.0;
            spr2.x = x;
            var spr3: HSprite = this.spr;
            var y: Float = spr3.y - (3.0 + Math.sin(this.__uid + pr.Game.ME.ftime * 0.04) * 3.0);
            spr3.y = y;
        }
        var cell2: UpgradeCell = this.cell;
        cell2.x = this.spr.x;
        var cell3: UpgradeCell = this.cell;
        cell3.y = this.spr.y - this.hei * 0.5;
        if (!this.cd._hasSetF(417333248, 0.06 * this.cd.baseFps, false)) {
            var value: Float = this.dx + this.bdx;
            var value2: Float = this.dy + this.bdy;
            this._level.fx.cell(this.cell.x, this.cell.y, (value < 0.0 ? -value : value) + (value2 < 0.0 ? -value2 : value2), this.smokeColor, (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Entity>).length >= 4);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.GenericCell.__eclids;
    }
}
