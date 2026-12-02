# Dialog Child Calls Tests - parent of a child call #

Summary: dialog - dlg_child_get_parent() for requests from the far end of a child

Following tests are done:

  * run kamailio with kamailio-tdlgch0005.cfg, place a call with sipp and test if:
    * dlg_child_get_parent() makes the parent the current dialog and returns the handle of the child
    * it returns false for a dialog which is not a child call
    * a BYE from the far end of the child does not end the parent call
    * no BYE is sent back to the child when the parent ends later

Requires a dialog module which has dlg_child_get_parent().
