# Dialog Child Calls Tests - failures #

Summary: dialog - rejected child calls and invalid use of the child functions

Following tests are done:

  * run kamailio with kamailio-tdlgch0003.cfg, place a call with sipp and test if:
    * a rejected child call does not affect the parent call
    * dlg_child_req_within() and dlg_child_bye() return false for a rejected child and for invalid handles
    * dlg_child_req_within() refuses BYE, ACK and CANCEL
    * the other child of the same dialog still gets its BYE when the parent ends
