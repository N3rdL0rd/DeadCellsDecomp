// This file has been completely decompiled.
package libs;

import format.gz.Reader;
import libs.HttpError;

class AsyncHttp {
    public static var DEFAULT_IDLE_TIMEOUT: Float = 0.0;
    public static var DEFAULT_TIMEOUT: Float = 0.0;
    public static var WORKER: AsyncHttpWorker;
    public static var CHUNK_RE: EReg = new EReg("^([0-9A-Fa-f]+)[ ]*\r\n", "m");
    public static var REG_ABSOLUTE: EReg = new EReg("^([a-z]+:)//", "i");

    public var url: String;
    public var postData: haxe.io.Bytes;
    public var headers: Array<{ var header: String; var value: String; }>;
    public var params: Array<{ var param: String; var value: String; }>;
    public var post: Bool;
    public var responseData: haxe.io.Bytes;
    public var responseHeaders: haxe.ds.StringMap<String>;
    public var status: Null<Int>;
    public var chunk_size: Null<Int>;
    public var chunk_buf: haxe.io.Bytes;
    public var file: { var filename: String; var io: haxe.io.Input; var mimeType: String; var param: String; var size: Int; };
    public var boundary: String;
    public var method: String;
    public var requestData: haxe.io.Bytes;
    public var requestTotalSize: Int;
    public var requestSent: Int;
    public var multipart: Bool;
    public var closed: Bool;
    public var cancelled: Bool;
    public var handshaking: Bool;
    public var secure: Bool;
    public var chunked: Bool;
    public var cencoding: String;
    public var idleTimeout: Float;
    public var timeout: Float;
    public var started: Null<Float>;
    public var lastActive: Float;
    public var lastProgress: Float;
    public var sock: sys.net.Socket;
    public var hbuffer: haxe.io.BytesBuffer;
    public var output: haxe.io.BytesOutput;
    public var buf: haxe.io.Bytes;
    public var bufsize: Int;
    public var bufpos: Int;
    public var size: Null<Int>;
    public var host: String;
    public var port: Int;

    public function new(url: String) {
        this.bufpos = 0;
        this.bufsize = 4;
        this.handshaking = false;
        this.cancelled = false;
        this.closed = false;
        this.url = url;
        this.headers = ([] : Array<{ var header: String; var value: String; }>);
        this.params = ([] : Array<{ var param: String; var value: String; }>);
        this.timeout = AsyncHttp.DEFAULT_TIMEOUT;
        this.idleTimeout = AsyncHttp.DEFAULT_IDLE_TIMEOUT;
    }

    public static function getWorker(): AsyncHttpWorker {
        if (AsyncHttp.WORKER == null) {
            AsyncHttp.WORKER = new AsyncHttpWorker();
        }
        return AsyncHttp.WORKER;
    }

