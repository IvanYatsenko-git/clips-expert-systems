(deftemplate ako
   (slot subclass)
   (slot superclass))

(deftemplate is-a
   (slot instance)
   (slot class))

(deffacts computer-network
   (ako (subclass general-purpose-computer) (superclass computing-system))
   (ako (subclass dedicated-computer) (superclass computing-system))
   (ako (subclass uniprocessor-computer) (superclass computing-system))
   (ako (subclass multiprocessor-computer) (superclass computing-system))
   (ako (subclass supercomputer) (superclass general-purpose-computer))
   (ako (subclass supercomputer) (superclass multiprocessor-computer))
   (ako (subclass mainframe) (superclass general-purpose-computer))
   (ako (subclass mainframe) (superclass multiprocessor-computer))
   (ako (subclass microcomputer) (superclass general-purpose-computer))
   (ako (subclass single-board-computer) (superclass microcomputer))
   (ako (subclass single-chip-computer) (superclass dedicated-computer))
   (is-a (instance Frontier) (class supercomputer))
   (is-a (instance IBM-z16) (class mainframe))
   (is-a (instance IBM-PC-5150) (class microcomputer))
   (is-a (instance IBM-PC-5150) (class uniprocessor-computer))
   (is-a (instance Raspberry-Pi-4) (class single-board-computer))
   (is-a (instance ATmega328P) (class single-chip-computer)))
