# Dialog Child Calls Tests - requests from the script #

Summary: dialog - dlg_child_req_within() and dlg_child_bye()

Following tests are done:

  * run kamailio with kamailio-tdlgch0002.cfg, place a call with sipp and test if:
    * dlg_child_req_within() with 3, 4 and 5 parameters reaches the far end of the child
    * dlg_child_bye() ends the child with the extra headers, the parent goes on
    * both return false once the child is over
    * no second BYE is sent to the child when the parent ends
