# SIPREC Tests - recording a call #

Summary: siprec - recording a call until it ends

Following tests are done:

  * run kamailio with kamailio-tsiprc0001.cfg and a mock rtpengine, place a call with
    sipp and test if:
    * siprec_start_recording() subscribes to both parties in rtpengine
    * the recording server gets an INVITE with the offered SDP and the metadata
    * To, From, Call-ID and Contact are generated and the given header is added
    * the $siprec() fields are used in the metadata, the callee gets the default
    * the answer of the recording server is handed to rtpengine
    * the recording server gets a BYE when the call ends

Requires the siprec module.
