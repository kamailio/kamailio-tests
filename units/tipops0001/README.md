# ipops - is_in_subnet() Tests #

Summary: ipops - is_in_subnet() with valid and malformed subnets

Following tests are done:

  * run kamailio with kamailio-tipops0001.cfg, where the first worker calls
  is_in_subnet() for 31 address and subnet pairs and logs one line for each:
    * IPv4 and IPv6 subnets, single addresses and comma-separated lists
    * a subnet with a malformed or out-of-range netmask ("/x", "/", "/8x",
    "/-1", "/33", "/129" and others) matches no address
    * the other items of a list are still checked when one is malformed
