(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot sex (allowed-values male female)))

(deffacts people
   (person (name Roman Koval) (age 20) (sex male))
   (person (name Iryna Bondar) (age 22) (sex female))
   (person (name Oleh Hryn) (age 21) (sex male)))
