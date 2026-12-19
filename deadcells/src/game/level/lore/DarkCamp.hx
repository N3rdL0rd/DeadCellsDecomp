// This file has been completely decompiled.
package level.lore;

import level.LevelAudio;
import level.LoreManager;
import level.Room;
import libs.Rand;
import libs.RandList;

class DarkCamp extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(DarkCamp);

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        super.onCustomEvent(id, e);
        var cx: Int;
        if (id == "fx") {
            var var7: Null<Float> = 0.35;
            var var8: Null<Float> = 1.5;
            if (var8 == null) {
                var8 = 0.1;
            }
            if (var7 == null) {
                var7 = 0.35;
            }
            this.get_fx().customMask(7099060, cast(var7, Float), 0.04, cast(var8, Float), cast(var8, Float) * 1.5, null);
            this.get_viewport().shakeS(0.4, 0.6, 5.0);
            var levelLAudio: LevelAudio = this.level.lAudio;
            var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/lore_room_quake.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var hero2: en.Hero = pr.Game.ME.hero;
            var hero3: en.Hero = pr.Game.ME.hero;
            levelLAudio.playEventAt(loadCache2, (hero2.cx + hero2.xr) * 24.0 + 120.0, (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5, null, null, null);
        }
        if (id == "repop") {
            var rseed: Rand = new Rand(this.get_lMap().seed);
            var rlist: RandList = new RandList(rseed.random, cast null);
            rlist.add("Archer", 3);
            rlist.add("WormZombie", 4);
            rlist.add("Zombie", 10);
            var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
            for (pf in this.get_lMap().platforms) {
                if (pf.wid < 6) {
                    continue;
                }
                var var111: Int;
                var111 = pf.left + 1;
                var var117: Int;
                var117 = pf.left + pf.wid - 1 - 1;
                var var122: Float;
                var122 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var122;
                cx = var111 + ((Std.int(var122) & 1073741823) : Int) % ((var117 - var111 + 1) : Int);
                var viewport: Viewport;
                viewport = this.get_viewport();
                var var134: Float;
                var134 = (cx + 0.5) * 24.0;
                var x2: Float;
                x2 = viewport.x;
                var var136: Float;
                var136 = var134 - viewport.x;
                var var138: Float;
                var138 = (var136 < 0.0 ? -var136 : var136);
                var wid2: Int;
                wid2 = viewport.wid;
                var var48: Bool;
                if ((viewport.wid >> 1) + 100 >= var138) {
                    var var149: Float;
                    var149 = (pf.walkY : Int) * 24 - viewport.y;
                    var48 = (var149 < 0.0 ? -var149 : var149) <= ((viewport.hei >> 1) + 100 : Float);
                } else {
                    var48 = false;
                }
                if (var48) {
                    continue;
                }
                mobs.push(en.Mob.create(rlist.draw(null), this.level, cx, pf.walkY, this.get_lMap().mobDmgTier));
            }
            if (mobs.length > 0) {
                var i: Int;
                i = 0;
                var var170: Float;
                var170 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var170;
                var var177: Int;
                var177 = 50 + ((Std.int(var170) & 1073741823) : Int) % 26;
                while (i < var177) {
                    i++;
                    (rseed.arrayPick((cast mobs : Array<Dynamic>)) : en.Mob).addToLoot(LootType.GenericCell);
                }
            }
        }
    }

    public override function getCLID(): Int {
        return DarkCamp.__clid;
    }
}
