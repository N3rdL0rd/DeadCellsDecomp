// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GradientHiLo;
import ui.FlowBox;
import ui.Text;
import ui.icon.Icon;

class MobSelector extends GridSelector {
    public var groups: Array<Int>;
    public var mobs: Array<{ var id: String; var spr: HSprite; }>;
    public var chosenMob: String;
    public var validateCb: ((String) -> Void);
    public var rightFlowHei: Int;
    public var rightFlowWid: Int;
    public var nameText: Text;
    public var lockedSprite: HSprite;

    public function new(groups: Array<Int>, validateCb: ((String) -> Void)) {
        this.rightFlowWid = 192;
        this.rightFlowHei = 192;
        this.groups = groups;
        this.validateCb = validateCb;
        super();
    }

    public override function get_entryWid(): Int {
        return 24;
    }

    public override function get_entryHei(): Int {
        return 24;
    }

    public override function get_wid(): Int {
        return 6;
    }

    public override function initGrid(): Void {
        var spr: HSprite;
        var var61: Null<Float>;
        var var34: Null<Float>;
        var root3: h2d.Object;
        var sprPivot: SpritePivot;
        this.mobs = ([] : Array<{ var id: String; var spr: HSprite; }>);
        var mobAtlas: SpriteLib = Assets.lib.get("atlas/monsters.atlas");
        var var11: Null<Float> = 0.5;
        var var12: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var root2: h2d.Object = this.root;
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var11 == null) {
            var11 = 0.0;
        }
        var hSprite: HSprite = new HSprite(mobAtlas, "Zombie", 0, null);
        if (root2 != null) {
            root2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var11, Float);
        pivot2.centerFactorY = cast(var12, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.lockedSprite = hSprite;
        (cast this.lockedSprite.addShader(new GradientHiLo(0, 0, null)) : GradientHiLo);
        this.lockedSprite.set_visible(false);
        var dataMobs: Array<Rows.MobRow> = (cast Data.mob.all : Array<Rows.MobRow>).copy();
        for (mob in dataMobs) {
            if (this.mobIsFiltered(mob)) {
                spr = null;
                var61 = 0.5;
                var34 = 0.5;
                var zzSmooth1: Null<Bool> = null;
                root3 = this.root;
                if (var34 == null) {
                    var34 = 0.0;
                }
                if (var61 == null) {
                    var61 = 0.0;
                }
                spr = new HSprite(mobAtlas, mob.id, 0, null);
                if (root3 != null) {
                    root3.addChild(spr);
                }
                sprPivot = spr.pivot;
                sprPivot.centerFactorX = cast(var61, Float);
                sprPivot.centerFactorY = cast(var34, Float);
                sprPivot.usingFactor = true;
                sprPivot.isUndefined = false;
                if (zzSmooth1 != null) {
                    spr.smooth = zzSmooth1;
                }
                spr.set_visible(false);
                this.mobs.push(cast { id: mob.id, spr: spr });
            }
        }
        this.mobs.sort((a, b) -> (pr.Game.ME.user.userStats.hasSeenMob(a.id) && !pr.Game.ME.user.userStats.hasSeenMob(b.id) ? -1 : 1));
        super.initEntries(this.mobs.length);
        super.selectEntryAt(0, 0);
    }

    public function mobIsFiltered(mob: Rows.MobRow): Bool {
        var inGroup: Bool = false;
        for (group in this.groups) {
            if (mob.group == group) {
                inGroup = true;
                break;
            }
        }
        if (inGroup) {
            return mob.active;
        }
        return false;
    }

