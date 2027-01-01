// This file has been completely decompiled.
package tool;

import libs.Process;
import libs.misc.Tweenie;
import ui.FlowBox;
import ui.Text;
import ui.UIBox;

class TwitchVote implements hxbit.Serializable {
    public static var uniqIDGlobal: Int = 0;

    @:s public var uniqID: Int;
    @:s public var dt: Float;
    @:s public var destroyed: Bool = false;
    public var tw: Tweenie;
    @:s public var cd: tool.Cooldown;
    @:s public var desc: String;
    @:s public var votes: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>;
    @:s public var userVotes: haxe.ds.StringMap<Bool>;
    @:s public var userDisplayNames: haxe.ds.StringMap<String>;
    @:s public var firstVoter: String;
    @:s public var visible: Bool;
    @:s public var wasSuspended: Bool;
    @:s public var oneVotePerUser(default, set): Bool;
    @:s public var keepOnNextLevel: Bool = false;
    @:s public var longVoteLabels: Bool = false;
    @:s public var onlyChoiceCmd: Bool = false;
    @:s public var showPct: Bool = false;
    @:s public var blinkOnVote: Bool = true;
    @:s public var locksTwitchDoor: Bool = true;
    public var window: FlowBox;
    public var descFlow: h2d.Flow;
    public var voteFlow: h2d.Flow;
    public var timeFlow: h2d.Flow;
    public var blinkFx: h2d.Bitmap;
    public var descText: Text;
    public var timeText: Text;
    public var voteTexts: Array<Text>;
    @:s public var isClosing: Bool;
    public var lastDebug: Bool = false;
    public var oldTime: Float;

    public function new() {
        this.uniqID = tool.TwitchVote.uniqIDGlobal++;
        this.visible = true;
        pr.Game.ME.twitchVotes.push(this);
        this.cd = new tool.Cooldown(60.0, null);
        this.set_oneVotePerUser(true);
        this.userVotes = new haxe.ds.StringMap<Bool>();
        this.wasSuspended = false;
        this.isClosing = false;
        this.votes = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        this.setExpireS(99999.0);
        this.setForcedInitS(15.0);
        this.init();
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function set_oneVotePerUser(v: Bool): Bool {
        this.oneVotePerUser = v;
        if (this.window != null) {
        }
        return v;
    }

    public function set_keepDisplayNames(v: Bool): Bool {
        if (v && this.userDisplayNames == null) {
            this.userDisplayNames = new haxe.ds.StringMap<String>();
        } else {
            if (!v) {
                this.userDisplayNames = null;
            }
        }
        return v;
    }

    public function send(msg: String): Void {
        if (pr.Game.ME.data.twitchNewVoteSystem) {
            return;
        }
        var twitch: tool.TwitchIrc = pr.Game.ME.twitch;
        var mainChannel: String = (twitch.mainChannel == null ? "__main" : twitch.mainChannel);
        twitch.sendMessage(mainChannel, "/me ---- " + msg);
    }

    public function sendChoices(): Void {
        if (pr.Game.ME.data.twitchNewVoteSystem) {
            return;
        }
        if (this.longVoteLabels && !this.onlyChoiceCmd) {
            for (v in this.votes) {
                if (v.aliasOf == null) {
                    var twitch2: tool.TwitchIrc;
                    twitch2 = pr.Game.ME.twitch;
                    var mainChannel: String = (twitch2.mainChannel == null ? "__main" : twitch2.mainChannel);
                    twitch2.sendMessage(mainChannel, '/me ---- ${v.cmdId} => ${v.label}');
                }
            }
        } else {
            var list: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
            for (vote in this.votes) {
                if (vote.aliasOf == null) {
                    list.push(vote);
                }
            }
            var list2: Array<String> = ([] : Array<String>);
            for (item in list) {
                list2.push(item.cmdId);
            }
            var options: String = "[ " + list2.join(" - ") + " ]";
            var twitch3: tool.TwitchIrc = pr.Game.ME.twitch;
            var mainChannel2: String = (twitch3.mainChannel == null ? "__main" : twitch3.mainChannel);
            twitch3.sendMessage(mainChannel2, "/me ---- " + options);
        }
    }

    public function makeJsonObject(): { var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; } {
        var uniqID2: Int = this.uniqID;
        var str: String = this.desc + "";
        var list: Array<{ var id: String; var label: String; }> = ([] : Array<{ var id: String; var label: String; }>);
        var list2: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        for (vote in this.votes) {
            if (vote.aliasOf == null) {
                list2.push(vote);
            }
        }
        for (v in list2) {
            list.push({ id: v.cmdId, label: v.label + "" });
        }
        var voteObject: { var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; } = { id: uniqID2, title: str, votes: (cast list), destroyed: this.destroyed, suspended: this.isSuspended(), oncePerUser: this.oneVotePerUser };
        return voteObject;
    }

    public function addVoteOption(cmdId: String, label: String, value: Dynamic): Void {
        this.votes.push({ cmdId: cmdId, count: 0, label: label, aliasOf: null, value: value });
        this.onResize();
    }

    public function addAlias(alias: String, of: String): Void {
        if (this.getVoteObject(of) == null) {
            ui.Console.ME.logError("Invalid vote alias " + alias);
        }
        this.votes.push({ cmdId: alias, count: 0, label: null, aliasOf: of, value: null });
    }

    public function setForcedInitS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("forcedInit", t * this.cd.baseFps, false);
    }

