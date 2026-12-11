#!/usr/bin/env python3
"""Stand-in for rtpengine, for units which need no media.

Speaks enough of the ng protocol for the rtpengine module and writes one line
per command to the log file given as first argument. The subscription offers two
audio streams, one per party, with the media ports 20000 and 20002.

usage: rtpengine_mock.py <logfile> [port]
"""

import socket
import sys


def decode(data, pos=0):
    c = data[pos:pos + 1]
    if c == b"i":
        end = data.index(b"e", pos)
        return int(data[pos + 1:end]), end + 1
    if c in (b"l", b"d"):
        items = []
        pos += 1
        while data[pos:pos + 1] != b"e":
            item, pos = decode(data, pos)
            items.append(item)
        if c == b"l":
            return items, pos + 1
        return dict(zip(items[::2], items[1::2])), pos + 1
    colon = data.index(b":", pos)
    end = colon + 1 + int(data[pos:colon])
    return data[colon + 1:end].decode("utf-8", "replace"), end


def encode(value):
    if isinstance(value, int):
        return b"i%de" % value
    if isinstance(value, str):
        raw = value.encode()
        return b"%d:%s" % (len(raw), raw)
    if isinstance(value, list):
        return b"l" + b"".join(encode(v) for v in value) + b"e"
    return b"d" + b"".join(
        encode(k) + encode(v) for k, v in sorted(value.items())) + b"e"


def offer_sdp():
    sdp = ("v=0\r\no=mock 1 1 IN IP4 127.0.0.1\r\ns=-\r\n"
           "c=IN IP4 127.0.0.1\r\nt=0 0\r\n")
    for label, port in ((1, 20000), (2, 20002)):
        sdp += ("m=audio %d RTP/AVP 0\r\na=label:%d\r\na=sendonly\r\n"
                % (port, label))
    return sdp


def main():
    logfile = sys.argv[1]
    port = int(sys.argv[2]) if len(sys.argv) > 2 else 7722
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.bind(("127.0.0.1", port))
    subscriptions = 0
    # the module repeats a request when the reply is late
    replies = {}

    with open(logfile, "w") as log:
        while True:
            data, peer = sock.recvfrom(65535)
            cookie, _, payload = data.partition(b" ")
            if cookie in replies:
                sock.sendto(replies[cookie], peer)
                continue
            request, _ = decode(payload)
            command = request.get("command", "")
            reply = {"result": "ok"}

            if command == "ping":
                reply = {"result": "pong"}
            elif command in ("offer", "answer"):
                reply["sdp"] = request.get("sdp", "")
            elif command == "subscribe request":
                subscriptions += 1
                tags = request.get("from-tags", [])
                reply["to-tag"] = "mocksub%d" % subscriptions
                reply["sdp"] = offer_sdp()
                reply["tag-medias"] = [
                    {"tag": tag,
                     "medias": [{"index": 1, "type": "audio",
                                 "label": str(i + 1)}]}
                    for i, tag in enumerate(tags)]

            if command != "ping":
                flags = request.get("flags", [])
                media = [line for line in request.get("sdp", "").splitlines()
                         if line.startswith("m=")]
                log.write("%s call-id=%s from-tags=%d to-tag=%s flags=%s "
                          "media=%s\n"
                          % (command, request.get("call-id", ""),
                             len(request.get("from-tags", [])),
                             reply.get("to-tag", request.get("to-tag", "")),
                             ",".join(str(f) for f in flags), "|".join(media)))
                log.flush()

            replies[cookie] = cookie + b" " + encode(reply)
            sock.sendto(replies[cookie], peer)


if __name__ == "__main__":
    main()
