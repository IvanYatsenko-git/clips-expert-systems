(defrule find-men
   (person (name $?name) (age ?age) (sex male))
   =>
   (printout t "Man: " (implode$ ?name) ", " ?age crlf))
