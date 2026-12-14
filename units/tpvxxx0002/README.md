# pv - {s.replace} Tests #

Summary: pv - {s.replace} with a search string that is empty or not

Following tests are done:

  * run kamailio with kamailio-tpvxxx0002.cfg, where the first worker runs the
  {s.replace} transformation for 9 values and logs one line for each:
    * a search string that is not empty, given as text and as a variable,
    with and without a match, and with an empty replacement
    * an empty search string, given as text or as a variable, makes the
    transformation fail, for a value with and without a comma
