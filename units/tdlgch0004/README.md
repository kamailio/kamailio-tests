# Dialog Child Calls Tests - answer after the parent ended #

Summary: dialog - child call answered after its parent ended

Following tests are done:

  * run kamailio with kamailio-tdlgch0004.cfg, place a call with sipp and test if:
    * a ringing child call is not cancelled when the parent ends
    * when it is answered later it gets the ACK and right after it the BYE
