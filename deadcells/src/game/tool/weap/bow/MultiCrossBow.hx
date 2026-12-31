// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MultiCrossBow extends tool.weap.BaseBow {
    public var angDir: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.angDir = Std.random(2) * 2 - 1;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function playShootAnim(): Void {
        var sprLib: SpriteLib = this.owner.spr.lib;
        var shootAnimId: String = super.getShootAnimId();
        var currentGroup: LibGroup = (shootAnimId == null ? sprLib.currentGroup : sprLib.groups.get(shootAnimId));
        var a: Array<Int> = currentGroup.anim;
        this.owner.spr.get_anim().playCustomSequence(super.getShootAnimId(), a[a.length - (4 + Std.random(3))], a[a.length - 1], null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        if (!super.consumeAmmo()) {
            return;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.onHit = function(b: Entity, e: Entity) {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var eCx: Int;
        var n: Int;
        var eYr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var n2: Int;
        var n3: Int;
        e.setAffectS(9, e.getDiminishingFactor(30, 10, 30, null) * 0.06);
        var propsBump: Float = cast(this.get_curSkillInf().props.bump, Float);
        if (propsBump > 0.0) {
            var value2: Float = b.dir * cast(this.get_curSkillInf().props.bump, Float);
            var value3: Float = 0.9 + Math.random() * 0.20000000000000007;
            flag = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var value4: Float = value2 * value3 * (flag ? 1.0 : 1.4) * e.getDiminishingFactor(31, 30, 90, null);
            e.bump(value4, 0.0, null);
        }
    };
        var value: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var angDir: Int = this.angDir;
        var propsBump2: Float = cast(super.get_curSkillInf().props.bump, Float);
        var a: Float = value + angDir * (Math.random() * propsBump2);
        var value5: Null<Float> = cast 1;
        if (value5 == null) {
            value5 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, a, value5, "smallArrow");
        b.init();
        b.shootFromWeapon(this, 0, -2);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 0.1 + Math.random() * 0.30000000000000004, null);
        var bSpr: HSprite = b.spr;
        var ctlGroup: SpriteLib = null;
        var ctlRandom = Std.random;
        var lib: SpriteLib = bSpr.lib;
        var ctlFrame = 0;
        if (ctlFrame < 0 || !lib.groups.exists("smallBolt") || (lib.groups.get("smallBolt") : LibGroup).frames.length <= ctlFrame) {
            throw "Unknown group " + "smallBolt";
        }
        var n4: Int = (ctlRandom == null ? Std.random : ctlRandom)((lib.groups.get("smallBolt") : LibGroup).frames.length);
                bSpr.set(ctlGroup, "smallBolt", n4);
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value6: Null<Float> = 1.5;
        if (value6 == null) {
            value6 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value6, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.beforeHit = (e, a) -> a.setTag(2, e.affects[15].length > 0);
        this.owner.onInvisibilityBreakingAction();
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), a, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null);
        }
        super.executeAffixes();
        this.affixesDone = false;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.4);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
        this.angDir *= -1;
    }
}
