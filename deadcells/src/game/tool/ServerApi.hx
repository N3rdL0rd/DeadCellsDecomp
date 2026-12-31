// This file has been completely decompiled.
package tool;

import libs.AsyncHttp;
import libs.GitVersion;
import steam.Api;

class ServerApi {
    public static var HOST: String = "https://dead-cells.com";
    public static var SECRET: String = "5V8u6eLUxWBgaljwVZ9rWNmCZ05X8wXh";

    public static function getPlatform(): tool.UserPlatform {
        return tool.UserPlatform.Steam;
    }

    public static var pfId: String = null;
    public static var pfName: String = null;

    public static function getPfUser(onResult: ((String, String) -> Void)): Void {
#if deadcells_no_steam
        // No auth ticket without Steam, and no callback would ever fire.
        onResult(null, null);
        return;
#end
        if (tool.ServerApi.pfId != null) {
            onResult(tool.ServerApi.pfId, tool.ServerApi.pfName);
            return;
        }
        var ticket: { var toHex(default, never): (Void -> String); } = null;
        ticket = Api.getAuthTicket(function(b: Bool): Void {
            if (b) {
                var toHex2: String = ticket.toHex();
                tool.ServerApi.pfId = toHex2;
                var name: String = Api.getUser().get_name();
                tool.ServerApi.pfName = name;
                onResult(toHex2, name);
            } else {
                onResult(null, null);
            }
        });
    }

