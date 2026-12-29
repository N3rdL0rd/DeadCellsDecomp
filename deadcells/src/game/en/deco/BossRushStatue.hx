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
    this.basement = new HSprite(lib, "statueBRBase");
    this.basementFireLeft = new HSprite(fxLevelFire, "fxQueenArenaFlame");
    this.basementFireRight = new HSprite(fxLevelFire, "fxQueenArenaFlame");
    this.cap = new HSprite(lib, "statueBRCap0");
    this.capTop = new HSprite(lib, "statueBRCapTop");
    this.pant = new HSprite(lib, "statueBRPantStone");
    this.skirt = new HSprite(lib, "statueBRSkirt0");
    this.skull = new HSprite(lib, "statueBRSkull");
    this.skullBack = new HSprite(lib, "statueBRSkullback");
    this.skullFire = new HSprite(fxLevelFire, "fxLittleFire");
    this.top = new HSprite(lib, "statueBRTopStone");
    this.weapon = new HSprite(lib, "statueBRWeapon");
    var anim: AnimManager = this.basementFireLeft.get_anim().play("fxQueenArenaFlame", null, null).loop(null);
    if (!anim.destroyed && anim.stack.length > 0) {
        anim.stack[anim.stack.length - 1].speed = 0.67;
    }
    var anim2: AnimManager = this.basementFireRight.get_anim().play("fxQueenArenaFlame", null, null).loop(null);
    if (!anim2.destroyed && anim2.stack.length > 0) {
        anim2.stack[anim2.stack.length - 1].speed = 0.67;
    }
    var fireColorGradientShader: GradientHiLo = new GradientHiLo(60047, 16777164, null);
    (cast this.basementFireLeft.addShader(fireColorGradientShader) : GradientHiLo);
    (cast this.basementFireRight.addShader(fireColorGradientShader) : GradientHiLo);
    var anim3: AnimManager = this.skullFire.get_anim().play("fxLittleFire", null, null).loop(null);
    if (!anim3.destroyed && anim3.stack.length > 0) {
        anim3.stack[anim3.stack.length - 1].speed = 0.67;
    }
    var skullFire: HSprite = this.skullFire;
    skullFire.posChanged = true;
    skullFire.scaleX = 0.7;
    skullFire.posChanged = true;
    skullFire.scaleY = 0.7;
    this.skullFire.alpha = 0.9;
    var glowShader: GlowKey = new GlowKey([{ inner: -4325497, outer: -16746482 }]);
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
        var var3: User = (this._level == null ? null : this._level.game.user);
        var statueState: tool.bossRush.BossRushData = var3.userStats.bossRushData;
        this.basement.setFrame(statueState.basement);
        this.basementFireLeft.set_visible(statueState.basement == 3);
        this.basementFireRight.set_visible(statueState.basement == 3);
        var loop2: AnimManager = this.cap.get_anim().play("statueBRCap" + statueState.cap, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.1;
        }
        this.capTop.setFrame(statueState.cap);
        this.pant.set(null, statueState.getPantSpriteName());
        var loop3: AnimManager = this.skirt.get_anim().play("statueBRSkirt" + statueState.skirt, null, null).loop(null);
        if (!loop3.destroyed && loop3.stack.length > 0) {
            loop3.stack[loop3.stack.length - 1].speed = 0.1;
        }
        {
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
        }
        this.top.set(null, statueState.getTopSpriteName());
        this.weapon.setFrame(statueState.weapon);
    }

    public override function getCLID(): Int {
        return en.deco.BossRushStatue.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossRushStatue.__eclids;
    }
}
