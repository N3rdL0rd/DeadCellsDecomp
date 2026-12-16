// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import ui.Saying;
import libs.data.GetText;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import ui.icon.Icon;
import tool.Cooldown.__ClosureCtx_9687;
import tool.Cooldown.__ClosureCtx_9691;
import tool.Cooldown.__ClosureCtx_9693;
import tool.Cooldown.__ClosureCtx_9701;
import tool.Cooldown.__ClosureCtx_9705;
import tool.Cooldown.Weapon;
import en.Active;
class CemeteryGraveCave extends en.Interactive {
    public static var __eclids: Array<Int> = [40502, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CemeteryGraveCave);

    public var glow: GlowKey;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 168.0;
        this.radius = 72.0;
        this.onScreenPadding = 360;
        super.disableAllPhysics();
    }

    public function getKeySprite(): h2d.Bitmap {
        var keyTile: h2d.Tile = cast null;
        var kind2: tool.InventItemKind = tool.InventItem.fromItem("CavernKey", null).kind;
        switch (kind2) {
            case Weapon(enumParam48):
                keyTile = Assets.getItem(enumParam48);
            case Active(enumParam49):
                keyTile = Assets.getItem(enumParam49);
            case Talisman(enumParam50):
                keyTile = Assets.getItem(enumParam50);
            case BagItem(enumParam51):
                keyTile = Assets.getItem(enumParam51);
            case __D_Passive:
                keyTile = null;
            case Consumable(enumParam52):
                keyTile = Assets.getItem(enumParam52);
            case PreciousLoot(enumParam53):
                keyTile = Assets.getItem(enumParam53);
            case Meta(enumParam54):
                keyTile = Assets.getItem(enumParam54);
            case Perk(enumParam55):
                keyTile = Assets.getItem(enumParam55);
            case Skin(enumParam56):
                keyTile = Assets.getItem(enumParam56);
            case Head(enumParam57):
                keyTile = Assets.getItem(enumParam57);
            case Aspect(enumParam58):
                keyTile = Assets.getItem(enumParam58);
            case BossRushStatueUnlock(enumParam59):
                keyTile = Assets.getItem(enumParam59);
        }
        keyTile.dx = -Std.int(0.5 * keyTile.width);
        keyTile.dy = -Std.int(0.5 * keyTile.height);
        return new h2d.Bitmap(keyTile, null);
    }

    public override function initGfx(): Void {
        var var64: Null<Int>;
        super.initGfx();
        super.initSprite(this._level.slib, "cemeteryGraveCave", 0.5, cast 1, Const.DP_ROOM_BACK, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var21: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var21[0] = cast { inner: 1713446, outer: 16711680, power: 0.0, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var21);
        this.glow = new GlowKey(colorsData);
        (cast this.spr.addShader(this.glow) : GlowKey);
        var userStory: tool.StoryManager = this._level.game.user.story;
        if (userStory.counters.exists("cavernDoorOpened")) {
            var64 = userStory.counters.get("cavernDoorOpened");
        } else {
            var64 = 0;
        }
        if (var64 == 1) {
            var keySpr: h2d.Bitmap = this.getKeySprite();
            this._level.scroller.addChildAt(keySpr, Const.DP_ROOM_BACK);
            this._level.lDisp.applyLayerConf(keySpr, "MainBackWalls");
            keySpr.posChanged = true;
            keySpr.x = (this.cx + this.xr) * 24.0 + 7.0;
            keySpr.posChanged = true;
            keySpr.y = (this.cy + this.yr) * 24.0 - 60.0;
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.glow.getGlowData(0);
            glowData.power = 1.0;
            this.glow.setGlowDatas([glowData]);
        }
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var7: Null<Int>;
        var userStory: tool.StoryManager = this._level.game.user.story;
        if (userStory.counters.exists("cavernDoorOpened")) {
            var7 = userStory.counters.get("cavernDoorOpened");
        } else {
            var7 = 0;
        }
        return var7 != 1;
    }

    public function hasKey(): Bool {
        return this._level.game.hero.inventory.countItemKind("CavernKey") > 0;
    }

    public function narrate(by: Entity, str: String, c: Null<Int>): Void {
        super.closeSay();
        this.lastSay = new Saying(by, str, c, null, null, null, null);
        this.lastSay.offset(0.0, -25.0);
    }

    public override function onFocus(): Void {
        var var6: Null<Int>;
        var var24: String;
        super.onFocus();
        var userStory: tool.StoryManager = this._level.game.user.story;
        if (userStory.counters.exists("cavernDoorOpened")) {
            var6 = userStory.counters.get("cavernDoorOpened");
        } else {
            var6 = 0;
        }
        if (var6 != 1) {
            var e: LightTip = super.createLightTip(null);
            if (this.hasKey()) {
                var24 = GetText.inlineL113(Lang.t, "Utiliser", null);
            } else {
                var24 = GetText.inlineL113(Lang.t, "Inspecter", null);
            }
            e.addActivate(var24, null, null);
        }
    }

    public function openDoor(by: Entity): Void {
        var var30: Int;
        var var15: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var39: Int;
        var var44: Int;
        var var46: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var58: Int;
        var targets: Array<en.inter.door.TriggeredDoor> = ([] : Array<en.inter.door.TriggeredDoor>);
        for (var14 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
            if (var14._level == null) {
                var30 = -1;
            } else {
                if (var14._level == null) {
                    var15 = null;
                } else {
                    var15 = var14._level.map;
                }
                cx2 = var14.cx;
                cy2 = var14.cy;
                if (cx2 >= 0 && cx2 < var15.wid && cy2 >= 0 && cy2 < var15.hei) {
                    var39 = var15.cellToRoom[cx2 + cy2 * var15.wid];
                } else {
                    var39 = -1;
                }
                var30 = var39;
            }
            if (this._level == null) {
                var44 = -1;
            } else {
                if (this._level == null) {
                    var46 = null;
                } else {
                    var46 = this._level.map;
                }
                cx3 = this.cx;
                cy3 = this.cy;
                if (cx3 >= 0 && cx3 < var46.wid && cy3 >= 0 && cy3 < var46.hei) {
                    var58 = var46.cellToRoom[cx3 + cy3 * var46.wid];
                } else {
                    var58 = -1;
                }
                var44 = var58;
            }
            if (var30 == var44) {
                targets.push(var14);
            }
        }
        var door: en.inter.door.TriggeredDoor = targets[0];
        var var67: Int = Type.enumIndex(door.triggerability);
        switch (var67) {
            case 0:
            case 1:
                door.triggerability = Triggerability.Never;
                door.onDistantTrigger(this, by);
            case 2:
                door.onDistantTrigger(this, by);
        }
    }

    public function consumeKey(): Void {
        var kind2: tool.InventItemKind;
        var var23: String = "";
        var var25: Bool;
        var kind3: tool.InventItemKind;
        this._level.game.hero.inventory.removeOne("CavernKey");
        this._level.game.user.story.counters.set("cavernDoorOpened", 1);
        var var13: HUD = HUD.ME;
        var13.keyStock.removeChildren();
        for (var19 in var13.game.hero.inventory.items) {
            if (!var19.hasTag("Key")) {
                kind2 = var19.kind;
                switch (kind2) {
                    case Weapon(enumParam70):
                        var23 = enumParam70;
                    case Active(enumParam71):
                        var23 = enumParam71;
                    case Talisman(enumParam72):
                        var23 = enumParam72;
                    case BagItem(enumParam73):
                        var23 = enumParam73;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam74):
                        var23 = enumParam74;
                    case PreciousLoot(enumParam75):
                        var23 = enumParam75;
                    case Meta(enumParam76):
                        var23 = enumParam76;
                    case Perk(enumParam77):
                        var23 = enumParam77;
                    case Skin(enumParam78):
                        var23 = enumParam78;
                    case Head(enumParam79):
                        var23 = enumParam79;
                    case Aspect(enumParam80):
                        var23 = enumParam80;
                    case BossRushStatueUnlock(enumParam81):
                        var23 = enumParam81;
                }
                var25 = var23 == "QuarterUp";
            } else {
                var25 = true;
            }
            if (var25) {
                kind3 = var19.kind;
                switch (kind3) {
                    case Weapon(enumParam82):
                        var23 = enumParam82;
                    case Active(enumParam83):
                        var23 = enumParam83;
                    case Talisman(enumParam84):
                        var23 = enumParam84;
                    case BagItem(enumParam85):
                        var23 = enumParam85;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam86):
                        var23 = enumParam86;
                    case PreciousLoot(enumParam87):
                        var23 = enumParam87;
                    case Meta(enumParam88):
                        var23 = enumParam88;
                    case Perk(enumParam89):
                        var23 = enumParam89;
                    case Skin(enumParam90):
                        var23 = enumParam90;
                    case Head(enumParam91):
                        var23 = enumParam91;
                    case Aspect(enumParam92):
                        var23 = enumParam92;
                    case BossRushStatueUnlock(enumParam93):
                        var23 = enumParam93;
                }
                Icon.createItemIcon(var23, var13.keyStock);
            }
        }
        Main.ME.writeSave();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var standX: Float;
        by.cancelMainSkills(null);
        by.cancelVelocities();
        by.interruptHeroSkills();
        if (this.hasKey()) {
            var gc: GameCinematic = new GameCinematic();
            standX = (this.cx + this.xr) * 24.0 - 36.0;
            var keySpr: h2d.Bitmap = this.getKeySprite();
            var var12: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var12[0] = cast { inner: -32640 };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var12);
            var glowPower: Array<Float> = [4.0];
            var glowPowerTween: Array<Tween> = [null];
            var glowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [null];
            this.consumeKey();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            if (by.cx != standX) {
                gc.cm.__add(() -> __anon_23487(__ClosureCtx_9687.Ctx(by, gc, standX)), 0, null);
                gc.cm.__add(function() {}, 0, "");
            }
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            gc.cm.__add(() -> audioRecv.playJingle((cast loader.loadCache("sfx/cine/insert_cavern_key.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0), 0, null);
            gc.cm.__add(() -> by.lookAt(this), 0, null);
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this._level.scroller.addChildAt(keySpr, Const.DP_FOREGROUND), 0, null);
            gc.cm.__add(function() { by.spr.get_anim().play("carryItem", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(() -> __anon_23494(__ClosureCtx_9693.Ctx(by, keySpr, this)), 0, null);
            gc.cm.__add(() -> __anon_23497(__ClosureCtx_9693.Ctx(by, keySpr, this)), 0, null);
            gc.cm.__add(function() {}, 450, null);
            gc.cm.__add(() -> this._level.fx.majorItemShine(keySpr.x, keySpr.y, 2596568), 0, null);
            gc.cm.__add(function() {}, 800, null);
            gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(() -> __anon_23504(__ClosureCtx_9691.Ctx(keySpr, this)), 0, null);
            gc.cm.__add(() -> __anon_23507(__ClosureCtx_9691.Ctx(keySpr, this)), 0, null);
            gc.cm.__add(function() {}, 800, null);
            gc.cm.__add(() -> this._level.fx.majorItemShine(keySpr.x, keySpr.y, 2596568), 0, null);
            gc.cm.__add(() -> this._level.scroller.addChildAt(keySpr, Const.DP_ROOM_BACK), 0, null);
            gc.cm.__add(() -> this._level.lDisp.applyLayerConf(keySpr, "MainBackWalls"), 0, null);
            gc.cm.__add(() -> this.glow.setGlowDatas(cast colorsData), 0, null);
            gc.cm.__add(() -> __anon_23515(__ClosureCtx_9701.Ctx(glowPower, glowPowerTween, this)), 0, null);
            gc.cm.__add(() -> __anon_23518(__ClosureCtx_9705.Ctx(glowPower, glowPowerTween, glowData, this)), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(() -> this.openDoor(by), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.cm.__add(() -> by.cancelVelocities(), 0, null);
            gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var byCd: tool.Cooldown = by.cd;
        var var18: Float = Math.ffloor(0.15 * by.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = byCd.fastCheck.get(538968064);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    byCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    byCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(538968064, var18);
                    byCd.fastCheck.set(538968064, cdInst);
                    byCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            gc.cm.__add(() -> by.lookAt(this), 0, null);
        } else {
            var gc1: GameCinematic = new GameCinematic();
            standX = (this.cx + this.xr) * 24.0 - 36.0;
            gc1.cm.__beginNewQueue();
            gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            if (by.cx != standX) {
                gc1.cm.__add(() -> __anon_23530(__ClosureCtx_9687.Ctx(by, gc1, standX)), 0, null);
                gc1.cm.__add(function() {}, 0, "");
            }
            gc1.cm.__add(() -> by.lookAt(this), 0, null);
            gc1.cm.__add(function() {}, 100, null);
            gc1.cm.__add(function() { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
            gc1.cm.__add(() -> {
        var var9: String = GetText.inlineL113(Lang.t, "Drôle d'idée d'avoir placé une tombe sous terre...", null);
        this.narrate(by, var9, null);
        return;
    }, 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(function() { by.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
            gc1.cm.__add(() -> {
        var var9: String = GetText.inlineL113(Lang.t, "Et puis le trou qui sert à placer un artefact pour ouvrir la porte...Pas très discret !", null);
        this.narrate(by, var9, null);
        return;
    }, 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.closeSay(), 0, null);
            gc1.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
            gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
            gc1.cm.__add(() -> by.cancelVelocities(), 0, null);
            gc1.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc1.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var byCd: tool.Cooldown = by.cd;
        var var18: Float = Math.ffloor(0.15 * by.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = byCd.fastCheck.get(538968064);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    byCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    byCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(538968064, var18);
                    byCd.fastCheck.set(538968064, cdInst);
                    byCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            gc1.cm.__add(() -> by.lookAt(this), 0, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CemeteryGraveCave.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CemeteryGraveCave.__clid;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_23487(by: __ClosureCtx_9687): Void {
        (switch (by) { case __ClosureCtx_9687.Ctx(_, __param, _): __param; }).heroWalkUntil((switch (by) { case __ClosureCtx_9687.Ctx(__param, _, _): __param; }), (switch (by) { case __ClosureCtx_9687.Ctx(_, _, __param): __param; }), null, 2.0, null);
    }

    public static function __anon_23488(): Void {
    }

    public static function __anon_23491(): Void {
    }

    public static function __anon_23494(by: __ClosureCtx_9693): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (by) { case __ClosureCtx_9693.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (by) { case __ClosureCtx_9693.Ctx(_, __param, _): __param; }).x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(keySpr: Dynamic) {
        (switch (by) { case __ClosureCtx_9693.Ctx(_, __param, _): __param; }).posChanged = true;
        (switch (by) { case __ClosureCtx_9693.Ctx(_, __param, _): __param; }).x = cast(keySpr, Float);
    };
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, ((switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).xr) * 24.0 + (switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).dir * 20, ((switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).xr) * 24.0, 300.0);
    }

    public static function __anon_23497(by: __ClosureCtx_9693): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (by) { case __ClosureCtx_9693.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (by) { case __ClosureCtx_9693.Ctx(_, __param, _): __param; }).y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(keySpr: Dynamic) {
        (switch (by) { case __ClosureCtx_9693.Ctx(_, __param, _): __param; }).posChanged = true;
        (switch (by) { case __ClosureCtx_9693.Ctx(_, __param, _): __param; }).y = cast(keySpr, Float);
    };
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, ((switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).cy + (switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).hei * 0.5, (switch (by) { case __ClosureCtx_9693.Ctx(__param, _, _): __param; }).get_headY() - 30.0, 450.0);
    }

    public static function __anon_23500(): Void {
    }

    public static function __anon_23502(): Void {
    }

    public static function __anon_23504(keySpr: __ClosureCtx_9691): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (keySpr) { case __ClosureCtx_9691.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (keySpr) { case __ClosureCtx_9691.Ctx(__param, _): __param; }).x;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (keySpr) { case __ClosureCtx_9691.Ctx(__param, _): __param; }).posChanged = true;
        (switch (keySpr) { case __ClosureCtx_9691.Ctx(__param, _): __param; }).x = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (keySpr) { case __ClosureCtx_9691.Ctx(_, __param): __param; }).cx + (switch (keySpr) { case __ClosureCtx_9691.Ctx(_, __param): __param; }).xr) * 24.0 + 7.0, TType.TEase, 800.0);
    }

    public static function __anon_23507(keySpr: __ClosureCtx_9691): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (keySpr) { case __ClosureCtx_9691.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (keySpr) { case __ClosureCtx_9691.Ctx(__param, _): __param; }).y;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (keySpr) { case __ClosureCtx_9691.Ctx(__param, _): __param; }).posChanged = true;
        (switch (keySpr) { case __ClosureCtx_9691.Ctx(__param, _): __param; }).y = cast(this_, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (keySpr) { case __ClosureCtx_9691.Ctx(_, __param): __param; }).cy + (switch (keySpr) { case __ClosureCtx_9691.Ctx(_, __param): __param; }).yr) * 24.0 - 60.0, TType.TEase, 800.0);
    }

    public static function __anon_23510(): Void {
    }

    public static function __anon_23515(glowPower: __ClosureCtx_9701): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (glowPower) { case __ClosureCtx_9701.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (glowPower) { case __ClosureCtx_9701.Ctx(__param, _, _): __param; })[0];
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(glowPowerTween: Dynamic) {
        var tw2: Array<Float> = (switch (glowPower) { case __ClosureCtx_9701.Ctx(__param, _, _): __param; });
        tw2[0] = cast(glowPowerTween, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 4.0, 1.0, TType.TEaseOut, 800.0);
        var var15: Array<Dynamic> = (switch (glowPower) { case __ClosureCtx_9701.Ctx(_, __param, _): __param; });
        var15[0] = _tween;
    }

    public static function __anon_23518(glowPower: __ClosureCtx_9705): Void {
        (switch (glowPower) { case __ClosureCtx_9705.Ctx(_, __param, _, _): __param; })[0].onUpdate = function() {
        var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = (switch (glowPower) { case __ClosureCtx_9705.Ctx(_, _, _, __param): __param; }).glow.getGlowData(0);
        var var6: Array<Dynamic> = (switch (glowPower) { case __ClosureCtx_9705.Ctx(_, _, __param, _): __param; });
        var6[0] = glowData;
        (switch (glowPower) { case __ClosureCtx_9705.Ctx(_, _, __param, _): __param; })[0].power = (switch (glowPower) { case __ClosureCtx_9705.Ctx(__param, _, _, _): __param; })[0];
        var glow2: GlowKey = (switch (glowPower) { case __ClosureCtx_9705.Ctx(_, _, _, __param): __param; }).glow;
        var var29: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var29[0] = (switch (glowPower) { case __ClosureCtx_9705.Ctx(_, _, __param, _): __param; })[0];
        glow2.setGlowDatas(cast hl.types.ArrayObj.alloc(var29));
    };
    }

    public static function __anon_23520(): Void {
    }

    public static function __anon_23522(): Void {
    }

    public static function __anon_23530(by: __ClosureCtx_9687): Void {
        (switch (by) { case __ClosureCtx_9687.Ctx(_, __param, _): __param; }).heroWalkUntil((switch (by) { case __ClosureCtx_9687.Ctx(__param, _, _): __param; }), (switch (by) { case __ClosureCtx_9687.Ctx(_, _, __param): __param; }), null, 2.0, null);
    }

    public static function __anon_23531(): Void {
    }

    public static function __anon_23533(): Void {
    }

    public static function __anon_23536(): Void {
    }

    public static function __anon_23539(): Void {
    }
}
