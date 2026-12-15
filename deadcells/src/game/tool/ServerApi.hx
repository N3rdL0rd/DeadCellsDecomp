// This file has been completely decompiled.
package tool;

import libs.AsyncHttp;
import libs.GitVersion;
import steam.Api;

enum __ClosureCtx_21484 {
    Ctx(arg0: ((String, String) -> Void), arg1: Array<Dynamic>);
}

enum __ClosureCtx_21489 {
    Ctx(arg0: haxe.ds.StringMap<Dynamic>, arg1: Null<Bool>, arg2: ((tool.Result) -> Void), arg3: AsyncHttp);
}

class ServerApi {
    public static var HOST: String = "https://dead-cells.com";
    public static var SECRET: String = "5V8u6eLUxWBgaljwVZ9rWNmCZ05X8wXh";
    public static var pfId: String = null;
    public static var pfName: String = null;
    public static var SUPPORTED_STREAM_SERVICES: String = ["twitch"].join(",");

    public static function sendStats(u: User, runStats: { var bossRune: Int; var endKind: String; var forge: Array<Float>; var hasMods: Bool; var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>; var isCustom: Bool; var meta: Array<Dynamic>; var runNum: Int; }): Void {
        var stringMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (m in u.userStats.monsters) {
            stringMap.set(m.id, { killed: m.killed, killedBy: m.killedBy, elites: m.elites });
        }
        var stringMap2: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (b in u.userStats.biomes) {
            stringMap2.set(b.id, { reached: b.reached });
        }
        var stats: { var biomes: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; }; var monsters: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; }; } = { monsters: stringMap, biomes: stringMap2 };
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
        var obj: { var meta: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; }; var stats: { var biomes: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; }; var monsters: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; }; }; var userId: Int; var version: { var date: String; var git: String; }; } = { userId: uUserId, version: { git: GitVersion.HASH, date: GitVersion.BUILD_DATE }, stats: stats, meta: stringMap3 };
        var json: String = haxe.format.JsonPrinter.print(obj, null, null);
        var params: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        params.set("data", haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(json, null)));
        if (runStats != null) {
            Sys.println(haxe.format.JsonPrinter.print(runStats, null, "\t"));
            params.set("runStats", haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(haxe.format.JsonPrinter.print(runStats, null, null), null)));
        }
        tool.ServerApi.request("/stats/collect", params, false, __anon_35075);
    }

    public static function getStreamStatus(onData: ((tool.Result) -> Void)): Void {
        tool.ServerApi.request("/streamer/status?services=" + tool.ServerApi.SUPPORTED_STREAM_SERVICES, null, true, onData);
    }

    public static function getStreamToken(onData: ((tool.Result) -> Void)): Void {
        tool.ServerApi.request("/streamer/token?services=" + tool.ServerApi.SUPPORTED_STREAM_SERVICES, null, true, onData);
    }

    public static function getLeaderboard(rewindDays: Int, onData: ((tool.Result) -> Void)): Void {
        var stringMap: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        stringMap.set("rewindDays", Std.string(rewindDays));
        tool.ServerApi.request("/daily/leaderboard", stringMap, null, onData);
    }

    public static function saveScore(daily: { var date: String; var index: Int; var runId: String; var seed: Int; var user: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var validVersion: Bool; }, score: Int, hasBug: Bool, time_s: Int, state: Int, onData: ((tool.Result) -> Void)): Void {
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

    public static function getNews(onData: ((tool.Result) -> Void)): Void {
        tool.ServerApi.request("/lastNews", null, false, onData);
    }

    public static function getDailySeed(onData: ((tool.Result) -> Void)): Void {
        var userRequired: Bool = tool.ServerApi.canSaveScore();
        tool.ServerApi.request("/daily/seed", null, userRequired, onData);
    }

    public static function getPlatformName(): String {
        return "Steam";
    }

    public static function canSaveScore(): Bool {
        return true;
    }

    public static function request(url: String, params: haxe.ds.StringMap<String>, userRequired: Null<Bool>, onData: ((tool.Result) -> Void)): Void {
        var h: AsyncHttp;
        var k: { function hasNext(): Bool; function next(): String; };
        var k1: String;
        if (url.charCodeAt(0) != 47) {
            throw "Invalid URL";
        }
        if (Main.ME != null && Main.ME.options != null && Main.ME.options.uniqId != null) {
            h = new AsyncHttp(tool.ServerApi.HOST + url);
            h.setTimeout(20.0);
            h.setIdleTimeout(10.0);
            h.setParameter("platform", Std.string(Type.enumIndex(tool.ServerApi.getPlatform())));
            h.setParameter("debug", "0");
            h.setParameter("version", GitVersion.HASH + ":" + GitVersion.BUILD_DATE);
            h.setParameter("uniqId", Main.ME.options.uniqId);
            if (params != null) {
                k = params.keys();
                while (k.hasNext()) {
                    k1 = k.next();
                    if (k1 == "key_payload") {
                        continue;
                    }
                    h.setParameter(k1, params.get(k1));
                }
            }
        } else {
            haxe.Timer.delay(() -> onData(tool.Result.Error("Missing uniqId")), 1);
            return;
        }
        h.onData = function(b: haxe.io.Bytes) {
        var d: Dynamic = null;
        try {
            var doParse2: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(b.toString())).doParse());
            d = doParse2;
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
            tool.ServerApi.getPfUser((__lam0: String, __lam1: String) -> __anon_35073(__ClosureCtx_21489.Ctx(params, userRequired, onData, h), __lam0, __lam1));
        }
    }

    public static function getPfUser(onResult: ((String, String) -> Void)): Void {
        if (tool.ServerApi.pfId != null) {
            onResult(tool.ServerApi.pfId, tool.ServerApi.pfName);
            return;
        }
        var ticket: Array<{ var toHex(default, never): (Void -> String); }> = [null];
        var authTicket: { var toHex(default, never): (Void -> String); } = Api.getAuthTicket((__lam0: Bool) -> __anon_35069(__ClosureCtx_21484.Ctx(onResult, ticket), __lam0));
        ticket[0] = authTicket;
    }

    public static function getPlatform(): tool.UserPlatform {
        return tool.UserPlatform.Steam;
    }

    public static function __anon_35069(onResult: __ClosureCtx_21484, ticket: Bool): Void {
        if (ticket) {
            var toHex2: String = (switch (onResult) { case __ClosureCtx_21484.Ctx(_, __param): __param; })[0].toHex();
            tool.ServerApi.pfId = toHex2;
            var name: String = Api.getUser().get_name();
            tool.ServerApi.pfName = name;
            (switch (onResult) { case __ClosureCtx_21484.Ctx(__param, _): __param; })(toHex2, name);
        } else {
            (switch (onResult) { case __ClosureCtx_21484.Ctx(__param, _): __param; })(null, null);
        }
    }

    public static function __anon_35073(params: __ClosureCtx_21489, userRequired: String, onData: String): Void {
        var payload: String;
        var hash: String;
        if (userRequired == null && cast((switch (params) { case __ClosureCtx_21489.Ctx(_, __param, _, _): __param; }), Bool)) {
            haxe.Timer.delay(() -> (switch (params) { case __ClosureCtx_21489.Ctx(_, _, __param, _): __param; })(tool.Result.Error("Unable to retrieve userId")), 1);
            return;
        }
        if (userRequired == null) {
            (switch (params) { case __ClosureCtx_21489.Ctx(_, _, _, __param): __param; }).setParameter("uname", "");
            (switch (params) { case __ClosureCtx_21489.Ctx(_, _, _, __param): __param; }).setParameter("pfId", "");
        } else {
            (switch (params) { case __ClosureCtx_21489.Ctx(_, _, _, __param): __param; }).setParameter("uname", onData);
            (switch (params) { case __ClosureCtx_21489.Ctx(_, _, _, __param): __param; }).setParameter("pfId", userRequired);
            if ((switch (params) { case __ClosureCtx_21489.Ctx(__param, _, _, _): __param; }) != null && (switch (params) { case __ClosureCtx_21489.Ctx(__param, _, _, _): __param; }).exists("key_payload")) {
                payload = (switch (params) { case __ClosureCtx_21489.Ctx(__param, _, _, _): __param; }).get("key_payload") + ":" + userRequired;
                hash = sys.ssl.Digest.make(haxe.io.Bytes.ofString(payload, null), cast "SHA256").toHex();
                (switch (params) { case __ClosureCtx_21489.Ctx(_, _, _, __param): __param; }).setParameter("key", hash);
            }
        }
        (switch (params) { case __ClosureCtx_21489.Ctx(_, _, _, __param): __param; }).request(true);
    }

    public static function __anon_35075(d: tool.Result): Void {
    }
}