    public function setParameter(param: String, value: String): AsyncHttp {
        var var9: ((Dynamic) -> Bool);
        if (this.started != null) {
            throw "started";
        }
        var params2: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; } = this.params;
        var var8: (({ var param: String; var value: String; }) -> Bool) = (p) -> p.param != param;
        var9 = var8;
        this.params = Lambda.filter(params2, var9);
        this.params.push(cast { param: param, value: value });
        return this;
    }

    public function setIdleTimeout(s: Float): AsyncHttp {
        if (this.started != null) {
            throw "started";
        }
        this.idleTimeout = s;
        return this;
    }

    public function setTimeout(s: Float): AsyncHttp {
        if (this.started != null) {
            throw "started";
        }
        this.timeout = s;
        return this;
    }

    public function request(post: Null<Bool> = false): Void {
        if (this.started != null) {
            throw "started";
        }
        this.post = cast(post, Bool);
        var var9: Null<Float> = Sys.time();
        this.started = var9;
        this.lastProgress = this.lastActive = cast(var9, Float);
        AsyncHttp.getWorker().add(this);
    }

    public function doStart(): Void {
        var var16: Int;
        var var18: sys.net.Socket;
        var length2: Int;
        var p: { var param: String; var value: String; };
        var length3: Int;
        var paramBytes: hl.Bytes;
        var var28: hl.Ref<Int>;
        var var29: hl.Bytes;
        var string3: String;
        var var150: Int;
        var valueBytes: hl.Bytes;
        var var30: hl.Ref<Int>;
        var var32: hl.Bytes;
        var string4: String;
        var bytes2: hl.Bytes;
        var var34: Int;
        var var39: Int;
        var var40: Int;
        var bytes3: hl.Bytes;
        var var158: hl.Ref<Int>;
        var var159: hl.Bytes;
        var bytes4: hl.Bytes;
        var var41: Int;
        var bytes5: hl.Bytes;
        var var166: hl.Ref<Int>;
        var var167: hl.Bytes;
        var bytes6: hl.Bytes;
        var var42: Int;
        var bytes7: hl.Bytes;
        var var175: hl.Ref<Int>;
        var var176: hl.Bytes;
        var bytes8: hl.Bytes;
        var var43: Int;
        var bytes9: hl.Bytes;
        var var183: hl.Ref<Int>;
        var var184: hl.Bytes;
        var var44: Int;
        var bytes10: hl.Bytes;
        var var45: Int;
        var bytes11: hl.Bytes;
        var var199: hl.Ref<Int>;
        var var200: hl.Bytes;
        var bytes12: hl.Bytes;
        var bytes13: hl.Bytes;
        var var207: hl.Ref<Int>;
        var var208: hl.Bytes;
        var uriBytes: hl.Bytes;
        var uriLength: Int;
        var var47: Int;
        var uriBytes2: hl.Bytes;
        var var214: hl.Ref<Int>;
        var var215: hl.Bytes;
        var var48: Int;
        var bytes16: hl.Bytes;
        var var49: Int;
        var var50: Int;
        var bytes17: hl.Bytes;
        var var241: hl.Ref<Int>;
        var var242: hl.Bytes;
        var headers2: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; };
        var var53: ((Dynamic) -> Bool);
        var var249: hl.Bytes;
        var var54: Int;
        var var252: hl.Bytes;
        var var253: hl.Ref<Int>;
        var var254: hl.Bytes;
        var var258: hl.Bytes;
        var var55: Int;
        var var261: hl.Bytes;
        var var262: hl.Ref<Int>;
        var var263: hl.Bytes;
        var var264: String;
        var var266: hl.Bytes;
        var var56: Int;
        var var267: hl.Bytes;
        var var268: hl.Ref<Int>;
        var var269: hl.Bytes;
        var var272: hl.Bytes;
        var var57: Int;
        var var275: hl.Bytes;
        var var276: hl.Ref<Int>;
        var var277: hl.Bytes;
        var var280: hl.Bytes;
        var var58: Int;
        var var283: hl.Bytes;
        var var284: hl.Ref<Int>;
        var var285: hl.Bytes;
        var var290: hl.Ref<Int>;
        var var291: hl.Bytes;
        var var293: String;
        var var295: String;
        var bytes18: hl.Bytes;
        var var59: Int;
        var bytes19: hl.Bytes;
        var var299: hl.Ref<Int>;
        var var300: hl.Bytes;
        var var302: hl.Ref<Int>;
        var var303: hl.Bytes;
        var var305: String;
        var var307: String;
        var bytes20: hl.Bytes;
        var var60: Int;
        var bytes21: hl.Bytes;
        var var311: hl.Ref<Int>;
        var var312: hl.Bytes;
        var var61: Int;
        var var324: ((Dynamic) -> Bool);
        var var63: Int;
        var var64: Int;
        var var65: Int;
        var uriBytes3: hl.Bytes;
        var var384: hl.Ref<Int>;
        this.lastActive = Sys.time();
        this.responseData = null;
        var url_regexp: EReg = new EReg("^(https?://)?([a-zA-Z\\.0-9_-]+)(:[0-9]+)?(.*)$", "");
        if (!url_regexp.match(this.url)) {
            AsyncHttp.WORKER.onError(this, HttpError.ProtocolError("Invalid URL"));
            return;
        }
        var var12: Int = 2;
        var matched2: String = url_regexp.matched(var12);
        this.host = matched2;
        var12 = 4;
        var request: String = url_regexp.matched(var12);
        if (request == "") {
            request = "/";
            this.url = this.url + "/";
        }
        var12 = 1;
        var matched3: String = url_regexp.matched(var12);
        this.secure = matched3 == "https://";
        var12 = 3;
        var portString: String = url_regexp.matched(var12);
        if (portString != null && portString != "") {
            var12 = 1;
            var16 = portString.length;
            var var17: Int = 1;
            var16 -= 1;
            var var15: Null<Int> = var16;
            var substr2: String = portString.substr(var12, var15);
            var12 = cast(Std.parseInt(substr2), Int);
        } else {
            var12 = (this.secure ? 443 : 80);
        }
        this.port = var12;
        if (this.secure) {
            var18 = new sys.ssl.Socket();
        } else {
            var18 = new sys.net.Socket();
        }
        this.sock = var18;
        this.sock.custom = this;
        this.sock.setBlocking(false);
        this.sock.setFastSend(true);
        this.multipart = this.file != null;
        this.boundary = null;
        var uri: String = null;
        if (this.multipart) {
            this.post = true;
            var12 = 1000;
            var12 = Std.random(var12);
            var var11: Dynamic = var12;
            var string2: String = Std.string(var11);
            var12 = 1000;
            var12 = Std.random(var12);
            var var95: Dynamic = var12;
            var var96: String = string2 + Std.string(var95);
            var12 = 1000;
            var12 = Std.random(var12);
            var var97: Dynamic = var12;
            var var99: String = var96 + Std.string(var97);
            var12 = 1000;
            var12 = Std.random(var12);
            var var100: Dynamic = var12;
            this.boundary = var99 + Std.string(var100);
            while (true) {
                var12 = this.boundary.length;
                var16 = 38;
                if (var12 >= var16) {
                    break;
                }
                this.boundary = "-" + this.boundary;
            }
            var b: StringBuf = new StringBuf();
            var12 = 0;
            var params2: Array<{ var param: String; var value: String; }> = cast this.params;
            while (true) {
                length2 = params2.length;
                if (var12 >= length2) {
                    break;
                }
                p = params2[var12];
                var12++;
                b.add("--");
                b.add(this.boundary);
                b.add("\r\n");
                b.add("Content-Disposition: form-data; name=\"");
                b.add(p.param);
                b.add("\"");
                b.add("\r\n");
                b.add("\r\n");
                b.add(p.value);
                b.add("\r\n");
            }
            b.add("--");
            b.add(this.boundary);
            b.add("\r\n");
            b.add("Content-Disposition: form-data; name=\"");
            b.add(this.file.param);
            b.add("\"; filename=\"");
            b.add(this.file.filename);
            b.add("\"");
            b.add("\r\n");
            b.add("Content-Type: " + this.file.mimeType + "\r\n" + "\r\n");
            uri = b.toString();
        } else {
            var12 = 0;
            var params3: Array<{ var param: String; var value: String; }> = cast this.params;
            while (true) {
                length3 = params3.length;
                if (var12 >= length3) {
                    break;
                }
                p = params3[var12];
                var12++;
                if (uri == null) {
                    uri = "";
                } else {
                    uri = uri + "&";
                }
                var16 = 0;
                paramBytes = (@:privateAccess p.param.bytes);
                var28 = new hl.Ref(var16);
                var29 = (@:privateAccess paramBytes.urlEncode(var28));
                string3 = (@:privateAccess String.__alloc__(var29, var16));
                var150 = 0;
                valueBytes = (@:privateAccess p.value.bytes);
                var30 = new hl.Ref(var150);
                var32 = (@:privateAccess valueBytes.urlEncode(var30));
                string4 = (@:privateAccess String.__alloc__(var32, var150));
                uri = uri + string3 + "=" + string4;
            }
        }
        var b1: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        if (this.method != null) {
            var method2: String = this.method;
            var12 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                bytes2 = (@:privateAccess method2.bytes);
                var34 = 0;
                var39 = method2.length;
                var40 = 1;
                var39 = var39 << 1;
                (@:privateAccess b1.__add(bytes2, var34, var39));
            } else {
                bytes3 = (@:privateAccess method2.bytes);
                var158 = new hl.Ref(var12);
                var34 = 0;
                var159 = bytes3.utf16ToUtf8(var34, var158);
                var34 = 0;
                (@:privateAccess b1.__add(var159, var34, var12));
            }
            var34 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                bytes4 = (@:privateAccess " ".bytes);
                var39 = 0;
                var40 = " ".length;
                var41 = 1;
                var40 = var40 << 1;
                (@:privateAccess b1.__add(bytes4, var39, var40));
            } else {
                bytes5 = (@:privateAccess " ".bytes);
                var166 = new hl.Ref(var34);
                var39 = 0;
                var167 = bytes5.utf16ToUtf8(var39, var166);
                var39 = 0;
                (@:privateAccess b1.__add(var167, var39, var34));
            }
        } else {
            if (this.post) {
                var39 = 0;
                if (haxe.io.Encoding.RawNative == null) {
                    bytes6 = (@:privateAccess "POST ".bytes);
                    var40 = 0;
                    var41 = "POST ".length;
                    var42 = 1;
                    var41 = var41 << 1;
                    (@:privateAccess b1.__add(bytes6, var40, var41));
                } else {
                    bytes7 = (@:privateAccess "POST ".bytes);
                    var175 = new hl.Ref(var39);
                    var40 = 0;
                    var176 = bytes7.utf16ToUtf8(var40, var175);
                    var40 = 0;
                    (@:privateAccess b1.__add(var176, var40, var39));
                }
            } else {
                var40 = 0;
                if (haxe.io.Encoding.RawNative == null) {
                    bytes8 = (@:privateAccess "GET ".bytes);
                    var41 = 0;
                    var42 = "GET ".length;
                    var43 = 1;
                    var42 = var42 << 1;
                    (@:privateAccess b1.__add(bytes8, var41, var42));
                } else {
                    bytes9 = (@:privateAccess "GET ".bytes);
                    var183 = new hl.Ref(var40);
                    var41 = 0;
                    var184 = bytes9.utf16ToUtf8(var41, var183);
                    var41 = 0;
                    (@:privateAccess b1.__add(var184, var41, var40));
                }
            }
        }
        var41 = 0;
        if (haxe.io.Encoding.RawNative == null) {
            var requestBytes: hl.Bytes = (@:privateAccess request.bytes);
            var42 = 0;
            var43 = request.length;
            var44 = 1;
            var43 = var43 << 1;
            (@:privateAccess b1.__add(requestBytes, var42, var43));
        } else {
            var requestBytes2: hl.Bytes = (@:privateAccess request.bytes);
            var var188: hl.Ref<Int> = new hl.Ref(var41);
            var42 = 0;
            var var189: hl.Bytes = requestBytes2.utf16ToUtf8(var42, var188);
            var42 = 0;
            (@:privateAccess b1.__add(var189, var42, var41));
        }
        if (!this.post && uri != null) {
            var42 = 0;
            var var192: Null<Int> = var42;
            var42 = request.indexOf("?", var192);
            var43 = 0;
            if (var42 >= var43) {
                var42 = 0;
                if (haxe.io.Encoding.RawNative == null) {
                    bytes10 = (@:privateAccess "&".bytes);
                    var43 = 0;
                    var44 = "&".length;
                    var45 = 1;
                    var44 = var44 << 1;
                    (@:privateAccess b1.__add(bytes10, var43, var44));
                } else {
                    bytes11 = (@:privateAccess "&".bytes);
                    var199 = new hl.Ref(var42);
                    var43 = 0;
                    var200 = bytes11.utf16ToUtf8(var43, var199);
                    var43 = 0;
                    (@:privateAccess b1.__add(var200, var43, var42));
                }
            } else {
                var43 = 0;
                if (haxe.io.Encoding.RawNative == null) {
                    bytes12 = (@:privateAccess "?".bytes);
                    var44 = 0;
                    var45 = "?".length;
                    var45 = var45 << 1;
                    (@:privateAccess b1.__add(bytes12, var44, var45));
                } else {
                    bytes13 = (@:privateAccess "?".bytes);
                    var207 = new hl.Ref(var43);
                    var44 = 0;
                    var208 = bytes13.utf16ToUtf8(var44, var207);
                    var44 = 0;
                    (@:privateAccess b1.__add(var208, var44, var43));
                }
            }
            var44 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                uriBytes = (@:privateAccess uri.bytes);
                var45 = 0;
                uriLength = uri.length;
                var47 = 1;
                (@:privateAccess b1.__add(uriBytes, var45, uriLength << 1));
            } else {
                uriBytes2 = (@:privateAccess uri.bytes);
                var214 = new hl.Ref(var44);
                var45 = 0;
                var215 = uriBytes2.utf16ToUtf8(var45, var214);
                var45 = 0;
                (@:privateAccess b1.__add(var215, var45, var44));
            }
        }
        var var220: String = " HTTP/1.1\r\nHost: " + this.host + "\r\n";
        var45 = 0;
        if (haxe.io.Encoding.RawNative == null) {
            var bytes14: hl.Bytes = (@:privateAccess var220.bytes);
            var47 = var220.length;
            var48 = 1;
            var47 = var47 << 1;
            (@:privateAccess b1.__add(bytes14, 0, var47));
        } else {
            var bytes15: hl.Bytes = (@:privateAccess var220.bytes);
            var var225: hl.Ref<Int> = new hl.Ref(var45);
            (@:privateAccess b1.__add(bytes15.utf16ToUtf8(0, var225), 0, var45));
        }
        var clength: Int = 0;
        if (this.postData != null) {
            var47 = this.postData.length;
            clength = var47;
            var var232: hl.Ref<Int> = new hl.Ref(var47);
            var var233: hl.Bytes = Native.n6267_itos(var47, var232);
            var var235: String = "Content-Length: " + (@:privateAccess String.__alloc__(var233, var47));
            var var237: String = var235 + "\r\n";
            var47 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                bytes16 = (@:privateAccess var237.bytes);
                var48 = 0;
                var49 = var237.length;
                var50 = 1;
                var49 = var49 << 1;
                (@:privateAccess b1.__add(bytes16, var48, var49));
            } else {
                bytes17 = (@:privateAccess var237.bytes);
                var241 = new hl.Ref(var47);
                var48 = 0;
                var242 = bytes17.utf16ToUtf8(var48, var241);
                var48 = 0;
                (@:privateAccess b1.__add(var242, var48, var47));
            }
        } else {
            if (this.post && uri != null) {
                if (!this.multipart) {
                    headers2 = this.headers;
                    if (((h) -> h.header == "Content-Type") == null) {
                        var53 = null;
                    } else {
                        var53 = (h) -> h.header == "Content-Type";
                    }
                    if (!Lambda.exists(headers2, var53)) {
                        var48 = 0;
                        if (haxe.io.Encoding.RawNative == null) {
                            var249 = (@:privateAccess "Content-Type: ".bytes);
                            var49 = 0;
                            var50 = "Content-Type: ".length;
                            var54 = 1;
                            var50 = var50 << 1;
                            (@:privateAccess b1.__add(var249, var49, var50));
                        } else {
                            var252 = (@:privateAccess "Content-Type: ".bytes);
                            var253 = new hl.Ref(var48);
                            var49 = 0;
                            var254 = var252.utf16ToUtf8(var49, var253);
                            var49 = 0;
                            (@:privateAccess b1.__add(var254, var49, var48));
                        }
                        if (this.multipart) {
                            var49 = 0;
                            if (haxe.io.Encoding.RawNative == null) {
                                var258 = (@:privateAccess "multipart/form-data; boundary=".bytes);
                                var50 = 0;
                                var54 = "multipart/form-data; boundary=".length;
                                var55 = 1;
                                var54 = var54 << 1;
                                (@:privateAccess b1.__add(var258, var50, var54));
                            } else {
                                var261 = (@:privateAccess "multipart/form-data; boundary=".bytes);
                                var262 = new hl.Ref(var49);
                                var50 = 0;
                                var263 = var261.utf16ToUtf8(var50, var262);
                                var50 = 0;
                                (@:privateAccess b1.__add(var263, var50, var49));
                            }
                            var264 = this.boundary;
                            var50 = 0;
                            if (haxe.io.Encoding.RawNative == null) {
                                var266 = (@:privateAccess var264.bytes);
                                var54 = 0;
                                var55 = var264.length;
                                var56 = 1;
                                var55 = var55 << 1;
                                (@:privateAccess b1.__add(var266, var54, var55));
                            } else {
                                var267 = (@:privateAccess var264.bytes);
                                var268 = new hl.Ref(var50);
                                var54 = 0;
                                var269 = var267.utf16ToUtf8(var54, var268);
                                var54 = 0;
                                (@:privateAccess b1.__add(var269, var54, var50));
                            }
                        } else {
                            var54 = 0;
                            if (haxe.io.Encoding.RawNative == null) {
                                var272 = (@:privateAccess "application/x-www-form-urlencoded".bytes);
                                var55 = 0;
                                var56 = "application/x-www-form-urlencoded".length;
                                var57 = 1;
                                var56 = var56 << 1;
                                (@:privateAccess b1.__add(var272, var55, var56));
                            } else {
                                var275 = (@:privateAccess "application/x-www-form-urlencoded".bytes);
                                var276 = new hl.Ref(var54);
                                var55 = 0;
                                var277 = var275.utf16ToUtf8(var55, var276);
                                var55 = 0;
                                (@:privateAccess b1.__add(var277, var55, var54));
                            }
                        }
                        var55 = 0;
                        if (haxe.io.Encoding.RawNative == null) {
                            var280 = (@:privateAccess "\r\n".bytes);
                            var56 = 0;
                            var57 = "\r\n".length;
                            var58 = 1;
                            var57 = var57 << 1;
                            (@:privateAccess b1.__add(var280, var56, var57));
                        } else {
                            var283 = (@:privateAccess "\r\n".bytes);
                            var284 = new hl.Ref(var55);
                            var56 = 0;
                            var285 = var283.utf16ToUtf8(var56, var284);
                            var56 = 0;
                            (@:privateAccess b1.__add(var285, var56, var55));
                        }
                    }
                } else {
                    var48 = 0;
                    if (haxe.io.Encoding.RawNative == null) {
                        var249 = (@:privateAccess "Content-Type: ".bytes);
                        var49 = 0;
                        var50 = "Content-Type: ".length;
                        var54 = 1;
                        var50 = var50 << 1;
                        (@:privateAccess b1.__add(var249, var49, var50));
                    } else {
                        var252 = (@:privateAccess "Content-Type: ".bytes);
                        var253 = new hl.Ref(var48);
                        var49 = 0;
                        var254 = var252.utf16ToUtf8(var49, var253);
                        var49 = 0;
                        (@:privateAccess b1.__add(var254, var49, var48));
                    }
                    if (this.multipart) {
                        var49 = 0;
                        if (haxe.io.Encoding.RawNative == null) {
                            var258 = (@:privateAccess "multipart/form-data; boundary=".bytes);
                            var50 = 0;
                            var54 = "multipart/form-data; boundary=".length;
                            var55 = 1;
                            var54 = var54 << 1;
                            (@:privateAccess b1.__add(var258, var50, var54));
                        } else {
                            var261 = (@:privateAccess "multipart/form-data; boundary=".bytes);
                            var262 = new hl.Ref(var49);
                            var50 = 0;
                            var263 = var261.utf16ToUtf8(var50, var262);
                            var50 = 0;
                            (@:privateAccess b1.__add(var263, var50, var49));
                        }
                        var264 = this.boundary;
                        var50 = 0;
                        if (haxe.io.Encoding.RawNative == null) {
                            var266 = (@:privateAccess var264.bytes);
                            var54 = 0;
                            var55 = var264.length;
                            var56 = 1;
                            var55 = var55 << 1;
                            (@:privateAccess b1.__add(var266, var54, var55));
                        } else {
                            var267 = (@:privateAccess var264.bytes);
                            var268 = new hl.Ref(var50);
                            var54 = 0;
                            var269 = var267.utf16ToUtf8(var54, var268);
                            var54 = 0;
                            (@:privateAccess b1.__add(var269, var54, var50));
                        }
                    } else {
                        var54 = 0;
                        if (haxe.io.Encoding.RawNative == null) {
                            var272 = (@:privateAccess "application/x-www-form-urlencoded".bytes);
                            var55 = 0;
                            var56 = "application/x-www-form-urlencoded".length;
                            var57 = 1;
                            var56 = var56 << 1;
                            (@:privateAccess b1.__add(var272, var55, var56));
                        } else {
                            var275 = (@:privateAccess "application/x-www-form-urlencoded".bytes);
                            var276 = new hl.Ref(var54);
                            var55 = 0;
                            var277 = var275.utf16ToUtf8(var55, var276);
                            var55 = 0;
                            (@:privateAccess b1.__add(var277, var55, var54));
                        }
                    }
                    var55 = 0;
                    if (haxe.io.Encoding.RawNative == null) {
                        var280 = (@:privateAccess "\r\n".bytes);
                        var56 = 0;
                        var57 = "\r\n".length;
                        var58 = 1;
                        var57 = var57 << 1;
                        (@:privateAccess b1.__add(var280, var56, var57));
                    } else {
                        var283 = (@:privateAccess "\r\n".bytes);
                        var284 = new hl.Ref(var55);
                        var56 = 0;
                        var285 = var283.utf16ToUtf8(var56, var284);
                        var56 = 0;
                        (@:privateAccess b1.__add(var285, var56, var55));
                    }
                }
                if (this.multipart) {
                    var56 = uri.length;
                    var57 = this.file.size;
                    var56 += var57;
                    var57 = this.boundary.length;
                    var56 += var57;
                    var57 = 6;
                    var56 += var57;
                    clength = var56;
                    var290 = new hl.Ref(var56);
                    var291 = Native.n6267_itos(var56, var290);
                    var293 = "Content-Length: " + (@:privateAccess String.__alloc__(var291, var56));
                    var295 = var293 + "\r\n";
                    var56 = 0;
                    if (haxe.io.Encoding.RawNative == null) {
                        bytes18 = (@:privateAccess var295.bytes);
                        var57 = 0;
                        var58 = var295.length;
                        var59 = 1;
                        var58 = var58 << 1;
                        (@:privateAccess b1.__add(bytes18, var57, var58));
                    } else {
                        bytes19 = (@:privateAccess var295.bytes);
                        var299 = new hl.Ref(var56);
                        var57 = 0;
                        var300 = bytes19.utf16ToUtf8(var57, var299);
                        var57 = 0;
                        (@:privateAccess b1.__add(var300, var57, var56));
                    }
                } else {
                    var57 = uri.length;
                    clength = var57;
                    var302 = new hl.Ref(var57);
                    var303 = Native.n6267_itos(var57, var302);
                    var305 = "Content-Length: " + (@:privateAccess String.__alloc__(var303, var57));
                    var307 = var305 + "\r\n";
                    var57 = 0;
                    if (haxe.io.Encoding.RawNative == null) {
                        bytes20 = (@:privateAccess var307.bytes);
                        var58 = 0;
                        var59 = var307.length;
                        var60 = 1;
                        var59 = var59 << 1;
                        (@:privateAccess b1.__add(bytes20, var58, var59));
                    } else {
                        bytes21 = (@:privateAccess var307.bytes);
                        var311 = new hl.Ref(var57);
                        var58 = 0;
                        var312 = bytes21.utf16ToUtf8(var58, var311);
                        var58 = 0;
                        (@:privateAccess b1.__add(var312, var58, var57));
                    }
                }
            }
        }
        var58 = 0;
        if (haxe.io.Encoding.RawNative == null) {
            var bytes22: hl.Bytes = (@:privateAccess "Connection: close\r\n".bytes);
            var59 = 0;
            var60 = "Connection: close\r\n".length;
            var61 = 1;
            var60 = var60 << 1;
            (@:privateAccess b1.__add(bytes22, var59, var60));
        } else {
            var bytes23: hl.Bytes = (@:privateAccess "Connection: close\r\n".bytes);
            var var319: hl.Ref<Int> = new hl.Ref(var58);
            var59 = 0;
            var var320: hl.Bytes = bytes23.utf16ToUtf8(var59, var319);
            var59 = 0;
            (@:privateAccess b1.__add(var320, var59, var58));
        }
        var headers3: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; } = this.headers;
        if (((h) -> h.header.toLowerCase() == "accept-encoding") == null) {
            var324 = null;
        } else {
            var324 = (h) -> h.header.toLowerCase() == "accept-encoding";
        }
        if (!Lambda.exists(headers3, var324)) {
            var59 = this.headers.push(cast { header: "Accept-Encoding", value: "gzip, deflate" });
        }
        var59 = 0;
        var headers4: Array<{ var header: String; var value: String; }> = cast this.headers;
        while (true) {
            var61 = headers4.length;
            if (var59 >= var61) {
                break;
            }
            var61 = headers4.length;
            var h: { var header: String; var value: String; } = headers4[var59];
            var59++;
            var hHeader: String = h.header;
            var60 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                var bytes24: hl.Bytes = (@:privateAccess hHeader.bytes);
                var61 = 0;
                var63 = hHeader.length;
                var64 = 1;
                var63 = var63 << 1;
                (@:privateAccess b1.__add(bytes24, var61, var63));
            } else {
                var bytes25: hl.Bytes = (@:privateAccess hHeader.bytes);
                var var336: hl.Ref<Int> = new hl.Ref(var60);
                var61 = 0;
                var var337: hl.Bytes = bytes25.utf16ToUtf8(var61, var336);
                var61 = 0;
                (@:privateAccess b1.__add(var337, var61, var60));
            }
            var61 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                var bytes26: hl.Bytes = (@:privateAccess ": ".bytes);
                var63 = 0;
                var64 = ": ".length;
                var65 = 1;
                var64 = var64 << 1;
                (@:privateAccess b1.__add(bytes26, var63, var64));
            } else {
                var bytes27: hl.Bytes = (@:privateAccess ": ".bytes);
                var var344: hl.Ref<Int> = new hl.Ref(var61);
                var63 = 0;
                var var345: hl.Bytes = bytes27.utf16ToUtf8(var63, var344);
                var63 = 0;
                (@:privateAccess b1.__add(var345, var63, var61));
            }
            var hValue: String = h.value;
            var63 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                var bytes28: hl.Bytes = (@:privateAccess hValue.bytes);
                var64 = 0;
                var65 = hValue.length;
                var65 = var65 << 1;
                (@:privateAccess b1.__add(bytes28, var64, var65));
            } else {
                var bytes29: hl.Bytes = (@:privateAccess hValue.bytes);
                var var350: hl.Ref<Int> = new hl.Ref(var63);
                var64 = 0;
                var var351: hl.Bytes = bytes29.utf16ToUtf8(var64, var350);
                var64 = 0;
                (@:privateAccess b1.__add(var351, var64, var63));
            }
            var64 = 0;
            if (haxe.io.Encoding.RawNative == null) {
                var bytes30: hl.Bytes = (@:privateAccess "\r\n".bytes);
                var65 = 0;
                (@:privateAccess b1.__add(bytes30, var65, "\r\n".length << 1));
            } else {
                var bytes31: hl.Bytes = (@:privateAccess "\r\n".bytes);
                var var360: hl.Ref<Int> = new hl.Ref(var64);
                var65 = 0;
                var var361: hl.Bytes = bytes31.utf16ToUtf8(var65, var360);
                var65 = 0;
                (@:privateAccess b1.__add(var361, var65, var64));
            }
        }
        var59 = 0;
        if (haxe.io.Encoding.RawNative == null) {
            var bytes32: hl.Bytes = (@:privateAccess "\r\n".bytes);
            var65 = 0;
            (@:privateAccess b1.__add(bytes32, var65, "\r\n".length << 1));
        } else {
            var bytes33: hl.Bytes = (@:privateAccess "\r\n".bytes);
            var var371: hl.Ref<Int> = new hl.Ref(var59);
            var65 = 0;
            var var372: hl.Bytes = bytes33.utf16ToUtf8(var65, var371);
            var65 = 0;
            (@:privateAccess b1.__add(var372, var65, var59));
        }
        if (this.postData != null) {
            var postData2: haxe.io.Bytes = this.postData;
            var b2: hl.Bytes = (@:privateAccess postData2.b);
            var65 = 0;
            (@:privateAccess b1.__add(b2, var65, postData2.length));
        } else {
            if (this.post && uri != null) {
                var65 = 0;
                if (haxe.io.Encoding.RawNative == null) {
                    (@:privateAccess b1.__add((@:privateAccess uri.bytes), 0, uri.length << 1));
                } else {
                    uriBytes3 = (@:privateAccess uri.bytes);
                    var384 = new hl.Ref(var65);
                    (@:privateAccess b1.__add(uriBytes3.utf16ToUtf8(0, var384), 0, var65));
                }
            }
        }
        this.requestData = b1.getBytes();
        this.bufsize = this.requestData.length;
        this.bufpos = 0;
        this.requestTotalSize = this.bufsize + clength;
        this.requestSent = 0;
        if (this.secure) {
            (cast this.sock : sys.ssl.Socket).setHostname(this.host);
        }
        if (!Native.n33574_resolve(hl.uv.Loop.Loop.getDefault(), (@:privateAccess this.host.toUtf8()), 0, this.onResolve)) {
            AsyncHttp.WORKER.onError(this, HttpError.NetworkError("Error resolving host"));
        }
    }

    public function onResolve(status: Int, ipv4: Int, ipv6: hl.Bytes): Void {
        if (status == 0 && ipv4 != 0) {
            var nhost: sys.net.Host = (cast Type.createEmptyInstance(sys.net.Host) : sys.net.Host);
            @:privateAccess nhost.host = this.host;
            @:privateAccess nhost.ip = ipv4;
            this.doConnect(nhost);
        } else {
            AsyncHttp.WORKER.onError(this, HttpError.NetworkError("Error resolving host"));
        }
    }

    public function doConnect(host: sys.net.Host): Void {
        var var8: haxe.io.Error = cast null;
        var var9: haxe.io.Error = cast null;
        var string2: String = null;
        try {
            this.sock.connect(host, this.port);
        } catch (var2:Dynamic) {
            var check: Bool = Std.is(var2, haxe.io.Error);
            if (check) {
                var8 = var2;
                var9 = haxe.io.Error.Blocked;
                if (var8 != var9) {
                    AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var8)));
                    return;
                }
            } else {
                string2 = Std.string(var2);
                if (string2 != "Blocking") {
                    AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var2)));
                    return;
                }
            }
        }
        this.handshaking = this.secure;
        AsyncHttp.WORKER.wantWrite(this);
    }

    public function doWrite(): Void {
        var check: Bool = false;
        var var8: haxe.io.Error = cast null;
        var var9: haxe.io.Error = cast null;
        var var39: haxe.io.Error = cast null;
        var var40: haxe.io.Error = cast null;
        this.lastActive = Sys.time();
        if (this.secure && this.handshaking) {
            try {
                (cast this.sock : sys.ssl.Socket).handshake();
            } catch (var4:Dynamic) {
                check = Std.is(var4, haxe.io.Error);
                if (!check) {
                    throw var4;
                }
                var8 = var4;
                var9 = haxe.io.Error.Blocked;
                if (var8 != var9) {
                    throw var8;
                }
            }
            AsyncHttp.WORKER.wantRead(this);
            return;
        }
        try {
            if (this.requestData != null && this.writeRequest()) {
                this.requestData = null;
                this.buf = null;
            }
            if (this.requestData == null && this.multipart) {
                while (!this.writeData()) {
                }
                this.multipart = false;
            }
            if (this.requestData == null && !this.multipart) {
                this.buf = null;
                this.bufsize = this.bufpos = 0;
                AsyncHttp.WORKER.onProgress(this, false, this.requestTotalSize, this.requestTotalSize, true);
                AsyncHttp.WORKER.wantRead(this);
            }
        } catch (var4:Dynamic) {
            var check2: Bool = Std.is(var4, haxe.io.Error);
            if (check2) {
                var39 = var4;
                var40 = haxe.io.Error.Blocked;
                if (var39 != var40) {
                    AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var39)));
                }
            } else {
                AsyncHttp.WORKER.onError(this, HttpError.ProtocolError(Std.string(var4)));
            }
        }
        if (this.requestData != null || this.multipart) {
            AsyncHttp.WORKER.onProgress(this, false, this.requestSent, this.requestTotalSize, null);
        }
    }

    public function writeRequest(): Bool {
        var l: Int = this.sock.output.writeBytes(this.requestData, this.bufpos, this.bufsize - this.bufpos);
        this.bufpos += l;
        this.requestSent += l;
        return this.bufpos == this.bufsize;
    }

    public function writeData(): Bool {
        var bound: haxe.io.Bytes;
        if (this.buf == null) {
            this.buf = haxe.io.Bytes.alloc((this.bufsize = 4096));
            this.bufpos = this.bufsize;
        }
        if (this.file.size > 0 && this.bufsize - this.bufpos < this.bufsize << 2) {
            var add: Int = this.bufpos;
            var k: Int = this.bufsize - this.bufpos;
            this.buf.blit(0, this.buf, this.bufpos, k);
            this.bufpos = 0;
            if (this.file.size < add) {
                add = this.file.size;
            }
            add = this.file.io.readBytes(this.buf, k, add);
            var file2: { var filename: String; var io: haxe.io.Input; var mimeType: String; var param: String; var size: Int; } = this.file;
            file2.size -= add;
            this.bufsize = k + add;
        } else {
            if (this.bufpos == this.bufsize && this.file != null) {
                bound = haxe.io.Bytes.ofString("\r\n--" + this.boundary + "--", null);
                this.buf.blit(0, bound, 0, bound.length);
                this.bufpos = 0;
                this.bufsize = bound.length;
                this.file = null;
            }
        }
        var l: Int = this.sock.output.writeBytes(this.buf, this.bufpos, this.bufsize - this.bufpos);
        this.bufpos += l;
        this.requestSent += l;
        return this.file == null && this.bufpos == this.bufsize;
    }

    public function doRead(): Void {
        var dat: haxe.io.Bytes = cast null;
        var cencoding2: String = null;
        var read2: { var data: haxe.io.Bytes; var file: String; } = null;
        var var28: haxe.io.Error = cast null;
        var var29: haxe.io.Error = cast null;
        var var86: Int;
        this.lastActive = Sys.time();
        try {
            if (this.secure && this.handshaking) {
                (cast this.sock : sys.ssl.Socket).handshake();
                this.handshaking = false;
                AsyncHttp.WORKER.wantWrite(this);
                return;
            }
            if (this.responseHeaders == null && this.readHeader()) {
                this.parseHeader();
            }
            if (this.responseHeaders != null) {
                while (!this.readData()) {
                }
                if (this.chunked && (this.chunk_size != null || this.chunk_buf != null)) {
                    throw "Invalid chunk";
                }
                this.output.close();
                if ((@:privateAccess this.output.b.pos) == 0) {
                    this.responseData = haxe.io.Bytes.alloc(0);
                } else {
                    dat = this.output.getBytes();
                    AsyncHttp.WORKER.onProgress(this, true, dat.length, dat.length, true);
                    cencoding2 = this.cencoding;
                    if (cencoding2 != null) {
                        switch (cencoding2) {
                            case "deflate":
                                dat = haxe.zip.Uncompress.run(dat, null);
                            case "gzip":
                                read2 = (new Reader(new haxe.io.BytesInput(dat, 0, dat.length))).read();
                                dat = read2.data;
                            default:
                                throw "Invalid transfert encoding";
                        }
                    }
                    this.responseData = dat;
                }
                AsyncHttp.WORKER.onComplete(this);
            }
        } catch (var2:Dynamic) {
            var check: Bool = Std.is(var2, haxe.io.Error);
            if (check) {
                var28 = var2;
                var29 = haxe.io.Error.Blocked;
                if (var28 != var29) {
                    AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var28)));
                }
            } else {
                AsyncHttp.WORKER.onError(this, HttpError.ProtocolError(Std.string(var2)));
            }
        }
        if (this.responseHeaders != null && !this.closed && (@:privateAccess this.output.b.pos) > 0) {
            var var80: AsyncHttpWorker = AsyncHttp.WORKER;
            var bPos: Int = (@:privateAccess this.output.b.pos);
            if (this.size == null) {
                var86 = 0;
            } else {
                var86 = (@:privateAccess this.output.b.pos) + cast(this.size, Int);
            }
            var80.onProgress(this, true, bPos, var86, null);
        }
    }

    public function readHeader(): Bool {
        var c: Int;
        if (this.buf == null) {
            this.bufpos = 0;
            this.buf = haxe.io.Bytes.alloc((this.bufsize = 4));
            this.hbuffer = new haxe.io.BytesBuffer();
        }
        while (true) {
            var p: Int = this.sock.input.readBytes(this.buf, this.bufpos, this.bufsize - this.bufpos);
            this.bufpos += p;
            if (this.bufpos != this.bufsize) {
                break;
            }
            this.bufpos = 0;
            var buf2: haxe.io.Bytes = this.buf;
            var bufsize2: Int = this.bufsize;
            if (bufsize2 < 0 || buf2.length < bufsize2) {
                throw haxe.io.Error.OutsideBounds;
            }
            (@:privateAccess this.hbuffer.__add((@:privateAccess buf2.b), 0, bufsize2));
            var bufsize3: Int = this.bufsize;
            switch (bufsize3) {
                case 1:
                    c = this.buf.get(0);
                    if (c == 10) {
                        return true;
                    }
                    if (c == 13) {
                        this.bufsize = 3;
                    } else {
                        this.bufsize = 4;
                    }
                case 2:
                    c = this.buf.get(1);
                    switch (c) {
                        case 10:
                            if (this.buf.get(0) == 13) {
                                return true;
                            }
                            this.bufsize = 4;
                        case 13:
                            this.bufsize = 3;
                        default:
                            this.bufsize = 4;
                    }
                case 3:
                    c = this.buf.get(2);
                    switch (c) {
                        case 10:
                            if (this.buf.get(1) != 13) {
                                this.bufsize = 4;
                            } else {
                                if (this.buf.get(0) != 10) {
                                    this.bufsize = 2;
                                } else {
                                    return true;
                                }
                            }
                        case 13:
                            if (this.buf.get(1) == 10 && this.buf.get(0) == 13) {
                                this.bufsize = 3;
                            } else {
                                this.bufsize = 1;
                            }
                        default:
                            this.bufsize = 4;
                    }
                case 4:
                    c = this.buf.get(3);
                    switch (c) {
                        case 10:
                            if (this.buf.get(2) != 13) {
                                return false;
                            }
                            if (this.buf.get(1) == 10 && this.buf.get(0) == 13) {
                                return true;
                            }
                            this.bufsize = 2;
                        case 13:
                            if (this.buf.get(2) == 10 && this.buf.get(1) == 13) {
                                this.bufsize = 1;
                            } else {
                                this.bufsize = 3;
                            }
                        default:
                            continue;
                    }
            }
        }
        return false;
    }

    public function parseHeader(): Void {
        var a: Array<String>;
        var hname: String;
        var hval: String;
        var rtrim2: String;
        var toLowerCase2: String;
        var headers: Array<String> = this.hbuffer.getBytes().toString().split("\r\n");
        var response: String = headers.shift();
        var rp: Array<String> = response.split(" ");
        this.status = Std.parseInt(rp[1]);
        if (this.status == 0 || this.status == null) {
            throw "Response status error";
        }
        headers.pop();
        headers.pop();
        var rh: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        this.size = null;
        this.chunked = false;
        for (hline in headers) {
            a = hline.split(": ");
            hname = a.shift();
            if (a.length == 1) {
                hval = a[0];
            } else {
                hval = a.join(": ");
            }
            rtrim2 = StringTools.rtrim(hval);
            hval = StringTools.ltrim(rtrim2);
            rh.set(hname, hval);
            toLowerCase2 = hname.toLowerCase();
            switch (toLowerCase2) {
                case "content-encoding":
                    this.cencoding = hval.toLowerCase();
                case "content-length":
                    this.size = Std.parseInt(hval);
                case "transfer-encoding":
                    this.chunked = hval.toLowerCase() == "chunked";
                default:
                    continue;
            }
        }
        this.hbuffer = null;
        this.output = new haxe.io.BytesOutput();
        this.buf = haxe.io.Bytes.alloc((this.bufsize = 1024));
        this.bufpos = 0;
        this.responseHeaders = rh;
        AsyncHttp.WORKER.onStatus(this, cast(this.status, Int));
    }

    public function readData(): Bool {
        var len: Int = 0;
        var check: Bool = false;
        var sockInput: haxe.io.Input;
        var buf2: haxe.io.Bytes;
        var var39: Int;
        var size2: Int;
        if (this.chunked) {
            while (true) {
                len = this.sock.input.readBytes(this.buf, 0, this.bufsize);
                if (!this.readChunk(AsyncHttp.CHUNK_RE, this.output, this.buf, len)) {
                    return true;
                }
            }
        } else {
            if (this.size == null) {
                try {
                    len = this.sock.input.readBytes(this.buf, 0, this.bufsize);
                    this.output.writeBytes(this.buf, 0, len);
                } catch (var10:Dynamic) {
                    check = Std.is(var10, haxe.io.Eof);
                    if (check) {
                        var10;
                        return true;
                    }
                    throw var10;
                }
            } else {
                if (cast(this.size, Int) > 0) {
                    sockInput = this.sock.input;
                    buf2 = this.buf;
                    if (this.bufsize < cast(this.size, Int)) {
                        var39 = this.bufsize;
                    } else {
                        var39 = cast(this.size, Int);
                    }
                    len = sockInput.readBytes(buf2, 0, var39);
                    this.output.writeBytes(this.buf, 0, len);
                    size2 = cast(this.size, Int);
                    this.size = size2 - len;
                }
                if (cast(this.size, Int) <= 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public function readChunk(chunk_re: EReg, api: haxe.io.Output, buf: haxe.io.Bytes, len: Int): Bool {
        var b: haxe.io.BytesBuffer;
        var chunk_buf2: haxe.io.Bytes;
        var p: { var len: Int; var pos: Int; };
        var cstr: String;
        if (this.chunk_size == null) {
            if (this.chunk_buf != null) {
                b = new haxe.io.BytesBuffer();
                chunk_buf2 = this.chunk_buf;
                (@:privateAccess b.__add((@:privateAccess chunk_buf2.b), 0, chunk_buf2.length));
                if (len < 0 || buf.length < len) {
                    throw haxe.io.Error.OutsideBounds;
                }
                (@:privateAccess b.__add((@:privateAccess buf.b), 0, len));
                buf = b.getBytes();
                len += this.chunk_buf.length;
                this.chunk_buf = null;
            }
            var bufStr: String = buf.toString();
            var crlfIdx: Int = bufStr.indexOf("\r\n", null);
            if (crlfIdx > 0 && chunk_re.match(bufStr.substr(0, crlfIdx + 2))) {
                p = chunk_re.matchedPos();
                if (len >= p.len) {
                    cstr = chunk_re.matched(1);
                    this.chunk_size = Std.parseInt("0x" + cstr);
                    if (cstr == "0") {
                        this.chunk_size = null;
                        this.chunk_buf = null;
                        return false;
                    }
                    len -= p.len;
                    return this.readChunk(chunk_re, api, buf.sub(p.len, len), len);
                }
            }
            if (len > 10) {
                AsyncHttp.WORKER.onError(this, HttpError.ProtocolError("Invalid chunk"));
                return false;
            }
            this.chunk_buf = buf.sub(0, len);
            return true;
        }
        if (len < cast(this.chunk_size, Int)) {
            var chunk_size2: Int = cast(this.chunk_size, Int);
            this.chunk_size = chunk_size2 - len;
            api.writeBytes(buf, 0, len);
            return true;
        }
        var var69: Int = cast(this.chunk_size, Int) + 2;
        if (len >= var69) {
            if (cast(this.chunk_size, Int) > 0) {
                api.writeBytes(buf, 0, cast(this.chunk_size, Int));
            }
            var var77: Int = len - var69;
            len = var77;
            this.chunk_size = null;
            if (var77 == 0) {
                return true;
            }
            return this.readChunk(chunk_re, api, buf.sub(var69, len), len);
        }
        if (cast(this.chunk_size, Int) > 0) {
            api.writeBytes(buf, 0, cast(this.chunk_size, Int));
        }
        var chunk_size3: Int = cast(this.chunk_size, Int);
        this.chunk_size = chunk_size3 - len;
        return true;
    }

    public function resolveUrl(u: String): String {
        var ref: String;
        if (u.charCodeAt(0) == 47) {
            if (u.charCodeAt(1) == 47) {
                return this.url.substr(0, this.url.indexOf(":", null)) + ":" + u;
            }
            return this.url.substr(0, this.url.indexOf("/", 8)) + u;
        }
        if (u.charCodeAt(0) == 63) {
            var p: Int = this.url.lastIndexOf("?", null);
            if (p < 0) {
                ref = this.url;
            } else {
                ref = this.url.substr(0, p);
            }
            return ref + "?" + u;
        }
        if (AsyncHttp.REG_ABSOLUTE.match(u)) {
            return u;
        }
        return this.url.substr(0, this.url.lastIndexOf("/", null) + 1) + u;
    }

    public function close(): Void {
        if (this.sock != null) {
            try {
                this.sock.close();
            } catch (var3:Dynamic) {
            }
        }
        this.closed = true;
    }

    public dynamic function onProgress(read: Bool, doneSize: Int, totalSize: Int): Void {
    }

    public dynamic function onError(e: HttpError): Void {
        throw e;
    }

    public dynamic function onStatus(status: Int): Void {
    }

    public dynamic function onRedirect(url: String): Void {
    }

    public dynamic function onData(data: haxe.io.Bytes): Void {
    }
}

enum __ClosureCtx_19653 {
    Ctx(arg0: AsyncHttp, arg1: String);
}

@:native("libs._AsyncHttp.AsyncHttpWorker")
class AsyncHttpWorker {
    public var queue: haxe.ds.List<Dynamic>;
    public var actives: haxe.ds.List<AsyncHttp>;
    public var waitRead: Array<sys.net.Socket>;
    public var waitWrite: Array<sys.net.Socket>;
    public var callbacks: haxe.ds.List<Dynamic>;

    public function new() {
        this.queue = new haxe.ds.List<Dynamic>();
        this.actives = new haxe.ds.List<AsyncHttp>();
        this.waitRead = ([] : Array<sys.net.Socket>);
        this.waitWrite = ([] : Array<sys.net.Socket>);
        this.callbacks = new haxe.ds.List<Dynamic>();
        haxe.MainLoop.add(this.mainUpdate);
    }

    public function add(req: AsyncHttp): Void {
        this.queue.add(req);
    }

    public function mainUpdate(): Void {
        this.update();
        this.runCallbacks();
        this.startNewRequests();
    }

    public function runCallbacks(): Void {
        var cb: (Void -> Void);
        while (true) {
            cb = this.callbacks.pop();
            if (cb == null) {
                break;
            }
            cb();
        }
    }

    public function update(): Void {
        var var6: Dynamic = null;
        var req: AsyncHttp;
        var now: Float = Sys.time();
        var var3 = (@:privateAccess this.actives.h);
        while (var3 != null) {
            var6 = var3.item;
            req = var6;
            var next2 = var3.next;
            var3 = var3.next;
            if (req.cancelled) {
                this.closeReq(req);
            } else {
                if (req.timeout > 0.0 && cast(req.started, Float) + req.timeout < now) {
                    this.onError(req, HttpError.NetworkError("Timeout"));
                } else {
                    if (req.idleTimeout > 0.0 && req.lastActive + req.idleTimeout < now) {
                        this.onError(req, HttpError.NetworkError("IdleTimeout"));
                    }
                }
            }
        }
        if (this.waitRead.length > 0 || this.waitWrite.length > 0) {
            var res: { var others: Array<Dynamic>; var read: Array<Dynamic>; var write: Array<Dynamic>; } = sys.net.Socket.select(cast this.waitRead, cast this.waitWrite, ([] : Array<sys.net.Socket>), cast 0);
            if (res.read != null) {
                for (s in res.read) {
                    try {
                        var6 = s.custom;
                        (var6 : AsyncHttp).doRead();
                        continue;
                    } catch (var6:Dynamic) {
                        this.onError(s.custom, HttpError.InternalError(Std.string(var6)));
                        continue;
                    }
                }
            }
            if (res.write != null) {
                for (s in res.write) {
                    try {
                        var6 = s.custom;
                        (var6 : AsyncHttp).doWrite();
                        continue;
                    } catch (var6:Dynamic) {
                        this.onError(s.custom, HttpError.InternalError(Std.string(var6)));
                        continue;
                    }
                }
            }
        }
        this.startNewRequests();
    }

    public function startNewRequests(): Void {
        var req: AsyncHttp;
        while (true) {
            var pop2: Dynamic = this.queue.pop();
            req = pop2;
            if (req == null) {
                break;
            }
            try {
                req.doStart();
                this.actives.add(req);
                continue;
            } catch (pop2:Dynamic) {
                this.onError(req, HttpError.ProtocolError(Std.string(pop2)));
                continue;
            }
        }
    }

    public function wantWrite(req: AsyncHttp): Void {
        this.waitRead.remove(req.sock);
        this.waitWrite.push(req.sock);
    }

    public function wantRead(req: AsyncHttp): Void {
        this.waitWrite.remove(req.sock);
        this.waitRead.push(req.sock);
    }

    public function closeReq(req: AsyncHttp): Void {
        req.close();
        this.actives.remove(req);
        this.waitRead.remove(req.sock);
        this.waitWrite.remove(req.sock);
    }

    public function onError(req: AsyncHttp, error: HttpError): Void {
        this.closeReq(req);
        this.callbacks.add(() -> {
        if (!req.cancelled) {
            req.onError(error);
        }
        req.cancelled = true;
        return;
    });
    }

    public function onStatus(req: AsyncHttp, status: Int): Void {
        this.callbacks.add(() -> req.onStatus(status));
    }

    public function onProgress(req: AsyncHttp, read: Bool, done: Int, total: Int, force: Null<Bool> = false): Void {
        var now: Float = Sys.time();
        if (cast(force, Bool) || req.lastProgress + 0.03333333333333333 < now) {
            req.lastProgress = now;
            this.callbacks.add(() -> {
        if (!req.cancelled) {
            req.onProgress(read, done, total);
        }
        return;
    });
        }
    }

    public function onComplete(req: AsyncHttp): Void {
        var k1: String;
        this.closeReq(req);
        if (req.status == 301 || req.status == 302) {
            var redirect: String = null;
            var k: { function hasNext(): Bool; function next(): String; } = req.responseHeaders.keys();
            while (k.hasNext()) {
                k1 = k.next();
                if (k1.toLowerCase() == "location") {
                    redirect = req.responseHeaders.get(k1);
                    break;
                }
            }
            if (redirect == null) {
                this.callbacks.add(function() {
        if (!req.cancelled) {
            req.onError(HttpError.ProtocolError("Redirect Location missing"));
        }
    });
                return;
            }
            redirect = req.resolveUrl(redirect);
            this.callbacks.add((__anon_33623).bind(__ClosureCtx_19653.Ctx(req, redirect)));
        }
        if (cast(req.status, Int) >= 200 && cast(req.status, Int) < 400) {
            this.callbacks.add(function() {
        if (!req.cancelled) {
            req.onData(req.responseData);
        }
    });
        } else {
            this.callbacks.add(function() {
        var var7: String;
        if (!req.cancelled) {
            var reqOnError: ((HttpError) -> Void) = req.onError;
            var reqStatus: Null<Int> = req.status;
            if (reqStatus == null) {
                var7 = null;
            } else {
                var7 = Std.string(reqStatus);
            }
            reqOnError(HttpError.ServerError("Http Status#" + var7));
        }
        req.cancelled = true;
    });
        }
    }

    public static function __anon_33623(req: __ClosureCtx_19653): Void {
        if (!(switch (req) { case __ClosureCtx_19653.Ctx(__param, _): __param; }).cancelled) {
            (switch (req) { case __ClosureCtx_19653.Ctx(__param, _): __param; }).onRedirect((switch (req) { case __ClosureCtx_19653.Ctx(_, __param): __param; }));
        }
    }
}