    public override function initRightFlow(): Void {
        this.rightFlow = FlowBox.createBoxValidation(null, cast 5, cast 5, (null : Null<Bool>), null);
        this.rightFlow.set_isVertical(true);
        this.rightFlow.set_verticalAlign(this.rightFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle));
        this.mainFlow.addChild(this.rightFlow);
        this.nameText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.nameText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.nameText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.nameText);
    }

    public override function isEntryLocked(i: Int): Bool {
        return !pr.Game.ME.user.userStats.hasSeenMob(this.mobs[i].id);
    }

    public override function getIconBmp(i: Int, p: h2d.Object): h2d.Object {
        var icon: Icon = Icon.createMobIcon(this.mobs[i].id, p);
        icon.tile.scaleToSize(this.get_entryWid(), this.get_entryHei());
        return icon;
    }

    public override function beforeUpdateSelection(): Void {
        if (((super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]) == null ? this.lockedSprite : (pr.Game.ME.user.userStats.hasSeenMob((super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]).id) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite)) != null) {
            ((super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]) == null ? this.lockedSprite : (pr.Game.ME.user.userStats.hasSeenMob((super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]).id) ? (super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]).spr : this.lockedSprite)).set_visible(false);
        }
    }

    public override function updateRightFlow(): Void {
        var var3: { var id: String; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]);
        var var2: HSprite;
        if (var3 != null) {
            var userUserStats: UserStats = pr.Game.ME.user.userStats;
            var hasSeenMob2: Bool = userUserStats.hasSeenMob((super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]).id);
            if (!hasSeenMob2) {
                var2 = this.lockedSprite;
            } else {
                var var45: { var id: String; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]);
                var2 = var45.spr;
            }
        } else {
            var2 = this.lockedSprite;
        }
        var2.set_visible(true);
        var nameText2: Text = this.nameText;
        var var62: String;
        if (this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)) {
            var62 = GetText.inlineL113(Lang.t, "VERROUILLÉ", null);
        } else {
            var langT: GetText = Lang.t;
            var dataMob: cdb.Types.IndexId<Dynamic, Dynamic> = Data.mob;
            var var68: { var id: String; var spr: HSprite; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.mobs[super.getEntryAt(this.curX, this.curY).i]);
            var62 = langT.get((cast dataMob.byId.get(var68.id) : Rows.MobRow).name, null);
        }
        nameText2.set_text(var62);
        this.updateTextsPosition();
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "Select a mob", null);
    }

    public function mobFromEntry(entry: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }): String {
        return this.mobs[entry.i].id;
    }

    public override function onResize(): Void {
        super.onResize();
        var rightFlowWid2: Float = this.rightFlowWid;
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(Std.int(this.get_pixelScale() * rightFlowWid2)));
        var rightFlowHei2: Float = this.rightFlowHei;
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(Std.int(this.get_pixelScale() * rightFlowHei2)));
        this.rightFlow.reflow();
        this.mainFlow.reflow();
        var mainFlow2: h2d.Flow = this.mainFlow;
        var var50: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var55: Float = var50 / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        var var60: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var69: Float = var60 / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow2.x = var55;
        mainFlow2.y = var69;
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        for (mob in this.mobs) {
            if (mob.spr == null) {
                continue;
            }
            var mobSpr: HSprite;
            mobSpr = mob.spr;
            var pixelScale: Float;
            pixelScale = this.get_pixelScale();
            mobSpr.scaleX = pixelScale;
            mobSpr.scaleY = pixelScale;
            var mobSpr2: HSprite;
            mobSpr2 = mob.spr;
            mobSpr2.x = globalRightFlowCenterX;
            var mobSpr3: HSprite;
            mobSpr3 = mob.spr;
            mobSpr3.y = globalRightFlowCenterY;
        }
        var lockedSprite2: HSprite = this.lockedSprite;
        var pixelScale2: Float = this.get_pixelScale();
        lockedSprite2.scaleX = pixelScale2;
        lockedSprite2.scaleY = pixelScale2;
        var lockedSprite3: HSprite = this.lockedSprite;
        lockedSprite3.x = globalRightFlowCenterX;
        var lockedSprite4: HSprite = this.lockedSprite;
        lockedSprite4.y = globalRightFlowCenterY;
        this.updateTextsPosition(true);
    }

    public function updateTextsPosition(resize: Bool = false): Void {
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        if (resize) {
            this.nameText.onResize();
            var nameText3: Text = this.nameText;
            nameText3.maxWidthWanted = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
            nameText3.onResize();
        }
        var nameText4: Text = this.nameText;
        var nameText2: Text = this.nameText;
        var var46: Float = globalRightFlowCenterX - Std.int(nameText2.get_textWidth() * nameText2.scaleX) / 2.0;
        var var52: Float = globalRightFlow.y + Std.int(this.get_pixelScale() * 10.0);
        nameText4.x = var46;
        nameText4.y = var52;
    }

    public override function onValidate(): Void {
        if (!super.getEntryAt(this.curX, this.curY).isLocked) {
            this.chosenMob = this.mobFromEntry(super.getEntryAt(this.curX, this.curY));
            this.validateCb(this.chosenMob);
        }
        super.onValidate();
    }
}
