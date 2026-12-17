(deftemplate sensor
   (slot id (type INTEGER) (range 1 10))
   (slot state (allowed-values ok faulty) (default ok)))

(deftemplate faulty-input
   (slot id (type INTEGER) (range 1 10)))

(deffacts sensors
   (sensor (id 1)) (sensor (id 2)) (sensor (id 3)) (sensor (id 4))
   (sensor (id 5)) (sensor (id 6)) (sensor (id 7)) (sensor (id 8))
   (sensor (id 9)) (sensor (id 10)))

(defrule set-faulty
   (declare (salience 10))
   ?in <- (faulty-input (id ?n))
   ?s <- (sensor (id ?n))
   =>
   (retract ?in)
   (modify ?s (state faulty)))

(defrule three-faulty-warning
   (sensor (id ?a) (state faulty))
   (sensor (id ?b&:(> ?b ?a)) (state faulty))
   (sensor (id ?c&:(> ?c ?b)) (state faulty))
   (not (warning-issued))
   =>
   (assert (warning-issued))
   (bind ?ids (create$))
   (do-for-all-facts ((?s sensor)) (eq ?s:state faulty)
      (bind ?ids (create$ ?ids ?s:id)))
   (printout t "WARNING: " (length$ ?ids) " sensors are faulty: "
      (implode$ (sort > ?ids)) crlf))

(defrule no-warning
   (declare (salience -10))
   (not (warning-issued))
   =>
   (bind ?ids (create$))
   (do-for-all-facts ((?s sensor)) (eq ?s:state faulty)
      (bind ?ids (create$ ?ids ?s:id)))
   (printout t "OK: only " (length$ ?ids) " faulty sensor(s): "
      (implode$ (sort > ?ids)) ", no warning." crlf))
