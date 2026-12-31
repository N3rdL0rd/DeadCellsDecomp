// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import level.Room;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class CellFlask extends en.deco.Pendulum {
    public static var num: Int = 0;
    public static var DP_ITEM: Int = en.deco.CellFlask.num++;
    public static var DP_LIQU: Int = en.deco.CellFlask.num++;
    public static var DP_FLASK: Int = en.deco.CellFlask.num++;
    public static var DP_GLOW: Int = en.deco.CellFlask.num++;
    public static var tingleSounds: Array<hxd.res.Sound>;
    @:generated public static var __eclids: Array<Int> = [8566, 23585, 56110, 38538];

    public var flask: HSprite;
    public var liquid: HSprite;
    public var glow: HSprite;
    public var item: h2d.Bitmap;
    @:s public var nameFlask: String;
    @:s public var invItem: tool.InventItem;
    @:s public var zone: Int;
    @:s public var isFree: Bool;

    public function new(lvl: pr.Level, posX: Float, posY: Float, idRand: Int, item: tool.InventItem) {
        super(lvl, "maillon", posX, posY);
        this.nameFlask = "fiole" + ["A", "B", "C"][idRand % 3];
        this.permanentAffects = true;
        this.isFree = true;
        this.invItem = item;
    }

    public override function initGfx(): Void {
        var itemIsLocked: Bool;
        var currentGroup: LibGroup;
        var roll: Float;
        this.sbChain = this._level.sbPendulum_ChainFront;
        super.initGfx();
        if (this.invItem != null && pr.Game.ME.data.cgData != null) {
            itemIsLocked = pr.Game.ME.data.cgData.itemIsLocked(this.invItem.getKindId());
        } else {
            itemIsLocked = false;
        }
        if (itemIsLocked) {
            var slib2: SpriteLib = this._level.slib;
            var str: String = this.nameFlask + "Broken";
            var slib3: SpriteLib = this._level.slib;
            var str2: String = this.nameFlask + "Broken";
            var rnd: (Void -> Float) = null;
            var lo: Float = -0.4999;
            var zero: Int = 0;
            if (str2 == null || zero < 0 || !slib3.groups.exists(str2) || (slib3.groups.get(str2) : LibGroup).frames.length <= zero) {
                throw "Unknown group " + str2;
            }
            if (str2 == null) {
                currentGroup = slib3.currentGroup;
            } else {
                currentGroup = slib3.groups.get(str2);
            }
            var value: Float = currentGroup.frames.length - 1 + 0.4999 - lo;
            roll = (rnd == null ? Math.random() : rnd());
            var n: Null<Int> = libs.MLib.round(lo + value * roll);
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var rtSpriteSmooth72: Null<Bool> = null;
            var rtSpriteParent72: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(slib2, str, n);
            if (rtSpriteParent72 != null) {
                rtSpriteParent72.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth72 != null) {
                hSprite.smooth = rtSpriteSmooth72;
            }
            this.flask = hSprite;
            this.invItem = null;
        } else {
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
            var rtSpriteSmooth95: Null<Bool> = null;
            var rtSpriteParent95: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, this.nameFlask, 0);
            if (rtSpriteParent95 != null) {
                rtSpriteParent95.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(centerFactorX2, Float);
            pivot3.centerFactorY = cast(centerFactorY2, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth95 != null) {
                hSprite2.smooth = rtSpriteSmooth95;
            }
            this.flask = hSprite2;
        }
        this.cont.addChildAt(this.flask, en.deco.CellFlask.DP_FLASK);
        if (this.invItem != null) {
            this.setItem(this.invItem);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.flask != null) {
            this.flask.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.liquid != null) {
            this.liquid.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.glow != null) {
            this.glow.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.item != null) {
            this.item.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public function setItem(ii: tool.InventItem, immediate: Bool = true): Void {
        var t: h2d.Tile;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;


        this.invItem = ii.clone(false, null);
        var iiKind: tool.InventItemKind = ii.kind;
        switch (iiKind) {
            case Weapon(enumParam557):
                t = Assets.getItem(enumParam557);
            case Active(enumParam558):
                t = Assets.getItem(enumParam558);
            case Talisman(enumParam559):
                t = Assets.getItem(enumParam559);
            case BagItem(enumParam560):
                t = Assets.getItem(enumParam560);
            case __D_Passive:
                t = null;
            case Consumable(enumParam561):
                t = Assets.getItem(enumParam561);
            case PreciousLoot(enumParam562):
                t = Assets.getItem(enumParam562);
            case Meta(enumParam563):
                t = Assets.getItem(enumParam563);
            case Perk(enumParam564):
                t = Assets.getItem(enumParam564);
            case Skin(enumParam565):
                t = Assets.getItem(enumParam565);
            case Head(enumParam566):
                t = Assets.getItem(enumParam566);
            case Aspect(enumParam567):
                t = Assets.getItem(enumParam567);
            case BossRushStatueUnlock(enumParam568):
                t = Assets.getItem(enumParam568);
        }
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(0.5 * t.height);
        this.item = new h2d.Bitmap(t, null);
        this.cont.addChildAt(this.item, en.deco.CellFlask.DP_ITEM);
        var colorLiquid: String = "";
        var flip: Bool = false;
        var tier12: String = ii.getItemData().tier1;
        if (tier12 == "Brutality") {
            if (ii.getItemData().tier1 != null) {
                flag = ii.getItemData().tier2 != null;
            } else {
                flag = false;
            }
            if (flag) {
                var tier22: String = ii.getItemData().tier2;
                if (tier22 == "Tactic") {
                    colorLiquid = "RedPurple";
                } else {
                    if (ii.getItemData().tier2 == "Survival") {
                        colorLiquid = "RedGreen";
                    }
                }
            } else {
                colorLiquid = "Red";
            }
        } else {
            var tier13: String = ii.getItemData().tier1;
            if (tier13 == "Tactic") {
                if (ii.getItemData().tier1 != null) {
                    flag2 = ii.getItemData().tier2 != null;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var tier23: String = ii.getItemData().tier2;
                    if (tier23 == "Brutality") {
                        flip = true;
                        colorLiquid = "RedPurple";
                    } else {
                        if (ii.getItemData().tier2 == "Survival") {
                            flip = true;
                            colorLiquid = "GreenPurple";
                        }
                    }
                } else {
                    colorLiquid = "Purple";
                }
            } else {
                var tier14: String = ii.getItemData().tier1;
                if (tier14 == "Survival") {
                    if (ii.getItemData().tier1 != null) {
                        flag3 = ii.getItemData().tier2 != null;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var tier24: String = ii.getItemData().tier2;
                        if (tier24 == "Brutality") {
                            flip = true;
                            colorLiquid = "RedGreen";
                        } else {
                            if (ii.getItemData().tier2 == "Tactic") {
                                colorLiquid = "GreenPurple";
                            }
                        }
                    } else {
                        colorLiquid = "Green";
                    }
                } else {
                    if (ii.getItemData().group == 9) {
                        colorLiquid = "Meta";
                    } else {
                        colorLiquid = "NoColor";
                    }
                }
            }
        }
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smooth1: Null<Bool> = null;
        var parent1: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, this.nameFlask + "liquid" + colorLiquid, 0);
        if (parent1 != null) {
            parent1.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.liquid = hSprite;
        if (flip) {
            var liquid: HSprite = this.liquid;
            liquid.scaleX = -1.0;
        }
        this.cont.addChildAt(this.liquid, en.deco.CellFlask.DP_LIQU);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var smooth2: Null<Bool> = null;
        var parent2: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fioleGlow" + colorLiquid, 0);
        if (parent2 != null) {
            parent2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.glow = hSprite2;
        this.glow.blendMode = h2d.BlendMode.Add;
        var alpha: Float = 0.5 + Math.random() * 0.5;
        this.glow.alpha = alpha;
        var glow: HSprite = this.glow;
        var rotation: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
        glow.rotation = rotation;
        this.cont.addChildAt(this.glow, en.deco.CellFlask.DP_GLOW);
        this.isFree = false;
        this.dVItem = 15.0 + Math.random() * 15.0;
        this.dItem = 1.0 + Math.random();
        this.dGlow = 80.0 + Math.random() * 20.0;
        if (!immediate) {
            this.liquid.alpha = this.glow.alpha = 0.0;
            var tw2: Tweenie = this.tw;

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.glow.alpha; },function(_setV: Dynamic): Void { this.glow.alpha = cast(_setV, Float); },null,0.5 + Math.random() * 0.5, null,300.0);
            var tw3: Tweenie = this.tw;

            _tween = tw3.create_(function(): Dynamic { return this.liquid.alpha; },function(_setV: Dynamic): Void { this.liquid.alpha = cast(_setV, Float); },null,1.0, null,300.0);
            this._level.fx.flaskUnlocked(this, (StringTools.startsWith(colorLiquid, "Red") ? 16711680 : (StringTools.startsWith(colorLiquid, "Green") ? 244227 : (StringTools.startsWith(colorLiquid, "Purple") ? 15218410 : 16777215))));
        }
    }

    public override function initChain(offset: Int = 0): Void {
        var r: Room;
        if (this._level == null) {
            r = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            r = levelMap.getRoomAt(cx2, this.cy);
        }
        if (r != null) {
            for (fz in r.getMarkersOfType("CustomDeco")) {
                var fcx: Int;
                fcx = fz.cx + r.x;
                var fcy: Int;
                fcy = fz.cy + r.y;
                if (fz.customId.indexOf("flaskZone", null) != -1 && this.cx >= fcx && this.cx < fcx + fz.width && this.cy >= fcy && this.cy < fcy + fz.height) {
                    this.zone = cast(Std.parseInt(fz.customId.substr(-1, null)), Int);
                }
            }
        }
        var nameFlask: String = this.nameFlask;
        offset = switch (nameFlask) {
            case "fioleA": 16;
            case "fioleB": 24;
            case "fioleC": 24;
            default: 16;
        }
        super.initChain(offset);
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        super.initTingle(dir, fromHero);
        if (en.deco.CellFlask.tingleSounds == null) {
            en.deco.CellFlask.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero) {
            this._level.lAudio.playEventAt(en.deco.CellFlask.tingleSounds[Std.random(en.deco.CellFlask.tingleSounds.length)], (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.isFree && this.item != null && this.glow != null) {
            var item: h2d.Bitmap = this.item;
            var y: Float = Math.sin(Std.int(pr.Game.ME.ftime) / this.dVItem) * this.dItem;
            item.y = y;
            var value: Float = Math.cos(Std.int(pr.Game.ME.ftime) / this.dGlow);
            this.glow.alpha = value * 0.1 + 0.25;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CellFlask.__eclids;
    }
}
