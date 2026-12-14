package hxd;

class Timer {
    public static var wantedFPS: Float = 60.0;
    public static var maxDeltaTime: Float = 0.5;
    public static var smoothFactor: Float = 0.95;
    public static var lastTimeStamp: Float;  // initializer not recovered
    public static var elapsedTime: Float = 0.0;
    public static var frameCount: Int = 0;
    public static var dt: Float = (1.0 / hxd.Timer.wantedFPS);
    public static var currentDT: Float = (1.0 / hxd.Timer.wantedFPS);

    public static function reset(): Void {
        hxd.Timer.lastTimeStamp = Sys.time();
        var timerWantedFPS: Float = hxd.Timer.wantedFPS;
        hxd.Timer.dt = hxd.Timer.currentDT = 1.0 / timerWantedFPS;
    }

    public static function skip(): Void {
        hxd.Timer.lastTimeStamp = Sys.time();
    }

    public static function fps(): Float {
        return 1.0 / hxd.Timer.currentDT;
    }

    public static function update(): Void {
        hxd.Timer.frameCount++;
        var newTime: Float = Sys.time();
        hxd.Timer.elapsedTime = newTime - hxd.Timer.lastTimeStamp;
        hxd.Timer.lastTimeStamp = newTime;
        if (hxd.Timer.elapsedTime < hxd.Timer.maxDeltaTime) {
            var timerElapsedTime: Float = hxd.Timer.elapsedTime;
            hxd.Timer.currentDT = timerElapsedTime + hxd.Timer.smoothFactor * (hxd.Timer.currentDT - timerElapsedTime);
        } else {
            hxd.Timer.elapsedTime = 1.0 / hxd.Timer.wantedFPS;
        }
        hxd.Timer.dt = hxd.Timer.currentDT;
    }
}
