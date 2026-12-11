# Dialog Child Calls Tests - basic #

Summary: dialog - dlg_child_new_call() and BYE to the child when the parent ends

Following tests are done:

  * run kamailio with kamailio-tdlgch0001.cfg, place a call with sipp and test if:
    * dlg_child_new_call() sends the INVITE and stores the handle of the child
    * two child calls of one dialog can exist at the same time
    * each answered child gets the ACK and, when the parent ends, one BYE
