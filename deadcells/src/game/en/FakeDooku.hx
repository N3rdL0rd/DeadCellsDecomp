// This file has been completely decompiled.
package en;

import level.disp.DookuArena;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;

class FakeDooku extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.FakeDooku);
    public static var __eclids: Array<Int> = [9581, 38538];

    public var animSpd: Float;
    public var lvlDisp: DookuArena;
    public var anchorPoint: Parallax;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.animSpd = 0.25;
        super(lvl, x, y);
        this.hei = 50.400000000000006;
        this.radius = 48.0;
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        this.hasEntityTouchChecks = false;
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        this.lvlDisp = (cast this._level.lDisp : DookuArena);
        this.anchorPoint = this.lvlDisp.getParallax("DA_hotel");
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/dooku.atlas"), "dookuIntroSatloop", 0.5, 1.0, Const.DP_FOREGROUND_BG, null, null, null);
        var loop2: AnimManager = this.spr.get_anim().play("dookuIntroSatloop", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = this.animSpd;
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_017.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_018.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_019.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.anchorPoint != null) {
            var anchorPointBounds: h2d.col.Bounds = this.anchorPoint.bounds;
            var x0: Float = this.anchorPoint.x / (anchorPointBounds.xMax - anchorPointBounds.xMin) * this.anchorPoint.vwid + this.anchorPoint.view.x - this.anchorPoint.vwid * 0.5;
            var x1: Float = this.anchorPoint.x;
            var anchorPointBounds2: h2d.col.Bounds = this.anchorPoint.bounds;
            var y0: Float = this.anchorPoint.y / (anchorPointBounds2.yMax - anchorPointBounds2.yMin) * this.anchorPoint.vhei + this.anchorPoint.view.y - this.anchorPoint.vhei * 0.5;
            var y1: Float = this.anchorPoint.y;
            var posX: Int = Math.round((x1 - x0) * this.anchorPoint.scrollX + x0);
            var posY: Int = Math.round((y1 - y0) * this.anchorPoint.scrollY + y0);
            super.setPosPixel(posX + 288, posY + 124.80000000000001);
        }
    }

    public override function getCLID(): Int {
        return en.FakeDooku.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.animSpd = 0.25;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FakeDooku.__eclids;
    }
}
