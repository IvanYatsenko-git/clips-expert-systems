(deffunction say ($?words)
   (printout t (implode$ ?words) "." crlf))

(defrule father-sentence
   (declare (salience 90))
   (father-of (father ?f) (child ?c))
   =>
   (say The father of ?c is ?f))

(defrule mother-sentence
   (declare (salience 80))
   (mother-of (mother ?m) (child ?c))
   =>
   (say The mother of ?c is ?m))

(defrule parents-sentence
   (declare (salience 70))
   (parents-of (child ?c) (parents ?p1 ?p2))
   =>
   (say The parents of ?c are ?p1 and ?p2))

(defrule father-role
   (declare (salience 60))
   (father-of (father ?f))
   (role (person ?f) (role ?r))
   =>
   (say ?f is a ?r))

(defrule mother-role
   (declare (salience 50))
   (mother-of (mother ?m))
   (role (person ?m) (role ?r))
   =>
   (say ?m is a ?r))

(defrule child-role
   (declare (salience 40))
   (father-of (child ?c))
   (role (person ?c) (role ?r))
   =>
   (say ?c is a ?r))

(defrule father-gender
   (declare (salience 30))
   (father-of (father ?f))
   (gender (person ?f) (sex ?s))
   =>
   (say ?f is a ?s))

(defrule mother-gender
   (declare (salience 20))
   (mother-of (mother ?m))
   (gender (person ?m) (sex ?s))
   =>
   (say ?m is a ?s))

(defrule child-gender
   (declare (salience 10))
   (father-of (child ?c))
   (gender (person ?c) (sex ?s))
   =>
   (say ?c is a ?s))
