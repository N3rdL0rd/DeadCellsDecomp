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
        var keyTile: h2d.Tile;
        var kind: tool.InventItemKind = tool.InventItem.fromItem("CavernKey", null).kind;
        switch (kind) {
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
        super.initGfx();
        super.initSprite(this._level.slib, "cemeteryGraveCave", 0.5, cast 1, Const.DP_ROOM_BACK, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: 1713446, outer: (cast 16711680 : Null<Int>), power: (cast 0.0 : Null<Float>), animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        this.glow = new GlowKey(colorsData);
        (cast this.spr.addShader(this.glow) : GlowKey);
        var userStory: tool.StoryManager = this._level.game.user.story;
        var counter: Null<Int> = (userStory.counters.exists("cavernDoorOpened") ? userStory.counters.get("cavernDoorOpened") : 0);
        if (counter == 1) {
            var keySpr: h2d.Bitmap = this.getKeySprite();
            this._level.scroller.addChildAt(keySpr, Const.DP_ROOM_BACK);
            this._level.lDisp.applyLayerConf(keySpr, "MainBackWalls");
            keySpr.x = (this.cx + this.xr) * 24.0 + 7.0;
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
        var userStory: tool.StoryManager = this._level.game.user.story;
        var counter: Null<Int> = (userStory.counters.exists("cavernDoorOpened") ? userStory.counters.get("cavernDoorOpened") : 0);
        return counter != 1;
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
        super.onFocus();
        var story = this._level.game.user.story;
        var opened: Null<Int> = story.counters.exists("cavernDoorOpened") ? story.counters.get("cavernDoorOpened") : 0;
        if (opened != 1) {
            super.createLightTip(null).addActivate(
                this.hasKey() ? GetText.inlineL113(Lang.t, "Utiliser", null) : GetText.inlineL113(Lang.t, "Inspecter", null),
                null, null);
        }
    }

    public function openDoor(by: Entity): Void {
        var checkedSelf = this;
        var targets: Array<en.inter.door.TriggeredDoor> = ([] : Array<en.inter.door.TriggeredDoor>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
            var n: Int;
            if (item._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap;
                if (item._level == null) {
                    levelMap = null;
                } else {
                    levelMap = item._level.map;
                }
                var cx2: Int;
                cx2 = item.cx;
                var cy2: Int;
                cy2 = item.cy;
                var cellToRoom: Int;
                if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                    cellToRoom = levelMap.cellToRoom[cx2 + cy2 * levelMap.wid];
                } else {
                    cellToRoom = -1;
                }
                n = cellToRoom;
            }
            var n2: Int;
            if (checkedSelf._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap;
                if (checkedSelf._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = checkedSelf._level.map;
                }
                var cx3: Int;
                cx3 = checkedSelf.cx;
                var cy3: Int;
                cy3 = checkedSelf.cy;
                var cellToRoom2: Int;
                if (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei) {
                    cellToRoom2 = levelMap2.cellToRoom[cx3 + cy3 * levelMap2.wid];
                } else {
                    cellToRoom2 = -1;
                }
                n2 = cellToRoom2;
            }
            if (n == n2) {
                targets.push(item);
            }
        }
        var door: en.inter.door.TriggeredDoor = targets[0];
        var enumIndex: Int = Type.enumIndex(door.triggerability);
        switch (enumIndex) {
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
        var enumParam: String;
        var flag: Bool;
        var kind3: tool.InventItemKind;
        this._level.game.hero.inventory.removeOne("CavernKey");
        this._level.game.user.story.counters.set("cavernDoorOpened", 1);
        var me: HUD = HUD.ME;
        me.keyStock.removeChildren();
        for (item in me.game.hero.inventory.items) {
            if (!item.hasTag("Key")) {
                kind2 = item.kind;
                switch (kind2) {
                    case Weapon(enumParam70):
                        enumParam = enumParam70;
                    case Active(enumParam71):
                        enumParam = enumParam71;
                    case Talisman(enumParam72):
                        enumParam = enumParam72;
                    case BagItem(enumParam73):
                        enumParam = enumParam73;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam74):
                        enumParam = enumParam74;
                    case PreciousLoot(enumParam75):
                        enumParam = enumParam75;
                    case Meta(enumParam76):
                        enumParam = enumParam76;
                    case Perk(enumParam77):
                        enumParam = enumParam77;
                    case Skin(enumParam78):
                        enumParam = enumParam78;
                    case Head(enumParam79):
                        enumParam = enumParam79;
                    case Aspect(enumParam80):
                        enumParam = enumParam80;
                    case BossRushStatueUnlock(enumParam81):
                        enumParam = enumParam81;
                }
                flag = enumParam == "QuarterUp";
            } else {
                flag = true;
            }
            if (flag) {
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam82):
                        enumParam = enumParam82;
                    case Active(enumParam83):
                        enumParam = enumParam83;
                    case Talisman(enumParam84):
                        enumParam = enumParam84;
                    case BagItem(enumParam85):
                        enumParam = enumParam85;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam86):
                        enumParam = enumParam86;
                    case PreciousLoot(enumParam87):
                        enumParam = enumParam87;
                    case Meta(enumParam88):
                        enumParam = enumParam88;
                    case Perk(enumParam89):
                        enumParam = enumParam89;
                    case Skin(enumParam90):
                        enumParam = enumParam90;
                    case Head(enumParam91):
                        enumParam = enumParam91;
                    case Aspect(enumParam92):
                        enumParam = enumParam92;
                    case BossRushStatueUnlock(enumParam93):
                        enumParam = enumParam93;
                }
                Icon.createItemIcon(enumParam, me.keyStock);
            }
        }
        Main.ME.writeSave();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        by.cancelMainSkills(null);
        by.cancelVelocities();
        by.interruptHeroSkills();
        if (this.hasKey()) {
            var gc: GameCinematic = new GameCinematic();
            var standX = (this.cx + this.xr) * 24.0 - 36.0;
            var keySpr: h2d.Bitmap = this.getKeySprite();
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{inner:-32640}];
            var glowPower=4.0;
            var glowPowerTween:Tween=null;
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = null;
            this.consumeKey();
            gc.cm.__beginNewQueue();
            gc.cm.__add(function(): Void { this._level.viewport.track(this, null); }, 0, null);
            if (by.cx != standX) {
                gc.cm.__add(function(): Void {
                    gc.heroWalkUntil(by, standX, null, (null : (Void -> Void)));
                }, 0, null);
                gc.cm.__add(function() {}, 0, "");
            }
            gc.cm.__add(function(): Void {         var audioRecv = Audio.ME;        var loader: hxd.res.Loader = hxd.Res.get_loader();audioRecv.playJingle((cast loader.loadCache("sfx/cine/insert_cavern_key.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0); }, 0, null);
            gc.cm.__add(function(): Void { by.lookAt(this); }, 0, null);
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(function(): Void { this._level.scroller.addChildAt(keySpr, Const.DP_FOREGROUND); }, 0, null);
            gc.cm.__add(function() { by.spr.get_anim().play("carryItem", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function(): Void {         var tw2: Tweenie = this.tw;
                var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return keySpr.x; }, function(keyValue: Dynamic) {
                    keySpr.x = cast(keyValue, Float);
                }, (by.cx + by.xr) * 24.0 + by.dir * 20, (by.cx + by.xr) * 24.0, 300.0); }, 0, null);
            gc.cm.__add(function(): Void {         var tw2: Tweenie = this.tw;
                var _tween: Tween = Tweenie.inlineL357(tw2, function():Dynamic {return keySpr.y;}, function(keyValue: Dynamic) {
                    keySpr.y = cast(keyValue, Float);
                }, (by.cy + by.yr) * 24.0 - by.hei * 0.5, by.get_headY() - 30.0, 450.0); }, 0, null);
            gc.cm.__add(function() {}, 450, null);
            gc.cm.__add(function(): Void { this._level.fx.majorItemShine(keySpr.x, keySpr.y, 2596568); }, 0, null);
            gc.cm.__add(function() {}, 800, null);
            gc.cm.__add(function(): Void { by.spr.get_anim().stopWithStateAnims(); }, 0, null);
            gc.cm.__add(function(): Void {
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return keySpr.x; }, function(this_: Dynamic) {
                    keySpr.x = cast(this_, Float);
                }, null, (this.cx + this.xr) * 24.0 + 7.0, TType.TEase, 800.0);
            }, 0, null);
            gc.cm.__add(function(): Void {
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return keySpr.y; }, function(this_: Dynamic) {
                    keySpr.y = cast(this_, Float);
                }, null, (this.cy + this.yr) * 24.0 - 60.0, TType.TEase, 800.0);
            }, 0, null);
            gc.cm.__add(function() {}, 800, null);
            gc.cm.__add(function(): Void { this._level.fx.majorItemShine(keySpr.x, keySpr.y, 2596568); }, 0, null);
            gc.cm.__add(function(): Void { this._level.scroller.addChildAt(keySpr, Const.DP_ROOM_BACK); }, 0, null);
            gc.cm.__add(function(): Void { this._level.lDisp.applyLayerConf(keySpr, "MainBackWalls"); }, 0, null);
            gc.cm.__add(function(): Void { this.glow.setGlowDatas(cast colorsData); }, 0, null);
            gc.cm.__add(function(): Void {         var tw2: Tweenie = this.tw;
                var _tween=tw2.create_(function():Dynamic {return glowPower;}, function(newPower:Dynamic) {glowPower=cast(newPower,Float);},4.0,1.0,TType.TEaseOut,800.0);
                glowPowerTween = _tween; }, 0, null);
            gc.cm.__add(function(): Void {         glowPowerTween.onUpdate = function() {
                    var currentGlow: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.glow.getGlowData(0);
                    glowData = currentGlow;
                    glowData.power = glowPower;
                    this.glow.setGlowDatas([glowData]);
                }; }, 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function(): Void { this.openDoor(by); }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function(): Void { this._level.viewport.track(by, null); }, 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.cm.__add(function(): Void { by.cancelVelocities(); }, 0, null);
            gc.cm.__add(function(): Void { by.spr.get_anim().stopWithStateAnims(); }, 0, null);
            gc.cm.__add(function() {
                var byCd: tool.Cooldown = by.cd;
                byCd._setF(538968064, 0.15 * by.cd.baseFps, false);
            }, 0, null);
            gc.cm.__add(function(): Void { by.lookAt(this); }, 0, null);
        } else {
            var gc1: GameCinematic = new GameCinematic();
            var standX = (this.cx + this.xr) * 24.0 - 36.0;
            gc1.cm.__beginNewQueue();
            gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            if (by.cx != standX) {
                gc1.cm.__add(function(): Void {
                    gc1.heroWalkUntil(by, standX, null, (null : (Void -> Void)));
                }, 0, null);
                gc1.cm.__add(function() {}, 0, "");
            }
            gc1.cm.__add(() -> by.lookAt(this), 0, null);
            gc1.cm.__add(function() {}, 100, null);
            gc1.cm.__add(function() { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
            gc1.cm.__add(() -> {
                var inlineL113: String = GetText.inlineL113(Lang.t, "Drôle d'idée d'avoir placé une tombe sous terre...", null);
                this.narrate(by, inlineL113, null);
                return;
            }, 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(function() { by.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
            gc1.cm.__add(() -> {
                var inlineL113: String = GetText.inlineL113(Lang.t, "Et puis le trou qui sert à placer un artefact pour ouvrir la porte...Pas très discret !", null);
                this.narrate(by, inlineL113, null);
                return;
            }, 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.closeSay(), 0, null);
            gc1.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
            gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
            gc1.cm.__add(() -> by.cancelVelocities(), 0, null);
            gc1.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
            gc1.cm.__add(function() {
                var cdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var byCd: tool.Cooldown = by.cd;
                byCd._setF(538968064, 0.15 * by.cd.baseFps, false);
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
}
