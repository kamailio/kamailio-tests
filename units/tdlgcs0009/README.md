# Dialog CSeq Tracking Tests - authentication with uac_auth() #

Summary: dialog - CSeq tracking after uac_auth(), followed by dlg_req_within()

Following tests are done:

  * run kamailio with kamailio-tdlgcs0009.cfg, place a call with sipp and let the callee
    challenge the INVITE, which kamailio answers with uac_auth(). The
    sipp scenarios check the CSeq numbers on both sides:
    * the authenticated INVITE and its ACK use the increased CSeq
    * a request generated with dlg_req_within() follows them
    * the BYE of the caller is numbered after both
    * the replies reach the caller with the CSeq numbers it has used
