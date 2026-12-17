(deftemplate shrub
   (slot name)
   (multislot properties))

(deftemplate wanted
   (slot property))

(deftemplate found
   (slot name))

(deffacts shrubs
   (shrub (name tree-hydrangea)
          (properties urban-tolerant container fast-growing))
   (shrub (name oleander)
          (properties container))
   (shrub (name bayberry)
          (properties cold-hardy shade-tolerant drought-tolerant wet-soil))
   (shrub (name honeysuckle)
          (properties urban-tolerant easy-to-grow fast-growing))
   (shrub (name gardenia)
          (properties drought-tolerant urban-tolerant container easy-to-grow fast-growing))
   (shrub (name common-juniper)
          (properties cold-hardy drought-tolerant acid-soil urban-tolerant))
   (shrub (name sweet-pepperbush)
          (properties cold-hardy shade-tolerant wet-soil acid-soil))
   (shrub (name tatarian-dogwood)
          (properties cold-hardy shade-tolerant wet-soil easy-to-grow fast-growing))
   (shrub (name japanese-aucuba)
          (properties shade-tolerant container))
   (shrub (name canadian-rhododendron)
          (properties cold-hardy drought-tolerant)))

(defrule suitable-shrub
   (shrub (name ?n) (properties $?props))
   (forall (wanted (property ?p))
           (test (member$ ?p $?props)))
   =>
   (assert (found (name ?n)))
   (printout t "Suitable shrub: " ?n crlf))

(defrule nothing-found
   (declare (salience -10))
   (exists (wanted (property ?)))
   (not (found))
   =>
   (printout t "No shrub has all the required characteristics." crlf))