    public static function request(url: String, params: haxe.ds.StringMap<String>, userRequired: Null<Bool>, onData: ((tool.Result) -> Void)): Void {
        if (url.charCodeAt(0) != 47) {
            throw "Invalid URL";
        }
        if (!(Main.ME != null && Main.ME.options != null && Main.ME.options.uniqId != null)) {
            haxe.Timer.delay(() -> onData(tool.Result.Error("Missing uniqId")), 1);
            return;
        }
        var h = new AsyncHttp(tool.ServerApi.HOST + url);
            h.setTimeout(20.0);
            h.setIdleTimeout(10.0);
            h.setParameter("platform", Std.string(Type.enumIndex(tool.ServerApi.getPlatform())));
            h.setParameter("debug", "0");
            h.setParameter("version", GitVersion.HASH + ":" + GitVersion.BUILD_DATE);
            h.setParameter("uniqId", Main.ME.options.uniqId);
            if (params != null) {
                var k: { function hasNext(): Bool; function next(): String; };
                k = params.keys();
                while (k.hasNext()) {
                    var k2: String;
                    k2 = k.next();
                    if (k2 == "key_payload") {
                        continue;
                    }
                    var req: AsyncHttp = h;
                    req.setParameter(k2, params.get(k2));
                }
            }
        h.onData = function(b: haxe.io.Bytes) {
        var d: Dynamic = null;
        try {
            d = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(b.toString())).doParse());
        } catch (doParse2:Dynamic) {
        }
        if (d == null) {
            onData(tool.Result.Error("Invalid JSON"));
        } else {
            if ((d : Dynamic).error != null) {
                onData(tool.Result.Error(Std.string((d : Dynamic).error)));
            } else {
                onData(tool.Result.Data(d));
            }
        }
    };
        h.onError = (e) -> onData(tool.Result.Error(Std.string(e)));
        if (userRequired == false) {
            h.setParameter("uname", "");
            h.setParameter("pfId", "");
            h.request(true);
        } else {
            tool.ServerApi.getPfUser(function(pfId: String, name: String): Void {
                if (pfId == null && cast(userRequired, Bool)) {
                    haxe.Timer.delay(() -> onData(tool.Result.Error("Unable to retrieve userId")), 1);
                    return;
                }
                if (pfId == null) {
                    h.setParameter("uname", "");
                    h.setParameter("pfId", "");
                } else {
                    h.setParameter("uname", name);
                    h.setParameter("pfId", pfId);
                    if (params != null && params.exists("key_payload")) {
                        var payload: String;
                        payload = params.get("key_payload") + ":" + pfId;
                        var hash: String;
                        hash = sys.ssl.Digest.make(haxe.io.Bytes.ofString(payload, null), cast "SHA256").toHex();
                        h.setParameter("key", hash);
                    }
                }
                h.request(true);
            });
        }
    }

    public static function canSaveScore(): Bool {
#if (deadcells_no_steam || deadcells_no_scores || deadcells_debug_console || deadcells_debug_options)
        return false;
#else
        return true;
#end
    }

    public static function getPlatformName(): String {
        return "Steam";
    }

    public static function getDailySeed(onData: ((tool.Result) -> Void)): Void {
        var userRequired: Bool = tool.ServerApi.canSaveScore();
        tool.ServerApi.request("/daily/seed", null, userRequired, onData);
    }

    public static function getNews(onData: ((tool.Result) -> Void)): Void {
        tool.ServerApi.request("/lastNews", null, false, onData);
    }

    public static function saveScore(daily: { var date: String; var index: Int; var runId: String; var seed: Int; var user: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var validVersion: Bool; }, score: Int, hasBug: Bool, time_s: Int, state: Int, onData: ((tool.Result) -> Void)): Void {
#if (deadcells_no_scores || deadcells_debug_console || deadcells_debug_options)
        haxe.Timer.delay(() -> onData(tool.Result.Error("Score submission is disabled")), 1);
        return;
#end
        var cdbHash: String = Cdb.getCdbHashAtRuntime();
        if (hasBug) {
            state = state | 16;
        }
        var payload: String = GitVersion.HASH + ":" + cdbHash + ":" + tool.ServerApi.SECRET + ":" + score + ":" + time_s + ":" + state;
        var stringMap: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        stringMap.set("seed", Std.string(daily.seed));
        stringMap.set("date", daily.date);
        stringMap.set("runId", daily.runId);
        stringMap.set("time", Std.string(time_s));
        stringMap.set("state", Std.string(state));
        stringMap.set("score", Std.string(score));
        stringMap.set("key_payload", payload);
        tool.ServerApi.request("/daily/save", stringMap, true, onData);
    }

    public static function getLeaderboard(rewindDays: Int, onData: ((tool.Result) -> Void)): Void {
        var stringMap: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        stringMap.set("rewindDays", Std.string(rewindDays));
        tool.ServerApi.request("/daily/leaderboard", stringMap, null, onData);
    }

    public static var SUPPORTED_STREAM_SERVICES: String = ["twitch"].join(",");

    public static function getStreamToken(onData: ((tool.Result) -> Void)): Void {
#if deadcells_no_twitch
        haxe.Timer.delay(() -> onData(tool.Result.Error("Twitch is disabled")), 1);
        return;
#end
        tool.ServerApi.request("/streamer/token?services=" + tool.ServerApi.SUPPORTED_STREAM_SERVICES, null, true, onData);
    }

    public static function getStreamStatus(onData: ((tool.Result) -> Void)): Void {
#if deadcells_no_twitch
        haxe.Timer.delay(() -> onData(tool.Result.Error("Twitch is disabled")), 1);
        return;
#end
        tool.ServerApi.request("/streamer/status?services=" + tool.ServerApi.SUPPORTED_STREAM_SERVICES, null, true, onData);
    }

    public static function sendStats(u: User, runStats: { var bossRune: Int; var endKind: String; var forge: Array<Float>; var hasMods: Bool; var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>; var isCustom: Bool; var meta: Array<String>; var runNum: Int; }): Void {
#if (deadcells_no_telemetry || deadcells_debug_console || deadcells_debug_options)
        return;
#end
        var stringMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (m in u.userStats.monsters) {
            stringMap.set(m.id, { killed: m.killed, killedBy: m.killedBy, elites: m.elites });
        }
        var stringMap2: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (b in u.userStats.biomes) {
            stringMap2.set(b.id, { reached: b.reached });
        }
        var stats: { var biomes: haxe.Constraints.IMap<Dynamic, Dynamic>; var monsters: haxe.Constraints.IMap<Dynamic, Dynamic>; } = { monsters: stringMap, biomes: stringMap2 };
        for (f in Reflect.fields(u.userStats)) {
            if (f != "" && f.charCodeAt(0) != 95 && !Reflect.hasField(stats, f)) {
                Reflect.setField(stats, f, Reflect.field(u.userStats, f));
            }
        }
        var uUserId: Int = u.userId;
        var stringMap3: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (e in u.itemMeta.itemProgress) {
            stringMap3.set(e.itemId, { unlocked: e.unlocked, lvl: 0 });
        }
        var obj: { var meta: haxe.Constraints.IMap<Dynamic, Dynamic>; var stats: { var biomes: haxe.Constraints.IMap<Dynamic, Dynamic>; var monsters: haxe.Constraints.IMap<Dynamic, Dynamic>; }; var userId: Int; var version: { var date: String; var git: String; }; } = { userId: uUserId, version: { git: GitVersion.HASH, date: GitVersion.BUILD_DATE }, stats: stats, meta: stringMap3 };
        var json: String = haxe.format.JsonPrinter.print(obj, null, null);
        var params: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        params.set("data", haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(json, null)));
        if (runStats != null) {
            Sys.println(haxe.format.JsonPrinter.print(runStats, null, "\t"));
            params.set("runStats", haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(haxe.format.JsonPrinter.print(runStats, null, null), null)));
        }
        tool.ServerApi.request("/stats/collect", params, false, (d) -> {});
    }
}
