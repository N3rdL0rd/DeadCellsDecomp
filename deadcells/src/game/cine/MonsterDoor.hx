// This file has been completely decompiled.
package cine;

class MonsterDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.MonsterDoor) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null), 0, null);
        this.cm.__add(__anon_14955, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().playCustomSequence("openChest", 12, 30, null).stopOnLastFrame(), 0, null);
        this.cm.__add(() -> door.shake(0.2, 0.1, false), 0, null);
        this.cm.__add(__anon_14958, 350, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_lock3.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> door.shake(0.4, 0.2, false), 0, null);
        this.cm.__add(__anon_14961, 350, null);
        this.cm.__add(() -> hero.spr.get_anim().playCustomSequence("openChest", 16, 30, null).stopOnLastFrame(), 0, null);
        this.cm.__add(() -> door.shake(0.4, 0.2, false), 0, null);
        this.cm.__add(__anon_14964, 800, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_14966, 500, null);
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, door, 26.400000000000002, 2.0, null), 0, null);
        this.cm.__add(__anon_14968, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().play("kickChest", null, null), 0, null);
        this.cm.__add(__anon_14970, 600, null);
        this.cm.__add(() -> hero.bump(-hero.dir * 0.1, 0.0, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.footKick(hero), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> door.shake(1.0, 0.5, true), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.bumpDir(-hero.dir, cast 1), 0, null);
        this.cm.__add(__anon_14976, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_14978, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_14955(): Void {
    }

    public static function __anon_14958(): Void {
    }

    public static function __anon_14961(): Void {
    }

    public static function __anon_14964(): Void {
    }

    public static function __anon_14966(): Void {
    }

    public static function __anon_14968(): Void {
    }

    public static function __anon_14970(): Void {
    }

    public static function __anon_14976(): Void {
    }

    public static function __anon_14978(): Void {
    }
}
