# SIPREC Tests - failover #

Summary: siprec - event_route[siprec:failed] and recording with another server

Following tests are done:

  * run kamailio with kamailio-tsiprc0002.cfg and a mock rtpengine, place a call with
    sipp and test if:
    * the event route runs when the recording server rejects the INVITE
    * $siprec() gives status, reason, timeout, attempt and URI of the failed attempt
    * the failed subscription is removed from rtpengine
    * a second server can be used from the event route, with the metadata kept
    * a field set again in the event route replaces the one of the first attempt

Requires the siprec module.
