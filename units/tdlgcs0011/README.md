# Dialog CSeq Tracking Tests - consecutive requests without tracking #

Summary: dialog - consecutive dlg_req_within() requests get their own CSeq on both sides

Following tests are done:

  * run kamailio with kamailio-tdlgcs0011.cfg, place a call with sipp and send two requests
    to the callee and two to the caller with dlg_req_within(), with
    track_cseq_updates disabled. The
    sipp scenarios check the CSeq numbers on both sides:
    * the two requests sent to one side have consecutive CSeq numbers
