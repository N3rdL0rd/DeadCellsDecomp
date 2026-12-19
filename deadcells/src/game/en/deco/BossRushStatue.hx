// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.GradientHiLo;

class BossRushStatue extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.BossRushStatue);
    public static var __eclids: Array<Int> = [23410, 38538];

    public var container: h2d.Layers;
    public var basement: HSprite;
    public var basementFireLeft: HSprite;
    public var basementFireRight: HSprite;
    public var cap: HSprite;
    public var capTop: HSprite;
    public var pant: HSprite;
    public var skirt: HSprite;
    public var skull: HSprite;
    public var skullFire: HSprite;
    public var skullBack: HSprite;
    public var top: HSprite;
    public var weapon: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.onScreenPadding = 300;
    }

    public override function init(): Void {
        super.init();
        this.visible = this._level.game.user.itemMeta.hasUnlockedItem("BossRushStatue");
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.container = new h2d.Layers(null);
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        this.spr.addChild(this.container);
        this.setSprites();
        this.setPositions();
        this.container.addChildAt(this.cap, 0);
        this.container.addChildAt(this.skullBack, 10);
        this.container.addChildAt(this.skullFire, 15);
        this.container.addChildAt(this.skull, 20);
        this.container.addChildAt(this.top, 30);
        this.container.addChildAt(this.capTop, 40);
        this.container.addChildAt(this.pant, 50);
        this.container.addChildAt(this.skirt, 60);
        this.container.addChildAt(this.weapon, 70);
        this.container.addChildAt(this.basementFireLeft, 0);
        this.container.addChildAt(this.basementFireRight, 0);
        this.container.addChildAt(this.basement, 80);
    }

    public function setSprites(): Void {
        var lib: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        this.basement = new HSprite(lib, "statueBRBase", 0, null);
        this.basementFireLeft = new HSprite(fxLevelFire, "fxQueenArenaFlame", 0, null);
        this.basementFireRight = new HSprite(fxLevelFire, "fxQueenArenaFlame", 0, null);
        this.cap = new HSprite(lib, "statueBRCap0", 0, null);
        this.capTop = new HSprite(lib, "statueBRCapTop", 0, null);
        this.pant = new HSprite(lib, "statueBRPantStone", 0, null);
        this.skirt = new HSprite(lib, "statueBRSkirt0", 0, null);
        this.skull = new HSprite(lib, "statueBRSkull", 0, null);
        this.skullBack = new HSprite(lib, "statueBRSkullback", 0, null);
        this.skullFire = new HSprite(fxLevelFire, "fxLittleFire", 0, null);
        this.top = new HSprite(lib, "statueBRTopStone", 0, null);
        this.weapon = new HSprite(lib, "statueBRWeapon", 0, null);
        var loop2: AnimManager = this.basementFireLeft.get_anim().play("fxQueenArenaFlame", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.67;
        }
        var loop3: AnimManager = this.basementFireRight.get_anim().play("fxQueenArenaFlame", null, null).loop(null);
        if (!loop3.destroyed && loop3.stack.length > 0) {
            loop3.stack[loop3.stack.length - 1].speed = 0.67;
        }
        var fireColorGradientShader: GradientHiLo = new GradientHiLo(60047, 16777164, null);
        (cast this.basementFireLeft.addShader(fireColorGradientShader) : GradientHiLo);
        (cast this.basementFireRight.addShader(fireColorGradientShader) : GradientHiLo);
        var loop4: AnimManager = this.skullFire.get_anim().play("fxLittleFire", null, null).loop(null);
        if (!loop4.destroyed && loop4.stack.length > 0) {
            loop4.stack[loop4.stack.length - 1].speed = 0.67;
        }
        var skullFire2: HSprite = this.skullFire;
        skullFire2.posChanged = true;
        skullFire2.scaleX = 0.7;
        skullFire2.posChanged = true;
        skullFire2.scaleY = 0.7;
        this.skullFire.alpha = 0.9;
        var var145: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var145[0] = cast { inner: -4325497, outer: -16746482 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var145);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.pant.addShader(glowShader) : GlowKey);
        (cast this.top.addShader(glowShader) : GlowKey);
        this.updateSprites();
    }

    public function setPositions(): Void {
        var basement2: HSprite = this.basement;
        basement2.posChanged = true;
        basement2.y = 192.0;
        var basementFireLeft2: HSprite = this.basementFireLeft;
        basementFireLeft2.posChanged = true;
        basementFireLeft2.y = 144.0;
        var basementFireRight2: HSprite = this.basementFireRight;
        basementFireRight2.posChanged = true;
        basementFireRight2.y = 144.0;
        var basementFireRight3: HSprite = this.basementFireRight;
        basementFireRight3.posChanged = true;
        basementFireRight3.x = 158.39999999999998;
        var cap2: HSprite = this.cap;
        cap2.posChanged = true;
        cap2.x = 24.0;
        var cap3: HSprite = this.cap;
        cap3.posChanged = true;
        cap3.y = 48.0;
        var capTop2: HSprite = this.capTop;
        capTop2.posChanged = true;
        capTop2.x = 96.0;
        var capTop3: HSprite = this.capTop;
        capTop3.posChanged = true;
        capTop3.y = 48.0;
        var pant2: HSprite = this.pant;
        pant2.posChanged = true;
        pant2.x = 96.0;
        var pant3: HSprite = this.pant;
        pant3.posChanged = true;
        pant3.y = 96.0;
        var skirt2: HSprite = this.skirt;
        skirt2.posChanged = true;
        skirt2.x = 72.0;
        var skirt3: HSprite = this.skirt;
        skirt3.posChanged = true;
        skirt3.y = 120.0;
        var skull2: HSprite = this.skull;
        skull2.posChanged = true;
        skull2.x = 96.0;
        var skullBack2: HSprite = this.skullBack;
        skullBack2.posChanged = true;
        skullBack2.x = 96.0;
        var skullFire2: HSprite = this.skullFire;
        skullFire2.posChanged = true;
        skullFire2.x = 99.60000000000001;
        var skullFire3: HSprite = this.skullFire;
        skullFire3.posChanged = true;
        skullFire3.y = 0.0;
        var top2: HSprite = this.top;
        top2.posChanged = true;
        top2.x = 96.0;
        var top3: HSprite = this.top;
        top3.posChanged = true;
        top3.y = 48.0;
        var weapon2: HSprite = this.weapon;
        weapon2.posChanged = true;
        weapon2.x = 144.0;
        var weapon3: HSprite = this.weapon;
        weapon3.posChanged = true;
        weapon3.y = 48.0;
    }

    public function updateSprites(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var statueState: tool.bossRush.BossRushData = var3.userStats.bossRushData;
        this.basement.setFrame(statueState.basement);
        this.basementFireLeft.set_visible(statueState.basement == 3);
        this.basementFireRight.set_visible(statueState.basement == 3);
        var loop2: AnimManager = this.cap.get_anim().play("statueBRCap" + statueState.cap, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.1;
        }
        this.capTop.setFrame(statueState.cap);
        var pant2: HSprite = this.pant;
        var pantSpriteName: String = statueState.getPantSpriteName();
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (pantSpriteName == null) {
                pant2.groupName = null;
                pant2.group = null;
                pant2.frameData = null;
            }
            if (pant2.allocated && pant2.lib != null) {
                pant2.lib.removeChild(pant2);
            }
            pant2.lib = null;
            if (pant2.allocated) {
                pant2.lib.addChild(pant2);
            }
            if (pant2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = pant2.pivot;
                pivot2.centerFactorX = pant2.lib.defaultCenterX;
                pivot2.centerFactorY = pant2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (pantSpriteName != null && pantSpriteName != pant2.groupName) {
            pant2.groupName = pantSpriteName;
        }
        if (!pant2.destroyed && pant2.lib != null && pant2.groupName != null) {
            var lib3: SpriteLib = pant2.lib;
            var groupName2: String = pant2.groupName;
            var var92: LibGroup;
            if (groupName2 == null) {
                var92 = lib3.currentGroup;
            } else {
                var92 = lib3.groups.get(groupName2);
            }
            pant2.group = var92;
            var lib2: SpriteLib = pant2.lib;
            var groupName3: String = pant2.groupName;
            var var95: LibGroup;
            if (groupName3 == null) {
                var95 = lib2.currentGroup;
            } else {
                var95 = lib2.groups.get(groupName3);
            }
            var var98: FrameData;
            if (var95 == null) {
                var98 = null;
            } else {
                var98 = var95.frames[0];
            }
            pant2.frameData = var98;
            if (pant2.frameData == null) {
                throw 'Unknown frame: ${pant2.groupName}(${0})';
            }
            if (pant2.rawTile == null) {
                pant2.rawTile = pant2.lib.pages[pant2.frameData.page].clone();
            } else {
                pant2.rawTile.setTexture(pant2.lib.pages[pant2.frameData.page].innerTex);
            }
            if (pant2.lastPage != pant2.frameData.page && pant2.onPageChange != null) {
                pant2.onPageChange();
            }
            pant2.lastPage = pant2.frameData.page;
            pant2.setFrame(0);
        } else {
            pant2.setEmptyTexture();
        }
        var loop3: AnimManager = this.skirt.get_anim().play("statueBRSkirt" + statueState.skirt, null, null).loop(null);
        if (!loop3.destroyed && loop3.stack.length > 0) {
            loop3.stack[loop3.stack.length - 1].speed = 0.1;
        }
        var skullFrame: Int = statueState.skull - 1;
        if (skullFrame < 0) {
            skullFrame = 0;
            this.skull.set_visible(false);
            this.skullBack.set_visible(false);
        } else {
            this.skull.set_visible(true);
            this.skullBack.set_visible(true);
        }
        this.skull.setFrame(skullFrame);
        this.skullBack.setFrame(skullFrame);
        var top2: HSprite = this.top;
        var topSpriteName: String = statueState.getTopSpriteName();
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (topSpriteName == null) {
                top2.groupName = null;
                top2.group = null;
                top2.frameData = null;
            }
            if (top2.allocated && top2.lib != null) {
                top2.lib.removeChild(top2);
            }
            top2.lib = null;
            if (top2.allocated) {
                top2.lib.addChild(top2);
            }
            if (top2.pivot.isUndefined) {
                var pivot3: SpritePivot;
                pivot3 = top2.pivot;
                pivot3.centerFactorX = top2.lib.defaultCenterX;
                pivot3.centerFactorY = top2.lib.defaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (topSpriteName != null && topSpriteName != top2.groupName) {
            top2.groupName = topSpriteName;
        }
        if (!top2.destroyed && top2.lib != null && top2.groupName != null) {
            var lib4: SpriteLib = top2.lib;
            var groupName4: String = top2.groupName;
            var var215: LibGroup;
            if (groupName4 == null) {
                var215 = lib4.currentGroup;
            } else {
                var215 = lib4.groups.get(groupName4);
            }
            top2.group = var215;
            var lib5: SpriteLib = top2.lib;
            var groupName5: String = top2.groupName;
            var var220: LibGroup;
            if (groupName5 == null) {
                var220 = lib5.currentGroup;
            } else {
                var220 = lib5.groups.get(groupName5);
            }
            var var223: FrameData;
            if (var220 == null) {
                var223 = null;
            } else {
                var223 = var220.frames[0];
            }
            top2.frameData = var223;
            if (top2.frameData == null) {
                throw 'Unknown frame: ${top2.groupName}(${0})';
            }
            if (top2.rawTile == null) {
                top2.rawTile = top2.lib.pages[top2.frameData.page].clone();
            } else {
                top2.rawTile.setTexture(top2.lib.pages[top2.frameData.page].innerTex);
            }
            if (top2.lastPage != top2.frameData.page && top2.onPageChange != null) {
                top2.onPageChange();
            }
            top2.lastPage = top2.frameData.page;
            top2.setFrame(0);
        } else {
            top2.setEmptyTexture();
        }
        this.weapon.setFrame(statueState.weapon);
    }

    public override function getCLID(): Int {
        return en.deco.BossRushStatue.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossRushStatue.__eclids;
    }
}
