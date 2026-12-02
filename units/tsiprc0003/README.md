# SIPREC Tests - unsendable INVITE and stopping #

Summary: siprec - send failure and stopping a recording during the call

Following tests are done:

  * run kamailio with kamailio-tsiprc0003.cfg and a mock rtpengine, place a call with
    sipp and test if:
    * a recording server which cannot be resolved is reported as 503 Send Failure
    * the recording can be started with another server from the event route
    * dlg_child_bye() of $dlg_var(siprec_child) stops the recording, the call goes on
    * no further BYE is sent to the recording server when the call ends

Requires the siprec module.
