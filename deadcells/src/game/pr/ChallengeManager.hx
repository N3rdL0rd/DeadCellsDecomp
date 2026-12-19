// This file has been completely decompiled.
package pr;

import achievements.EAchievement;
import libs.Process;

class ChallengeManager extends Process implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(pr.ChallengeManager);

    public var lvl: pr.Level;
    public var __uid: Int;

    public function new(lvl: pr.Level) {
        var var6: Int = hxbit.Serializer.SEQ << 24;
        var var9: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var9;
        this.__uid = var6 | var9;
        super(lvl);
        this.lvl = lvl;
    }

    public function onReload(): Void {
        super.init();
        this.onResume();
    }

    public function onResume(): Void {
        if (pr.Game.ME.curLevel != this.lvl) {
            return;
        }
    }

    public function fail(): Void {
        var userUserStats: UserStats = this.lvl.game.user.userStats;
        userUserStats.challengeFailed++;
    }

    public function success(): Void {
        var userUserStats: UserStats = this.lvl.game.user.userStats;
        userUserStats.challengeSucceded++;
        Achievements.setAchievement(EAchievement.EXPLO_FIRST_RIFTCHALLENGE);
        for (id in (cast pr.Level.inlineL41(this.lvl.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            var lvlFrom: pr.Level;
            lvlFrom = this.lvl.from;
            var fromLastHeroCX: Int;
            fromLastHeroCX = this.lvl.from.lastHeroCX;
            var lvlFrom2: pr.Level;
            lvlFrom2 = this.lvl.from;
            var lastHeroCY2: Int;
            lastHeroCY2 = lvlFrom2.lastHeroCY;
            var nid: en.inter.ItemDrop;
            nid = new en.inter.ItemDrop(lvlFrom, fromLastHeroCX, lvlFrom2.lastHeroCY, id.item, false, false);
            nid.init();
            nid.bump((Std.random(2) * 2 - 1) * 0.4, -0.25, true);
        }
        this.lvl.from.closePortal(this.lvl.map);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (pr.Game.ME.curLevel != this.lvl) {
            return;
        }
    }

    public function getCLID(): Int {
        return pr.ChallengeManager.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.lvl);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("lvl");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.isFinal = hxbit.Serializer.isClassFinal(pr.ChallengeManager.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.lvl = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
    }
}
