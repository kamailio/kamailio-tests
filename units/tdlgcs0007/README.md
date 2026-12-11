# Dialog CSeq Tracking Tests - requests to the callee #

Summary: dialog - track_cseq_updates shifts caller requests behind dlg_req_within() ones

Following tests are done:

  * run kamailio with kamailio-tdlgcs0007.cfg, place a call with sipp and send two requests
    to the callee with dlg_req_within() after an INFO of the caller. The
    sipp scenarios check the CSeq numbers on both sides:
    * the generated requests follow the INFO, each with its own CSeq
    * a later INFO and the BYE of the caller are numbered after them
    * the replies reach the caller with the CSeq numbers it has used
