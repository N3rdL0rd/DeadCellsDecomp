// This file has been completely decompiled.
package tool.weap;

import en.bu.MiniGrenade;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Weapon;
import en.Active;

class IceShards extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var n: Null<Int> = super.get_curSkillInf().props.count;
        var i = 0;
        var rpN = n;
        while (i < rpN) {
            var i = i++;
            var owner4: Entity = this.owner;
            var createFromHero: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 0, null);
            var item6: tool.InventItem = this.item;
            var curSkillInf: Data.Weapon_strikeChain = super.get_curSkillInf();
            var props2: Data.Weapon_strikeChain_props = curSkillInf.props;
            var value: Null<Float> = cast(props2.speed, Float) * (0.8 + 0.4 * i / (cast(n, Int) - 1));
            var curSkillInf2: Data.Weapon_strikeChain = super.get_curSkillInf();
            var props3: Data.Weapon_strikeChain_props = curSkillInf2.props;
            var value2: Null<Float> = cast(props3.range, Float) * i / (cast(n, Int) - 1);
            if (value2 == null) {
                value2 = 0.3;
            }
            if (value == null) {
                value = 1.0;
            }
            var b: MiniGrenade = new MiniGrenade(owner4, createFromHero, item6, value, value2);
            b.init();
            b.shootFromWeapon(this);
            b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
            var value3: Null<Float> = cast 2;
            if (value3 == null) {
                value3 = 1.0;
            }
            b.removeAllLights(true);
            var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
            b.createLight(cast(c, Int), 1.2 * cast(value3, Float), 5.0 * rand, 0.35);
            var curSkillInf3: Data.Weapon_strikeChain = super.get_curSkillInf();
            var props4: Data.Weapon_strikeChain_props = curSkillInf3.props;
            var value5: Float = cast(props4.duration, Float) * i / (cast(n, Int) - 1);
            b.bulletDelayF = (value5 <= 0.0 ? 0.0 : 60.0 * value5);
            b.canHit = function(e: Entity): Bool {
        if (!b.destroyed && e.canBeHitBy(b)) {
            return !e.cd.has("iceGrenLock");
        }
        return false;
    };
            b.onExplode = () -> {
        var e: tool.Team.TeamIterator;
        var itemData: Data.Item;
        if (this.destroyed) {
            return;
        }
        var item3: tool.InventItem = this.item;
        var kindId: String;
        var r: Float = cast(item3.getItemData().props.distance, Float) * 24.0;
        this.playHitSfx(null, null);
        var fx2: Fx = this.owner._level.fx;
        fx2.smallIceGrenade((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, r, 9944774, 0.4);
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag21: Bool;
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(b)) {
                var rpDist: Float;
                if (e == null) {
                    rpDist = 99999.0;
                } else {
                    var rpX = (b.cx + b.xr) * 24.0;
                    var rpY = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                    var rpEX = (e.cx + e.xr) * 24.0;
                    var rpEY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    rpDist = Math.sqrt((rpX - rpEX) * (rpX - rpEX) + (rpY - rpEY) * (rpY - rpEY));
                }
                flag21 = rpDist <= r + e.radius;
            } else {
                flag21 = false;
            }
            var tr0_var361_2: Bool;
            if (flag21) {
                var this2: tool.weap.IceShards = this;
                var owner2: en.Hero = this2.owner;
                var levelMap: LevelMap = owner2._level.map;
                var e1Cx3: Int = e.cx;
                var e1Cy3: Int = e.cy;
                var flag22: Bool = e1Cx3 >= 0
                    && e1Cx3 < levelMap.wid
                    && e1Cy3 >= 0
                    && e1Cy3 < levelMap.hei ? levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0 : true;
                if (!flag22) {
                    tr0_var361_2 = b.sightCheck(e);
                } else {
                    tr0_var361_2 = true;
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var this3: tool.weap.IceShards = this;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this3, null);
                a.setTag(2, e.affects[94].length > 0 || e.cd.has("inWater"));
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    e.cd.setS("iceGrenLock", 0.2, false);
                    var this4: tool.weap.IceShards = this;
                    var item4: tool.InventItem = this4.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        kindId = item4.getKindId();
                        var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                        item4._itemData = byId2.get(kindId);
                    }
                    itemData = item4._itemData;
                    var propsDuration: Null<Float> = itemData.props.duration;
                    var this5: tool.weap.IceShards = this;
                    var item5: tool.InventItem = this5.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        kindId = item5.getKindId();
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item5._itemData = byId3.get(kindId);
                    }
                    e.setAffectS(133, cast(propsDuration, Float), item5._itemData.props.count, null);
                }
            }
        }
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + 2, 92, 4.0, 0.0);
        return;
    };
            if (this.item.hasAffix("Bouncy")) {
                b.maxBounces = cast(Data.affix.byId.get("Bouncy").props.count, Int);
            }
            var fx3: Fx = this.owner._level.fx;
            fx3.shoot(super.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor());
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}
