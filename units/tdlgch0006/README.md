# Dialog Child Calls Tests - Contact #

Summary: dialog - Contact of the INVITE sent by dlg_child_new_call()

Following tests are done:

  * run kamailio with kamailio-tdlgch0006.cfg, place a call with sipp and test if:
    * a Contact is added for the socket of Kamailio when the headers have none
    * a Contact given in the headers is kept and no other one is added

Requires a dialog module which makes the Contact header optional.
