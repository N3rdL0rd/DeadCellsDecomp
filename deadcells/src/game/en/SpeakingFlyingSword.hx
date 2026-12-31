// This file has been completely decompiled.
package en;

import level.ItemGen;
import libs.RandDeck;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class SpeakingFlyingSword extends Entity {
    @:generated public static var __eclids: Array<Int> = [52045, 38538];

    public var cachedPositionX: Float;
    public var cachedPositionY: Float;
    public var anchorPositionX: Float;
    public var moveState: Bool = false;
    public var idleState: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int) {
        super(lvl, x, y);
        super.set_targetable(false);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(73, 99999.0);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.anchorPositionX = 0.0;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FlyingSword.atlas");
        var dpRoomMainBack: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, dpRoomMainBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FlyingSword0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setGlowColor(cast((cast Data.item.byId.get("FlyingSword") : Rows.ItemRow2).props.color, Int), (cast Data.item.byId.get("FlyingSword") : Rows.ItemRow2).props.color2, null, null);
        this.spr.get_anim().play("idle", null, null).loop(null);
        this.visible = false;
    }

    public function playFirstAnim(): Void {
        this.visible = true;
        this.moveState = true;
        var targetX: Int = this.cx * 24;
        var targetY: Int = this.cy * 24;
        var cxOffset: Int = 72;
        var startX: Int = (this.dir < 0 ? targetX - cxOffset : targetX + cxOffset);
        super.setPosPixel(startX, (this.cy + this.yr) * 24.0 + 24.0);
        this.cachedPositionX = startX;
        this.cachedPositionY = (this.cy + this.yr) * 24.0 + 24.0;
        this.anchorPositionX = targetX;
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.cachedPositionX; }, function(_setV: Dynamic): Void { this.cachedPositionX = cast(_setV, Float); }, null, targetX, TType.TLinear, 500.0);
        this.tw.create_(function(): Dynamic { return this.cachedPositionY; }, function(_setV: Dynamic): Void { this.cachedPositionY = cast(_setV, Float); }, null, targetY, TType.TLinear, 500.0);
        _tween.onEnd = function(): Void { this.moveState = false; };
        var play: AnimManager = this.spr.get_anim().play("atkC", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.8;
        }
        play.play("idle", 1, true);
        play.loop(null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.moveState) {
            super.setPosPixel(this.cachedPositionX, this.cachedPositionY);
        } else {
            if (this.idleState) {
                super.setPosPixel(this.anchorPositionX + Math.cos(pr.Game.ME.ftime * 0.04) * 8.0, (this.cy + this.yr) * 24.0);
            }
        }
    }

    public function forceEquipItem(): Void {
        var activeItem: tool.InventItem = this._level.game.hero.inventory.getActiveOn(0);
        if (activeItem != null) {
            var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this._level.game.hero.cx, this._level.game.hero.cy, activeItem, false, false);
            e.init();
            e.dx = -this.dir * 0.2;
            e.dy = -0.2;
            this._level.game.hero.inventory.remove(activeItem);
        }
        var up: Int = 0;
        var legendary: Bool = true;
        var colorless: Bool = true;
        var ig: ItemGen = new ItemGen(Std.random(999999), false);
        var swordItem: tool.InventItem = tool.InventItem.fromItem("FlyingSword", this._level.map.lootLevel);
        var user: User = (this._level == null ? null : this._level.game.user);
        var flag: Null<Bool> = null;
        var n: Null<Int> = null;
        ig.generateStats(swordItem, user, up, legendary, colorless, flag, n, null);
        swordItem.addAffix("Colorless");
        this._level.game.hero.inventory.add(swordItem);
        this._level.game.hero.onEquipedItemsChange(true);
    }

    public function setIdleState(): Void {
        this.idleState = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SpeakingFlyingSword.__eclids;
    }
}
