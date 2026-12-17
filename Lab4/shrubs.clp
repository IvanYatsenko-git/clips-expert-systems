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

(deffunction count-wanted ()
   (length$ (find-all-facts ((?w wanted)) TRUE)))

(deffunction has-all-wanted ($?props)
   (bind ?result TRUE)
   (do-for-all-facts ((?w wanted)) TRUE
      (if (not (member$ ?w:property ?props))
         then (bind ?result FALSE)))
   (return ?result))

(deffunction print-shrub (?name $?props)
   (printout t "Suitable shrub: " ?name crlf)
   (printout t "   characteristics: " (implode$ ?props) crlf))

(defrule suitable-shrub
   (search)
   (shrub (name ?n) (properties $?props))
   (test (has-all-wanted $?props))
   =>
   (assert (found (name ?n)))
   (print-shrub ?n $?props))

(defrule nothing-found
   (declare (salience -10))
   (search)
   (not (found))
   =>
   (printout t "No shrub has all " (count-wanted) " required characteristics." crlf))
