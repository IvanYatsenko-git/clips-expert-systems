(deftemplate person
   (slot name)
   (slot age)
   (slot sex))

(deffacts people
   (person (name Roman) (age 20) (sex male))
   (person (name Iryna) (age 22) (sex female))
   (person (name Oleh) (age 21) (sex male)))
