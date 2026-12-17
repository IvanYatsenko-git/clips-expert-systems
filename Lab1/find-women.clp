(defrule find-women
   (person (name $?name) (age ?age) (sex female))
   =>
   (printout t "Woman: " (implode$ ?name) ", " ?age crlf))
