// This file has been completely decompiled.
package tool;

typedef TimedId = {
    var id: String;
    var t: Float;
}

typedef BestRunTime = {
    var bc: Int;
    var t: Float;
}

class SpeedrunData implements hxbit.Serializable {
    @:s public var bestAnchoredTimePerLevel: Array<TimedId>;
    @:s public var bestTimePerLevel: Array<TimedId>;
    @:s public var runTimePerLevel: Array<TimedId>;
    @:s public var anchoredRunLevelDelta: Array<TimedId>;
    @:s public var runLevelDelta: Array<TimedId>;
    @:s public var bestRunTime: Array<BestRunTime>;
    @:s public var previousLevelTime: Float;

    public function new() {
        this.reset();
    }

    public function newGame(newSubModeGame: Bool = false): Void {
        if (!newSubModeGame) {
            this.saveBestRunTime();
        }
        this.anchoredRunLevelDelta = null;
        this.anchoredRunLevelDelta = ([] : Array<TimedId>);
        this.runLevelDelta = null;
        this.runLevelDelta = ([] : Array<TimedId>);
        this.runTimePerLevel = null;
        this.runTimePerLevel = ([] : Array<TimedId>);
        this.previousLevelTime = 0.0;
    }

    public function reset(): Void {
        this.bestAnchoredTimePerLevel = ([] : Array<TimedId>);
        this.bestTimePerLevel = ([] : Array<TimedId>);
        this.anchoredRunLevelDelta = ([] : Array<TimedId>);
        this.runLevelDelta = ([] : Array<TimedId>);
        this.bestRunTime = ([] : Array<BestRunTime>);
        this.runTimePerLevel = ([] : Array<TimedId>);
        this.previousLevelTime = 0.0;
    }

    public function saveBestRunTime(): Void {
        var lT: Float;
        if (pr.Game.ME.user == null) {
            return;
        }
        for (l in this.bestRunTime) {
            if (l != null && pr.Game.ME.user.br_numActivated() == l.bc) {
                lT = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS;
                }
                return;
            }
        }
        this.bestRunTime.push({ bc: pr.Game.ME.user.br_numActivated(), t: pr.Game.ME.data.gameTimeS });
    }

    public function onLevelSaveGameTime(id: String): Void {
        if (pr.Game.ME != null && pr.Game.ME.data != null) {
            this.saveBestTimePerLevel(id);
            this.saveAnchoredLevelGameTime(id);
            return;
        }
    }

    public function saveBestTimePerLevel(id: String): Void {
        this.saveTimePerLevel(id);
        for (l in this.bestTimePerLevel) {
            if (id == l.id) {
                this.saveLevelDelta(id, pr.Game.ME.data.gameTimeS - this.previousLevelTime - l.t);
                var lT: Float = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS - this.previousLevelTime;
                }
                this.previousLevelTime = pr.Game.ME.data.gameTimeS;
                return;
            }
        }
        this.saveLevelDelta(id, 0.0);
        this.bestTimePerLevel.push({ id: id, t: pr.Game.ME.data.gameTimeS - this.previousLevelTime });
        this.previousLevelTime = pr.Game.ME.data.gameTimeS;
    }

    public function saveTimePerLevel(id: String): Void {
        for (l in this.runTimePerLevel) {
            if (id == l.id) {
                var lT: Float = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS - this.previousLevelTime;
                }
                return;
            }
        }
        this.runTimePerLevel.push({ id: id, t: pr.Game.ME.data.gameTimeS - this.previousLevelTime });
    }

    public function saveAnchoredLevelGameTime(id: String): Void {
        for (l in this.bestAnchoredTimePerLevel) {
            if (id == l.id) {
                this.saveAnchoredDelta(id, pr.Game.ME.data.gameTimeS - l.t);
                var lT: Float = l.t;
                if (pr.Game.ME.data.gameTimeS < lT) {
                    l.t = pr.Game.ME.data.gameTimeS;
                }
                return;
            }
        }
        this.saveAnchoredDelta(id, 0.0);
        this.bestAnchoredTimePerLevel.push({ id: id, t: pr.Game.ME.data.gameTimeS });
    }

    public function saveAnchoredDelta(id: String, delta: Float): Void {
        for (l in this.anchoredRunLevelDelta) {
            if (id == l.id) {
                l.t = delta;
                return;
            }
        }
        this.anchoredRunLevelDelta.push({ id: id, t: delta });
    }

    public function saveLevelDelta(id: String, delta: Float): Void {
        for (l in this.runLevelDelta) {
            if (id == l.id) {
                l.t = delta;
                return;
            }
        }
        this.runLevelDelta.push({ id: id, t: delta });
    }

    public function getLevelBestTime(id: String): Null<Float> {
        for (l in this.bestTimePerLevel) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getAnchoredLevelBestTime(id: String): Null<Float> {
        for (l in this.bestAnchoredTimePerLevel) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getAnchoredLevelDelta(id: String): Null<Float> {
        for (l in this.anchoredRunLevelDelta) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getLevelDelta(id: String): Null<Float> {
        for (l in this.runLevelDelta) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }

    public function getBestRunTime(bc: Int): Null<Float> {
        for (l in this.bestRunTime) {
            if (bc == l.bc) {
                return l.t;
            }
        }
        return null;
    }

    public function getRunSumOfBest(): Float {
        var sum: Float = 0.0;
        if (pr.Game.ME != null && pr.Game.ME.data != null) {
            var list: Array<TimedId> = ([] : Array<TimedId>);
            for (item in pr.Game.ME.data.gameTimePerLevel) {
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
                var byId: haxe.ds.StringMap<Dynamic>;
                byId = dataLevel.byId;
                if ((cast dataLevel.byId.get(item.id) : Data.Level).group == Data.Level_group.MainLevels) {
                    list.push(item);
                }
            }
            for (l in list) {
                var v: Null<Float> = this.getLevelBestTime(l.id);
                if (v != null) {
                    sum += cast(v, Float);
                }
            }
        }
        return sum;
    }

    public function getLevelTime(id: String): Null<Float> {
        for (l in this.runTimePerLevel) {
            if (id == l.id) {
                return l.t;
            }
        }
        return null;
    }
}
