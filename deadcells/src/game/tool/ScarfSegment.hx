// This file has been completely decompiled.
package tool;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;

class ScarfManager {
    public var sbFront: HSpriteBatch;
    public var sbBack: HSpriteBatch;
    public var owner: Entity;
    public var scarfs: Array<tool.ScarfSegment.Scarf>;
    public var blendMode: h2d.BlendMode;

    public function new(e: Entity) {
        this.owner = e;
        this.scarfs = ([] : Array<tool.ScarfSegment.Scarf>);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFront = new HSpriteBatch(assetsGameElements.pages[0], null);
        this.sbFront.hasRotationScale = true;
        this.owner._level.scroller.addChildAt(this.sbFront, e.curLayer);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (assetsGameElements2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBack = new HSpriteBatch(assetsGameElements2.pages[0], null);
        this.sbBack.hasRotationScale = true;
        this.owner._level.scroller.addChildAt(this.sbBack, e.curLayer);
        this.owner._level.scroller.under(this.sbBack);
        this.blendMode = h2d.BlendMode.Alpha;
    }

    public static function create(e: Entity, id: String): tool.ScarfSegment.ScarfManager {
        var blend: h2d.BlendMode;
        var inf: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var s: tool.ScarfSegment.Scarf;
        var scarf: tool.ScarfSegment.ScarfManager = new tool.ScarfSegment.ScarfManager(e);
        var skinInfos: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = Cdb.getSkinInfo(id);
        var skinItemInfos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast skinInfos : Data.Skin).item;
        var skinInfosScarfBlendMode: Int = skinInfos.scarfBlendMode;
        switch ((skinInfosScarfBlendMode : SwitchCases.ScarfBlendModeCase)) {
            case 0:
                blend = h2d.BlendMode.Alpha;
            case 1:
                blend = h2d.BlendMode.Add;
        }
        scarf.blendMode = blend;
        scarf.sbFront.blendMode = blend;
        scarf.sbBack.blendMode = blend;
        for (sid in 0...skinInfos.scarfs.length) {
            inf = (cast skinInfos.scarfs : Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>)[sid];
            s = new tool.ScarfSegment.Scarf(scarf, inf);
            scarf.scarfs.push(s);
        }
        for (s in scarf.scarfs) {
            s.init();
        }
        return scarf;
    }

    public function dispose(): Void {
        var sbFront2: HSpriteBatch = this.sbFront;
        if (sbFront2 != null && sbFront2.parent != null) {
            sbFront2.parent.removeChild(sbFront2);
        }
        var sbBack2: HSpriteBatch = this.sbBack;
        if (sbBack2 != null && sbBack2.parent != null) {
            sbBack2.parent.removeChild(sbBack2);
        }
        for (s in this.scarfs) {
            s.dispose();
        }
        this.scarfs = null;
    }

    public function postUpdate(): Void {
        for (e in this.scarfs) {
            e.postUpdate();
        }
    }

    public function push(pow_: Float, forRigid: Bool = false): Void {
        for (e in this.scarfs) {
            e.push(pow_);
        }
    }

    public function overrideBlendMode(blendMode: h2d.BlendMode): Void {
        if (this.sbFront.blendMode == blendMode && this.sbBack.blendMode == blendMode) {
            return;
        }
        this.sbFront.blendMode = blendMode;
        this.sbBack.blendMode = blendMode;
    }

    public function restoreBlendMode(): Void {
        if (this.sbFront.blendMode == this.blendMode && this.sbBack.blendMode == this.blendMode) {
            return;
        }
        this.sbFront.blendMode = this.blendMode;
        this.sbBack.blendMode = this.blendMode;
    }
}

class Scarf {
    public var manager: tool.ScarfSegment.ScarfManager;
    public var segs: Array<tool.Cooldown.ScarfSegment>;
    public var infos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
    public var owner: Entity;
    public var linkedScarf: tool.ScarfSegment.Scarf;
    public var lastOwnerDir: Int;
    public var customAttach: String;
    public var isRigidScarf: Bool;
    public var isCape: Bool;

    public function new(m: tool.ScarfSegment.ScarfManager, scarfInf: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }) {
        this.isCape = false;
        this.isRigidScarf = false;
        this.customAttach = null;
        this.lastOwnerDir = 0;
        this.infos = scarfInf;
        this.manager = m;
        this.owner = m.owner;
        this.lastOwnerDir = this.owner.dir;
        this.isRigidScarf = cast(this.infos.props.lockBehind, Bool);
        this.isCape = cast(this.infos.props.isCape, Bool);
        if (this.infos.props.customAttach != null && this.infos.props.customAttach.length > 0) {
            this.customAttach = this.infos.props.customAttach;
        }
        this.segs = ([] : Array<tool.Cooldown.ScarfSegment>);
        for (i in 0...this.infos.count) {
            var scarfSegment: tool.Cooldown.ScarfSegment = new tool.Cooldown.ScarfSegment(this.manager, this, (i > 0 ? this.segs[this.segs.length - 1] : null), i / (this.infos.count - 1), this.infos);
            if (this.linkedScarf != null) {
                scarfSegment.linkedSeg = this.linkedScarf.segs[i];
            }
            this.segs.push(scarfSegment);
        }
    }

    public function init(): Void {
        var var1: tool.ScarfSegment.Scarf = (this.infos.props.linkTo != null ? this.manager.scarfs[cast(this.infos.props.linkTo, Int)] : null);
        this.linkedScarf = var1;
        var infosCount: Int = this.infos.count;
        for (i in 0...infosCount) {
            if (this.linkedScarf != null) {
                this.segs[i].linkedSeg = this.linkedScarf.segs[i];
            }
        }
    }

    public function dispose(): Void {
        for (s in this.segs) {
            s.dispose();
        }
        this.segs = null;
    }

    public function postUpdate(): Void {
        if (this.isRigidScarf) {
            var changedDir: Bool = this.lastOwnerDir != this.owner.dir;
            if (changedDir) {
                this.instantTurnScarfDirection();
                this.lastOwnerDir = this.owner.dir;
            }
        }
        var lookingBackward: Bool = Assets.checkBackFrames(this.owner.spr, 0);
        for (e in this.segs) {
            if (lookingBackward) {
                e.gotoFrontLayer();
            } else {
                e.gotoBackLayer();
            }
            e.postUpdate(this.owner._level.tmod);
        }
    }

    public function push(pow_: Float, forRigid: Bool = false): Void {
        if (this.isRigidScarf && !forRigid) {
            return;
        }
        for (e in this.segs) {
            e.push(pow_);
        }
    }

    public function instantTurnScarfDirection(): Void {
        for (e in this.segs) {
            e.instantTurnScarfDirection();
        }
    }
}
