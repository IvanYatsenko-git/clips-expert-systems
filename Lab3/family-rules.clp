(defrule father-sentence
   (declare (salience 90))
   (father-of (father ?f) (child ?c))
   =>
   (printout t "The father of " ?c " is " ?f "." crlf))

(defrule mother-sentence
   (declare (salience 80))
   (mother-of (mother ?m) (child ?c))
   =>
   (printout t "The mother of " ?c " is " ?m "." crlf))

(defrule parents-sentence
   (declare (salience 70))
   (parents-of (child ?c) (parents ?p1 ?p2))
   =>
   (printout t "The parents of " ?c " are " ?p1 " and " ?p2 "." crlf))

(defrule father-role
   (declare (salience 60))
   (father-of (father ?f))
   (role (person ?f) (role ?r))
   =>
   (printout t ?f " is a " ?r "." crlf))

(defrule mother-role
   (declare (salience 50))
   (mother-of (mother ?m))
   (role (person ?m) (role ?r))
   =>
   (printout t ?m " is a " ?r "." crlf))

(defrule child-role
   (declare (salience 40))
   (father-of (child ?c))
   (role (person ?c) (role ?r))
   =>
   (printout t ?c " is a " ?r "." crlf))

(defrule father-gender
   (declare (salience 30))
   (father-of (father ?f))
   (gender (person ?f) (sex ?s))
   =>
   (printout t ?f " is a " ?s "." crlf))

(defrule mother-gender
   (declare (salience 20))
   (mother-of (mother ?m))
   (gender (person ?m) (sex ?s))
   =>
   (printout t ?m " is a " ?s "." crlf))

(defrule child-gender
   (declare (salience 10))
   (father-of (child ?c))
   (gender (person ?c) (sex ?s))
   =>
   (printout t ?c " is a " ?s "." crlf))
