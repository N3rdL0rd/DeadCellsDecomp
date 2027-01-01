// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.GradientHiLo;

class BossRushStatue extends Entity {
    @:generated public static var __eclids: Array<Int> = [23410, 38538];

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
    skullFire.scaleX = 0.7;
    skullFire.scaleY = 0.7;
    this.skullFire.alpha = 0.9;
    var glowShader: GlowKey = new GlowKey([{ inner: -4325497, outer: -16746482 }]);
    (cast this.pant.addShader(glowShader) : GlowKey);
    (cast this.top.addShader(glowShader) : GlowKey);
    this.updateSprites();
}

    public function setPositions(): Void {
        this.basement.y = 192.0;
        this.basementFireLeft.y = 144.0;
        this.basementFireRight.y = 144.0;
        this.basementFireRight.x = 158.39999999999998;
        this.cap.x = 24.0;
        this.cap.y = 48.0;
        this.capTop.x = 96.0;
        this.capTop.y = 48.0;
        this.pant.x = 96.0;
        this.pant.y = 96.0;
        this.skirt.x = 72.0;
        this.skirt.y = 120.0;
        this.skull.x = 96.0;
        this.skullBack.x = 96.0;
        this.skullFire.x = 99.60000000000001;
        this.skullFire.y = 0.0;
        this.top.x = 96.0;
        this.top.y = 48.0;
        this.weapon.x = 144.0;
        this.weapon.y = 48.0;
    }

    public function updateSprites(): Void {
        var user: User = this.getUser();
        var statueState: tool.bossRush.BossRushData = user.userStats.bossRushData;
        this.basement.setFrame(statueState.basement);
        this.basementFireLeft.set_visible(statueState.basement == 3);
        this.basementFireRight.set_visible(statueState.basement == 3);
        var loop2: AnimManager = this.cap.get_anim().play("statueBRCap" + statueState.cap, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = Const.value0("BossRushStatue");
        }
        this.capTop.setFrame(statueState.cap);
        this.pant.set(null, statueState.getPantSpriteName());
        var loop3: AnimManager = this.skirt.get_anim().play("statueBRSkirt" + statueState.skirt, null, null).loop(null);
        if (!loop3.destroyed && loop3.stack.length > 0) {
            loop3.stack[loop3.stack.length - 1].speed = Const.value0("BossRushStatue");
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossRushStatue.__eclids;
    }
}
