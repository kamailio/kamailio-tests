# Dialog CSeq Tracking Tests - early dialog and PRACK #

Summary: dialog - CSeq and RAck of a PRACK after dlg_req_within() in an early dialog

Following tests are done:

  * run kamailio with kamailio-tdlgcs0010.cfg, place a call with sipp and let the callee
    challenge the INVITE and send a reliable 183, on which kamailio sends a
    request with dlg_req_within(). The
    sipp scenarios check the CSeq numbers on both sides:
    * the generated request follows the authenticated INVITE
    * the PRACK of the caller is numbered after the generated request
    * its RAck carries the CSeq the INVITE was sent with
    * the ACK keeps the CSeq of the INVITE, the BYE follows the PRACK

Requires a dialog module which numbers and shifts requests of early dialogs.
