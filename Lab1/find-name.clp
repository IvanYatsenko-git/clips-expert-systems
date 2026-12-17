(defrule find-name
   (person (name Iryna Bondar) (age ?age))
   =>
   (printout t "Found by name: Iryna Bondar, " ?age crlf))
