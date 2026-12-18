# TCP Content-Length folding

Summary: TCP framing and SIP parsing agree on folded Content-Length values

This unit sends SIP OPTIONS requests over TCP with Content-Length values on
folded lines. It verifies that a normal value, a value folded before its digits,
multiple folded whitespace lines, and the compact `l` form produce a 200 reply
only when Kamailio sees the expected ten-byte body. It also checks that digits
split across lines and non-whitespace after the number do not produce a reply.

The client sends one valid request in several TCP writes, then sends two valid
requests on a single connection to exercise streaming and message boundaries.
