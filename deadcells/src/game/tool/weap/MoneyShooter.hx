// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MoneyShooter extends tool.Cooldown.Weapon {
    public var hasEnoughGold: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function get_minGold(): Null<Int> {
        return this.itemInf.props.count;
    }

    public function get_heroGold(): Int {
        return this.owner._level.game.data.money;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.hasEnoughGold) {
            var heroGold: Int = this.get_heroGold();
            if (cast(this.get_minGold(), Int) < heroGold) {
                this.hasEnoughGold = true;
                super.setCritFeedback(cast 99999);
            } else {
                if (this.hasEnoughGold && this.get_heroGold() < cast(this.get_minGold(), Int)) {
                    this.hasEnoughGold = false;
                    super.stopCritFeedback();
                }
            }
        } else {
            if (this.hasEnoughGold && this.get_heroGold() < cast(this.get_minGold(), Int)) {
                this.hasEnoughGold = false;
                super.stopCritFeedback();
            }
        }
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (super.get_cycle() == 0 ? 43.2 : 24.0);
    }

    public override function prepare(attackSpeed: Float): Void {
        if (!this.hasEnoughGold) {
            this.onOutOfAmmoTry();
            return;
        }
        super.prepare(attackSpeed);
    }

    public override function onOutOfAmmoTry(): Void {
        this.owner.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
    }

    public override function onExecute(): Bool {
        var var102: Float;
        var var106: Float;
        var var108: Int;
        var pf: Platform;
        var var115: Float;
        var pivot2: SpritePivot;
        var var50: LibGroup;
        var var179: LibGroup;
        var var55: FrameData;
        if (this.get_heroGold() < cast(this.get_minGold(), Int)) {
            return false;
        }
        super.onExecute();
        this.owner.substractMoney(cast(this.get_minGold(), Int));
        var owner2: en.Hero = this.owner;
        var minGold: Int = cast(this.get_minGold(), Int);
        owner2.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: minGold }), 16744448);
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var owner3: en.Hero = this.owner;
        var var88: Float = cast(super.get_curSkillInf().props.bump, Float) * -this.owner.dir;
        if (owner3.life > 0 && !owner3.destroyed) {
            var var92: Int = (var88 > 0.0 ? 1 : -1);
            var var100: Float = 0.5 + (owner3.dx + owner3.bdx + (var88 < 0.0 ? -var88 : var88)) * 5.0;
            if (owner3.get_pf() == null) {
                var102 = 0.0;
            } else {
                var106 = owner3.cx + owner3.xr;
                if (var92 == -1) {
                    var108 = owner3.get_pf().left;
                } else {
                    pf = owner3.get_pf();
                    var108 = pf.left + pf.wid - 1 + 1;
                }
                var115 = var106 - var108;
                var102 = (var115 < 0.0 ? -var115 : var115);
            }
            if (var100 < var102) {
                owner3.bump(var88, 0.0, true);
            }
        }
        this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_moneyshot_release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(2);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var owner4: en.Hero = this.owner;
        var var133: Null<Float> = super.get_curSkillInf().props.speed;
        if (var133 == null) {
            var133 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner4, atk, ang, var133, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = cast(super.get_curSkillInf().props.range, Float) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
        var var153: Int = 1 + Std.random(3);
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "goldNugget") {
            bSpr.groupName = "goldNugget";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var50 = lib3.currentGroup;
            } else {
                var50 = lib3.groups.get(groupName2);
            }
            bSpr.group = var50;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var179 = lib2.currentGroup;
            } else {
                var179 = lib2.groups.get(groupName3);
            }
            if (var179 == null) {
                var55 = null;
            } else {
                var55 = var179.frames[var153];
            }
            bSpr.frameData = var55;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($var153)';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(var153);
        } else {
            bSpr.setEmptyTexture();
        }
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        if (this.item.hasAffix("PayToWin")) {
            b.pierceCount += 99;
            b.onBulletHit = function(e: Entity, atk: tool.atk.AttackData) {
        if (atk.isSuccess() && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob() && e.life <= 0) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("PayToWin");
            this.owner.addMoney(Std.int(cast(inf.props.count, Int)));
            var arg0Owner: en.Hero = this.owner;
            var propsCount: Int = Std.int(cast(inf.props.count, Int));
            e.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: propsCount }), 16760576);
        }
    };
        }
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
        return false;
    }
}
