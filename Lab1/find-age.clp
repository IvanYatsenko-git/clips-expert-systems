(defrule find-age
   (person (name $?name) (age 21))
   =>
   (printout t "Found by age 21: " (implode$ ?name) crlf))
