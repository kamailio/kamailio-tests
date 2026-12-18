#!/usr/bin/env python3
"""Exercise TCP Content-Length folding through the running Kamailio instance."""

import socket
import time


ADDRESS = ("127.0.0.1", 5060)
BODY = b"0123456789"


def request(number, length_header, eol=b"\r\n"):
    headers = (
        b"OPTIONS sip:127.0.0.1:5060 SIP/2.0" + eol
        + b"Via: SIP/2.0/TCP 127.0.0.1:5099;branch=z9hG4bK-cl-"
        + str(number).encode() + b";rport" + eol
        + b"From: <sip:tester@example.org>;tag=cl-"
        + str(number).encode() + eol
        + b"To: <sip:tester@example.org>" + eol
        + b"Call-ID: cl-" + str(number).encode() + b"@example.org" + eol
        + b"CSeq: 1 OPTIONS" + eol
        + length_header + eol
    )
    return headers + eol + BODY


def connect():
    for _ in range(50):
        try:
            connection = socket.create_connection(ADDRESS, timeout=1)
            connection.settimeout(2)
            return connection
        except OSError:
            time.sleep(0.1)
    raise AssertionError("Kamailio did not listen on TCP port 5060")


def exchange(name, chunks, expected_replies):
    with connect() as connection:
        for chunk in chunks:
            connection.sendall(chunk)
            time.sleep(0.02)
        reply = b""
        try:
            while expected_replies == 0 or reply.count(b"SIP/2.0 200") < expected_replies:
                part = connection.recv(4096)
                if not part:
                    break
                reply += part
        except socket.timeout:
            pass
    count = reply.count(b"SIP/2.0 200")
    if count != expected_replies or b"SIP/2.0 500" in reply:
        raise AssertionError(f"{name}: expected {expected_replies} OK replies, got {reply!r}")
    print(f"PASS: {name}")


plain = request(1, b"Content-Length: 10")
exchange("plain value", [plain], 1)

folded = request(2, b"Content-Length:\r\n 10")
marker = folded.index(b"Content-Length:\r\n 10")
exchange(
    "folded value across TCP writes",
    [folded[:marker + 16], folded[marker + 16:marker + 18], folded[marker + 18:]],
    1,
)

exchange(
    "multiple folded whitespace lines",
    [request(3, b"Content-Length:\r\n \t\r\n 10\r\n \t")],
    1,
)
exchange("compact header", [request(4, b"l:\r\n 10")], 1)
exchange("two requests on one connection", [plain + request(5, b"Content-Length:\r\n 10")], 2)

exchange("reject split digits", [request(6, b"Content-Length: 1\r\n 0")], 0)
exchange("reject non-whitespace suffix", [request(7, b"Content-Length: 10 x")], 0)
