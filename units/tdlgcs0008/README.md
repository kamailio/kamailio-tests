# Dialog CSeq Tracking Tests - ACK after a generated request #

Summary: dialog - ACK keeps the CSeq of its INVITE when a request is generated before it

Following tests are done:

  * run kamailio with kamailio-tdlgcs0008.cfg, place a call with sipp and send a request
    to the callee with dlg_req_within() when the 200 of the INVITE arrives. The
    sipp scenarios check the CSeq numbers on both sides:
    * the generated request is numbered after the INVITE
    * the ACK of the caller keeps the CSeq of the INVITE
    * the BYE of the caller is numbered after the generated request

Requires a dialog module which numbers and shifts requests of early dialogs.