    public function setExpireS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("voteRunning", t * this.cd.baseFps, false);
    }

    public function initGfx(): Void {
        this.voteTexts = ([] : Array<Text>);
        if (this.window != null) {
            this.disposeGfx();
        }
        this.tw = new Tweenie(60.0);
        var spacing: Int = Std.int(this.get_pixelScale() * 15.0);
        this.window = FlowBox.createBoxValidationWithBiomeParam(pr.Game.ME.voteWinMan.root, cast 8, cast 6);
        this.window.set_isVertical(false);
        this.window.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.window.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var left: h2d.Flow = new h2d.Flow(this.window);
        left.set_isVertical(true);
        left.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.descFlow = new h2d.Flow(left);
        this.descFlow.set_isVertical(true);
        this.window.addSpacing(spacing * 2);
        this.voteFlow = new h2d.Flow(this.window);
        this.window.addSpacing(spacing * 2);
        this.timeFlow = new h2d.Flow(this.window);
        this.window.set_visible(!this.isSuspended());
        this.blinkFx = new h2d.Bitmap(h2d.Tile.fromColor(16773802, 1, 1, 0.33, null), this.window);
        this.blinkFx.blendMode = h2d.BlendMode.Add;
        this.blinkFx.alpha = 0.0;
        this.blinkFx.set_visible(this.blinkOnVote);
        this.window.getProperties(this.blinkFx).set_isAbsolute(true);
        this.window.onBeforeReflow = () -> {
        var n: Int = Std.int(this.get_pixelScale() * 2.0);
        left.set_verticalSpacing(n);
        this.timeFlow.set_minWidth(Std.int(this.get_pixelScale() * 30.0));
        this.descFlow.reflow();
        this.timeFlow.reflow();
        left.reflow();
        this.voteFlow.reflow();
        return;
    };
        this.window.onAfterReflow = function() {
        var arg0BlinkFx: h2d.Bitmap = this.blinkFx;
        var windowBox: UIBox = this.window.box;
        var wid: Int = windowBox.wid;
        var n2: Int = Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2;
        var scaleX: Int = Std.int(windowBox.get_pixelScale() * (wid + n2));
        arg0BlinkFx.scaleX = scaleX;
        var arg0BlinkFx2: h2d.Bitmap = this.blinkFx;
        var windowBox2: UIBox = this.window.box;
        var hei: Int = windowBox2.hei;
        var n3: Int = Std.int(windowBox2.padV * windowBox2.get_pixelScale()) * 2;
        var scaleY: Int = Std.int(windowBox2.get_pixelScale() * (hei + n3));
        arg0BlinkFx2.scaleY = scaleY;
    };
        this.onResize();
    }

    public function disposeGfx(): Void {
        if (this.window != null) {
            var window: FlowBox = this.window;
            if (window != null && window.parent != null) {
                window.parent.removeChild(window);
            }
        }
        if (this.tw != null) {
            this.tw.destroy();
        }
    }

    public function setDesc(str: String): Void {
        this.desc = str;
        this.onResize();
    }

    public function renderDesc(): Void {
        if (this.descFlow == null) {
            this.onReload();
        }
        this.descFlow.removeChildren();
        if (this.desc != null) {
            this.descText = new Text(this.descFlow);
            this.descText.set_text(this.desc);
            this.descText.set_textColor(16763904);
        }
    }

    public function renderVotes(): Void {
        if (this.voteFlow == null) {
            return;
        }
        this.voteFlow.removeChildren();
        this.voteFlow.set_isVertical(this.longVoteLabels);
        this.voteTexts = ([] : Array<Text>);
        var best: Int = 0;
        var visibleVotes: Int = 0;
        var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; };
        for (v in this.votes) {
            if (v.aliasOf == null) {
                visibleVotes++;
            }
            best = (v.count < best ? best : v.count);
        }
        var longestWidth: Int = 0;
        var tf: Text;
        if (this.longVoteLabels) {
            for (v in this.votes) {
                tf = new Text(null, null, null, (null : Null<Float>), null, null);
                tf.set_text(v.cmdId);
                if (longestWidth < tf.get_textWidth()) {
                    longestWidth = tf.get_textWidth();
                }
                if (tf != null && tf.parent != null) {
                    tf.parent.removeChild(tf);
                }
            }
        }
        this.voteFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * (visibleVotes >= 4 ? 8.0 : 15.0)));
        var vws: Array<h2d.Flow> = ([] : Array<h2d.Flow>);
        var total: Int = this.getVoteCount(null);
        var vw: h2d.Flow;
        for (v in this.votes) {
            if (v.aliasOf != null) {
                continue;
            }
            vw = new h2d.Flow(this.voteFlow);
            vws.push(vw);
            vw.set_isVertical(true);
            var c: Int = (this.showPct && v.count >= best && v.count != 0 ? 16777073 : 16777215);
            var tf2: Text;
            if (v.label != null) {
                if (this.longVoteLabels) {
                    vw.set_isVertical(false);
                    vw.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
                    tf2 = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf2);
                    tf2.set_textColor(16777215);
                    tf2.set_text(v.cmdId);
                    vw.getProperties(tf2).minWidth = longestWidth;
                    tf = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf);
                    tf.set_text("{=>@MI}");
                    tf = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf);
                    tf.set_textColor((this.showPct && v.count >= best && v.count != 0 ? 16777073 : cast(Text.COLORS.get("MI"), Int)));
                    var vLabel: String = v.label;
                    var pctStr: String;
                    if (this.showPct) {
                        var pct: Int = (total == 0 ? 0 : Std.int(100 * v.count / total));
                        pctStr = " (" + pct + "%)";
                    } else {
                        pctStr = "";
                    }
                    tf.set_text(vLabel + pctStr);
                } else {
                    tf2 = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf2);
                    tf2.set_textColor((this.showPct && v.count >= best && v.count != 0 ? 16777073 : cast(Text.COLORS.get("MI"), Int)));
                    var vLabel2: String = v.label;
                    var pctStr2: String;
                    if (this.showPct) {
                        var pct2: Int = (total == 0 ? 0 : Std.int(100 * v.count / total));
                        pctStr2 = " (" + pct2 + "%)";
                    } else {
                        pctStr2 = "";
                    }
                    tf2.set_text(vLabel2 + pctStr2);
                    tf = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf);
                    tf.set_text(v.cmdId);
                    tf.set_textColor(16777215);
                }
            } else {
                tf2 = new Text(vw, null, null, (null : Null<Float>), null, null);
                this.voteTexts.push(tf2);
                var vCmdId: String = v.cmdId;
                var pctStr3: String;
                if (this.showPct) {
                    var pct3: Int = (total == 0 ? 0 : Std.int(100 * v.count / total));
                    pctStr3 = " (" + pct3 + "%)";
                } else {
                    pctStr3 = "";
                }
                tf2.set_text(vCmdId + pctStr3);
                tf2.set_textColor(c);
            }
        }
        this.voteFlow.onBeforeReflow = () -> {
            for (tf in this.voteTexts) {
                tf.onResize();
            }
            var i: Int = 0;
            while (i < vws.length) {
                var vw: h2d.Flow = vws[i];
                i++;
                vw.reflow();
            }
        };
    }

    public function isSuspended(): Bool {
        if (!this.destroyed && pr.Game.ME.curLevel != null) {
            return pr.Game.ME.curLevel.destroyed;
        }
        return true;
    }

    public function renderTime(): Void {
        if (this.timeFlow == null) {
            return;
        }
        this.timeFlow.removeChildren();
        this.timeFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.timeText = new Text(this.timeFlow, null, null, (null : Null<Float>), null, null);
        var cdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("voteRunning"));
        var frames: Float = (cdInst == null ? 0.0 : cdInst.frames);
        if (frames / this.cd.baseFps > 600.0) {
            this.timeText.set_text(Lang.t.get("Attente...",null));
            this.timeText.set_textColor(11765868);
        } else {
            var timeText: Text = this.timeText;
            var cdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("voteRunning"));
            var frames2: Float = (cdInst == null ? 0.0 : cdInst.frames);
            var value: Float = frames2 / this.cd.baseFps;
            var n: Int;
            if (value > 0.0) {
                var n2: Int;
                n2 = Std.int(value + 0.5);
                n = (n2 < value ? n2 + 1 : n2);
            } else {
                if (value < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value - 0.5);
                    n = (n3 < value ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            timeText.set_text(Lang.ftime(n, null, null));
            this.timeText.set_textColor(1436309);
        }
    }

    public function acceptsVote(m: tool.TwitchMessage): Bool {
        if (!this.isSuspended()) {
            if (this.oneVotePerUser) {
                return !this.userVotes.exists(m.user);
            }
            return true;
        }
        return false;
    }

    public function markUser(u: String): Void {
        this.userVotes.set(u, true);
    }

    public function isValidVote(m: tool.TwitchMessage): Bool {
        if (this.acceptsVote(m)) {
            for (v in this.votes) {
                if (m.firstWordIs(v.cmdId)) {
                    return true;
                }
            }
        }
        return false;
    }

    public function onTwitchMessage(m: tool.TwitchMessage): Void {
        if (this.acceptsVote(m)) {
            var i: Int = 0;
            var votes: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = cast this.votes;
            while (i < votes.length) {
                var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; };
                v = votes[i];
                i++;
                var firstWordIs: Bool;
                firstWordIs = m.firstWordIs(v.cmdId);
                if (firstWordIs) {
                    var aliasId: String;
                    aliasId = v.cmdId;
                    if (v.aliasOf != null) {
                        var vAliasOf: String;
                        vAliasOf = v.aliasOf;
                        v = this.getVoteObject(v.aliasOf);
                    }
                    v.count++;
                    if (this.oneVotePerUser) {
                        this.markUser(m.user);
                    }
                    if (this.userDisplayNames != null && !this.userDisplayNames.exists(m.user)) {
                        this.userDisplayNames.set(m.user, m.displayName);
                    }
                    if (this.blinkFx != null) {
                        this.blinkFx.alpha = 1.0;
                    }
                    this.onVote(m, v, (aliasId == v.cmdId ? null : aliasId));
                    break;
                }
            }
        }
    }

    public function getVoteObject(id: String): { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; } {
        for (v in this.votes) {
            if (v.cmdId == id) {
                return v;
            }
        }
        return null;
    }

    public function getVoteCount(id: String): Int {
        if (id == null) {
            var total: Int = 0;
            for (v in this.votes) {
                total += v.count;
            }
            return total;
        }
        for (v in this.votes) {
            if (v.cmdId == id) {
                return v.count;
            }
        }
        return 0;
    }

    public function getVotePct(id: String): Float {
        var total: Int = this.getVoteCount(null);
        if (total == 0) {
            return 0.0;
        }
        for (v in this.votes) {
            if (v.cmdId == id) {
                return v.count / total;
            }
        }
        return 0.0;
    }

    public function onDelayedVoteInit(): Void {
    }

    public function onSuspend(): Void {
        if (this.window != null) {
            this.window.set_visible(false);
        }
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function onResume(): Void {
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function onResize(): Void {
        this.renderVotes();
        this.renderTime();
        this.renderDesc();
        if (this.descText != null) {
            this.descText.onResize();
        }
        if (this.timeText != null) {
            this.timeText.onResize();
        }
        if (this.window != null) {
            this.window.reflow();
        }
        if (!this.isSuspended() && this.cd.has("introTween") && !this.cd.has("isArriving")) {
            var window: FlowBox = this.window;
            var pixelScale: Float;
            if (Main.ME.options.twitchUIIsOnRight) {
                var voteWinMan: ui.VoteWindowManager;
                voteWinMan = pr.Game.ME.voteWinMan;
                var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var windowBox: UIBox;
                windowBox = this.window.box;
                pixelScale = customStageWidth - (windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
            } else {
                pixelScale = Std.int(this.get_pixelScale());
            }
            window.x = pixelScale;
        }
    }

    public function onFirstVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }): Void {
        this.firstVoter = m.user;
        if (!this.cd.hasSetF("initDone", 99999.0 * this.cd.baseFps, false)) {
            this.onDelayedVoteInit();
        }
    }

    public function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        if (!this.cd.hasSetF("first", 99999.0 * this.cd.baseFps, false)) {
            this.onFirstVote(m, v);
        }
        if (this.showPct) {
            this.onResize();
        }
    }

    public function expire(): Void {
        this.onExpire();
        this.close();
    }

    public function onExpire(): Void {
    }

    public function onReload(): Void {
        this.cd.init(null);
        this.initGfx();
    }

    public function destroy(): Void {
        this.destroyed = true;
    }

    public function close(): Void {
        if (this.isClosing) {
            return;
        }
        this.isClosing = true;
        pr.Game.ME.tw.createMs(this.window.alpha, 0.0, 300.0).onEnd = this.destroy;
    }

    public function dispose(): Void {
        this.cd.destroy();
        pr.Game.ME.twitchVotes.remove(this);
        this.disposeGfx();
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function init(): Void {
        this.initGfx();
        if (!this.isSuspended()) {
            pr.Game.ME.voteWinMan.delayer.addF(null, () -> pr.Game.ME.voteWinMan.onVoteChange(), 1.0);
        }
        var window: FlowBox = this.window;
        var x: Float;
        if (Main.ME.options.twitchUIIsOnRight) {
            var voteWinMan: ui.VoteWindowManager = pr.Game.ME.voteWinMan;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            x = customStageWidth;
        } else {
            var windowBox: UIBox = this.window.box;
            x = -(windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2);
        }
        window.x = x;
    }

    public function preUpdate(dt: Float): Void {
        this.dt = dt;
        this.cd.update(dt);
        this.tw.update(dt);
    }

    public function postUpdate(): Void {
        if (!this.cd.hasSetS("renderOnce", 99999.0, false)) {
            this.onResize();
        } else {
            var oldTime: Float = this.oldTime;
            var cdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("voteRunning"));
            var frames: Float = (cdInst == null ? 0.0 : cdInst.frames);
            var value: Float = frames / this.cd.baseFps;
            var n: Int;
            if (value > 0.0) {
                var n2: Int;
                n2 = Std.int(value + 0.5);
                n = (n2 < value ? n2 + 1 : n2);
            } else {
                if (value < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value - 0.5);
                    n = (n3 < value ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            if (oldTime != n) {
                var cdInst: tool.Cooldown.ToolCdInst;
                cdInst = this.cd.fastCheck.get(this.cd.key("voteRunning"));
                var frames2: Float = (cdInst == null ? 0.0 : cdInst.frames);
                var value2: Float;
                value2 = frames2 / this.cd.baseFps;
                var oldTime3: Int;
                if (value2 > 0.0) {
                    var n4: Int;
                    n4 = Std.int(value2 + 0.5);
                    oldTime3 = (n4 < value2 ? n4 + 1 : n4);
                } else {
                    if (value2 < 0.0) {
                        var n5: Int;
                        n5 = Std.int(value2 - 0.5);
                        oldTime3 = (n5 < value2 ? n5 + 1 : n5);
                    } else {
                        oldTime3 = 0;
                    }
                }
                this.oldTime = oldTime3;
                this.onResize();
            }
        }
        if (this.window != null) {
            this.window.set_visible(!this.isSuspended() && this.visible);
        }
    }

    public function getBests(): Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> {
        var bests: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        for (v in this.votes) {
            if (v.aliasOf != null) {
                continue;
            }
            if (bests.length == 0 || v.count > bests[0].count) {
                bests = [v];
            } else if (v.count == bests[0].count) {
                bests.push(v);
            }
        }
        return bests;
    }

    public function getOneBest(rndFunc: ((Int) -> Int)): { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; } {
        var bests: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = this.getBests();
        if (bests.length == 0) {
            return null;
        }
        if (bests.length == 1) {
            return cast bests[0];
        }
        return cast bests[rndFunc(bests.length)];
    }

    public function suspendedUpdate(): Void {
        if (!this.wasSuspended) {
            this.onSuspend();
        }
        this.wasSuspended = true;
    }

    public function update(): Void {
        if (this.wasSuspended) {
            this.onResume();
        }
        this.wasSuspended = false;
        if (this.blinkFx != null) {
            this.blinkFx.set_visible(this.blinkOnVote);
            var blinkFx: h2d.Bitmap = this.blinkFx;
            blinkFx.alpha -= 0.06;
            var blinkFxAlpha: Float = this.blinkFx.alpha;
            if (blinkFxAlpha <= 0.0) {
                this.blinkFx.alpha = 0.0;
            }
        }
        if (!this.cd.has("voteRunning") && !this.cd.hasSetS("expireOnce", 99999.0, false)) {
            this.expire();
        }
        if (!this.cd.has("forcedInit") && !this.cd.hasSetS("initDone", 99999.0, false)) {
            this.onDelayedVoteInit();
        }
    }
}
