// This file has been completely decompiled.
package libs;

import format.gz.Reader;
import libs.HttpError;

class AsyncHttp {
    public static var DEFAULT_IDLE_TIMEOUT: Float = 0.0;
    public static var DEFAULT_TIMEOUT: Float = 0.0;
    public static var WORKER: AsyncHttpWorker;

    public static function getWorker(): AsyncHttpWorker {
        if (AsyncHttp.WORKER == null) {
            AsyncHttp.WORKER = new AsyncHttpWorker();
        }
        return AsyncHttp.WORKER;
    }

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


    public function setParameter(param: String, value: String): AsyncHttp {
        if (this.started != null) {
            throw "started";
        }
        var params2: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; } = this.params;
        var var8: (({ var param: String; var value: String; }) -> Bool) = (p) -> p.param != param;
        var var9: ((Dynamic) -> Bool);
        var9 = var8;
        this.params = Lambda.filter(params2, var9);
        this.params.push({ param: param, value: value });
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
        this.lastActive = Sys.time();
        this.responseData = null;
        var url_regexp: EReg = new EReg("^(https?://)?([a-zA-Z\\.0-9_-]+)(:[0-9]+)?(.*)$", "");
        if (!url_regexp.match(this.url)) {
            AsyncHttp.WORKER.onError(this, HttpError.ProtocolError("Invalid URL"));
            return;
        }
        this.host=url_regexp.matched(2);var request=url_regexp.matched(4);
        if (request == "") {
            request = "/";
            this.url = this.url + "/";
        }
        this.secure=url_regexp.matched(1)=="https://";
        var portString=url_regexp.matched(3);
        this.port = portString==null || portString=="" ? (this.secure?443:80) : cast(Std.parseInt(portString.substr(1,portString.length-1)),Int);
        var var18: sys.net.Socket = (this.secure ? new sys.ssl.Socket() : new sys.net.Socket());
        this.sock = var18;
        this.sock.custom = this;
        this.sock.setBlocking(false);
        this.sock.setFastSend(true);
        this.multipart = this.file != null;
        this.boundary = null;
        var uri: String = null;
        var p: { var param: String; var value: String; };
        if (this.multipart) {
            this.post = true;
            this.boundary=Std.string(Std.random(1000))+Std.string(Std.random(1000))+Std.string(Std.random(1000))+Std.string(Std.random(1000));while(this.boundary.length<38) this.boundary="-"+this.boundary;
            var b: StringBuf = new StringBuf();
            for(p in (cast this.params:Array<{var param:String;var value:String;}>)){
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
            for(p in (cast this.params:Array<{var param:String;var value:String;}>)){
                if (uri == null) {
                    uri = "";
                } else {
                    uri = uri + "&";
                }
                uri+=StringTools.urlEncode(p.param)+"="+StringTools.urlEncode(p.value);
            }
        }
        var b1: haxe.io.BytesBuffer = new haxe.io.BytesBuffer();
        if(this.method!=null){
            b1.addString(this.method);
            b1.addString(" ");
        }else if(this.post)b1.addString("POST ");else b1.addString("GET ");
        b1.addString(request);
        if(!this.post && uri!=null){
            if(request.indexOf("?",0)>=0)b1.addString("&");else b1.addString("?");
            b1.addString(uri);}
        b1.addString(" HTTP/1.1\r\nHost: "+this.host+"\r\n");
        var clength=0;
        if(this.postData!=null){
            clength=this.postData.length;b1.addString("Content-Length: "+clength+"\r\n");
        }else if(this.post && uri!=null){
            if(this.multipart||!Lambda.exists(this.headers,h->h.header=="Content-Type")){
                b1.addString("Content-Type: ");
                if(this.multipart){b1.addString("multipart/form-data; boundary=");b1.addString(this.boundary);}
                else b1.addString("application/x-www-form-urlencoded");b1.addString("\r\n");}
            if(this.multipart){clength=uri.length+this.file.size+this.boundary.length+6;
                b1.addString("Content-Length: "+clength+"\r\n");}
            else{clength=uri.length;b1.addString("Content-Length: "+clength+"\r\n");}}
        b1.addString("Connection: close\r\n");
        if(!Lambda.exists(this.headers,h->h.header.toLowerCase()=="accept-encoding"))this.headers.push({header:"Accept-Encoding",value:"gzip, deflate"});
        for(h in (cast this.headers:Array<{var header:String;var value:String;}>)){
            b1.addString(h.header);b1.addString(": ");b1.addString(h.value);b1.addString("\r\n");}
        b1.addString("\r\n");
        if(this.postData!=null)b1.add(this.postData);else if(this.post && uri!=null)b1.addString(uri);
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
        try {
            this.sock.connect(host, this.port);
        } catch (var8:haxe.io.Error) {
            if (var8 != haxe.io.Error.Blocked) {
                AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var8)));
                return;
            }
        } catch (var2:Dynamic) {
            if (Std.string(var2) != "Blocking") {
                AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var2)));
                return;
            }
        }
        this.handshaking = this.secure;
        AsyncHttp.WORKER.wantWrite(this);
    }

    public function doWrite(): Void {
        this.lastActive = Sys.time();
        if (this.secure && this.handshaking) {
            try {
                (cast this.sock : sys.ssl.Socket).handshake();
            } catch (var8:haxe.io.Error) {
                if (var8 != haxe.io.Error.Blocked) {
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
        } catch (var39:haxe.io.Error) {
            if (var39 != haxe.io.Error.Blocked) {
                AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var39)));
            }
        } catch (var4:Dynamic) {
            AsyncHttp.WORKER.onError(this, HttpError.ProtocolError(Std.string(var4)));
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
                var bound: haxe.io.Bytes;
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
                    var dat = this.output.getBytes();
                    AsyncHttp.WORKER.onProgress(this, true, dat.length, dat.length, true);
                    var cencoding = this.cencoding;
                    if (cencoding != null) {
                        switch (cencoding) {
                            case "deflate":
                                dat = haxe.zip.Uncompress.run(dat, null);
                            case "gzip":
                                var read2 = (new Reader(new haxe.io.BytesInput(dat, 0, dat.length))).read();
                                dat = read2.data;
                            default:
                                throw "Invalid transfert encoding";
                        }
                    }
                    this.responseData = dat;
                }
                AsyncHttp.WORKER.onComplete(this);
            }
        } catch (var28:haxe.io.Error) {
            if (var28 != haxe.io.Error.Blocked) {
                AsyncHttp.WORKER.onError(this, HttpError.NetworkError(Std.string(var28)));
            }
        } catch (var2:Dynamic) {
            AsyncHttp.WORKER.onError(this, HttpError.ProtocolError(Std.string(var2)));
        }
        if (this.responseHeaders != null && !this.closed && (@:privateAccess this.output.b.pos) > 0) {
            AsyncHttp.WORKER.onProgress(this, true, (@:privateAccess this.output.b.pos), (this.size == null ? 0 : (@:privateAccess this.output.b.pos) + cast(this.size, Int)), null);
        }
    }

    public function readHeader(): Bool {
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
            var c: Int;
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
                    if (c == 10) {
                        if (this.buf.get(0) == 13) {
                            return true;
                        }
                        this.bufsize = 4;
                    } else if (c == 13) {
                        this.bufsize = 3;
                    } else {
                        this.bufsize = 4;
                    }
                case 3:
                    c = this.buf.get(2);
                    if (c == 10) {
                        if (this.buf.get(1) != 13) {
                            this.bufsize = 4;
                        } else {
                            if (this.buf.get(0) != 10) {
                                this.bufsize = 2;
                            } else {
                                return true;
                            }
                        }
                    } else if (c == 13) {
                        if (this.buf.get(1) == 10 && this.buf.get(0) == 13) {
                            this.bufsize = 3;
                        } else {
                            this.bufsize = 1;
                        }
                    } else {
                        this.bufsize = 4;
                    }
                case 4:
                    c = this.buf.get(3);
                    if (c == 10) {
                        if (this.buf.get(2) != 13) {
                            return false;
                        }
                        if (this.buf.get(1) == 10 && this.buf.get(0) == 13) {
                            return true;
                        }
                        this.bufsize = 2;
                    } else if (c == 13) {
                        if (this.buf.get(2) == 10 && this.buf.get(1) == 13) {
                            this.bufsize = 1;
                        } else {
                            this.bufsize = 3;
                        }
                    } else {
                        continue;
                    }
            }
        }
        return false;
    }

    public function parseHeader(): Void {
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
            var a: Array<String>;
            a = hline.split(": ");
            var hname: String;
            hname = a.shift();
            var hval: String = (a.length == 1 ? a[0] : a.join(": "));
            var rtrim2: String;
            rtrim2 = StringTools.rtrim(hval);
            hval = StringTools.ltrim(rtrim2);
            rh.set(hname, hval);
            var toLowerCase2: String;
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
        var len: Int;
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
                } catch (e: haxe.io.Eof) {
                    return true;
                }
            } else {
                if (this.size > 0) {
                    len = this.sock.input.readBytes(this.buf, 0, this.size <= this.bufsize ? this.size : this.bufsize);
                    this.output.writeBytes(this.buf, 0, len);
                    this.size = this.size - len;
                }
                if (this.size <= 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public function readChunk(chunk_re: EReg, api: haxe.io.Output, buf: haxe.io.Bytes, len: Int): Bool {
        if (this.chunk_size == null) {
            if (this.chunk_buf != null) {
                var b: haxe.io.BytesBuffer;
                b = new haxe.io.BytesBuffer();
                var chunk_buf2: haxe.io.Bytes;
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
                var p: { var len: Int; var pos: Int; };
                p = chunk_re.matchedPos();
                if (len >= p.len) {
                    var cstr: String;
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
        if (len < this.chunk_size) {
            this.chunk_size = this.chunk_size - len;
            api.writeBytes(buf, 0, len);
            return true;
        }
        var end: Int = this.chunk_size + 2;
        if (len >= end) {
            if (this.chunk_size > 0) {
                api.writeBytes(buf, 0, this.chunk_size);
            }
            var var77: Int = len - end;
            len = var77;
            this.chunk_size = null;
            if (var77 == 0) {
                return true;
            }
            return this.readChunk(chunk_re, api, buf.sub(end, len), len);
        }
        if (this.chunk_size > 0) {
            api.writeBytes(buf, 0, this.chunk_size);
        }
        this.chunk_size = this.chunk_size - len;
        return true;
    }

    public function resolveUrl(u: String): String {
        if (u.charCodeAt(0) == 47) {
            if (u.charCodeAt(1) == 47) {
                return this.url.substr(0, this.url.indexOf(":", null)) + ":" + u;
            }
            return this.url.substr(0, this.url.indexOf("/", 8)) + u;
        }
        if (u.charCodeAt(0) == 63) {
            var p: Int = this.url.lastIndexOf("?", null);
            var ref: String = (p < 0 ? this.url : this.url.substr(0, p));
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

    public dynamic function onData(data: haxe.io.Bytes): Void {
    }

    public dynamic function onRedirect(url: String): Void {
    }

    public dynamic function onStatus(status: Int): Void {
    }

    public dynamic function onError(e: HttpError): Void {
        throw e;
    }

    public dynamic function onProgress(read: Bool, doneSize: Int, totalSize: Int): Void {
    }
}

enum __ClosureCtx_19653 {
    Ctx(arg0: AsyncHttp, arg1: String);
}

@:native("libs._AsyncHttp.AsyncHttpWorker")
class AsyncHttpWorker {
    public var queue: haxe.ds.List<AsyncHttp>;
    public var actives: haxe.ds.List<AsyncHttp>;
    public var waitRead: Array<sys.net.Socket>;
    public var waitWrite: Array<sys.net.Socket>;
    public var callbacks: haxe.ds.List<Void -> Void>;

    public function new() {
        this.queue = new haxe.ds.List<AsyncHttp>();
        this.actives = new haxe.ds.List<AsyncHttp>();
        this.waitRead = ([] : Array<sys.net.Socket>);
        this.waitWrite = ([] : Array<sys.net.Socket>);
        this.callbacks = new haxe.ds.List<Void -> Void>();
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
        while (true) {
            var cb: (Void -> Void) = this.callbacks.pop();
            if (cb == null) {
                break;
            }
            cb();
        }
    }

    public function update(): Void {
        var now: Float = Sys.time();
        for (req in (cast this.actives : List<AsyncHttp>)) {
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
            var res = sys.net.Socket.select(cast this.waitRead, cast this.waitWrite, ([] : Array<sys.net.Socket>), cast 0);
            if (res.read != null) {
                for (s in res.read) {
                    try {
                        (s.custom : AsyncHttp).doRead();
                    } catch (err:Dynamic) {
                        this.onError(s.custom, HttpError.InternalError(Std.string(err)));
                    }
                }
            }
            if (res.write != null) {
                for (s in res.write) {
                    try {
                        (s.custom : AsyncHttp).doWrite();
                    } catch (err:Dynamic) {
                        this.onError(s.custom, HttpError.InternalError(Std.string(err)));
                    }
                }
            }
        }
        this.startNewRequests();
    }

    public function startNewRequests(): Void {
        while (true) {
            var req: AsyncHttp = this.queue.pop();
            if (req == null) {
                break;
            }
            try {
                req.doStart();
                this.actives.add(req);
            } catch (pop2:Dynamic) {
                this.onError(req, HttpError.ProtocolError(Std.string(pop2)));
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
        this.closeReq(req);
        if (req.status == 301 || req.status == 302) {
            var redirect: String = null;
            var k: { function hasNext(): Bool; function next(): String; } = req.responseHeaders.keys();
            while (k.hasNext()) {
                var k1: String = k.next();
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
            this.callbacks.add(function() {
        if (!req.cancelled) {
            req.onRedirect(redirect);
        }
    });
        }
        if (cast(req.status, Int) >= 200 && cast(req.status, Int) < 400) {
            this.callbacks.add(function() {
        if (!req.cancelled) {
            req.onData(req.responseData);
        }
    });
        } else {
            this.callbacks.add(function() {
        if (!req.cancelled) {
            req.onError(HttpError.ServerError("Http Status#" + req.status));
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
