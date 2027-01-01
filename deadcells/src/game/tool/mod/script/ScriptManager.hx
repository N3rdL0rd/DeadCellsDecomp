// This file has been completely decompiled.
package tool.mod.script;

import level.struct.ModedLevel;

class ScriptManager {
    public static var instance(get, never): tool.mod.script.ScriptManager;
    public static function get_instance(): tool.mod.script.ScriptManager {
        if (tool.mod.script.ScriptManager.privateInstance == null) {
            tool.mod.script.ScriptManager.privateInstance = new tool.mod.script.ScriptManager();
        }
        return tool.mod.script.ScriptManager.privateInstance;
    }

    public var struct: tool.mod.script.StructInterpreter;

    public function new() {
        this.reset();
    }

    public static var privateInstance: tool.mod.script.ScriptManager;

    public function reset(): Void {
        this.struct = new tool.mod.script.StructInterpreter();
        this.releaseLevelStruct();
        ModedLevel.nextLevel = "";
    }

    public function loadScripts(_path: String): Void {
        this.struct.loadScripts(_path + "/Struct");
    }

    public function doesOverrideStructure(): Bool {
        if (this.struct != null) {
            return this.struct.active;
        }
        return false;
    }

    public function loadLevel(_levelId: String): Void {
        if (this.struct != null && this.struct.active) {
            if (_levelId == "ModedLevel") {
                this.struct.loadLevel(_levelId);
            } else {
                this.struct.reset();
            }
        }
    }

    public function getCustomLevelInfo(_levelInfo: Data.Level): Data.Level {
        if (this.struct != null && this.struct.active && (_levelInfo == null || _levelInfo != null && _levelInfo.id == Data.LevelKind.ModedLevel)) {
            return this.struct.getCustomLevelInfo(_levelInfo);
        }
        return _levelInfo;
    }

    public function doesAllowInfamousMobScaling(): Bool {
        if (this.doesOverrideStructure()) {
            return this.struct.doesAllowInfamousMobScaling();
        }
        return true;
    }

    public function getMobTier(_diff: Int): Int {
        return this.struct.getMobTier(_diff);
    }

    public function initLevelStruct(_levelStruct: level.LevelStruct): Void {
        tool.mod.script.Struct.p_Init(_levelStruct);
        tool.mod.script.SeededRandom.p_seededRandom = _levelStruct.rng;
    }

    public function releaseLevelStruct(): Void {
        tool.mod.script.Struct.p_Release();
    }
}
