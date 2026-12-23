#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.logic.system.hardware.components.linux

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/EthernetInterface.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/EthernetInterface.rkt"))

(define Ethernet%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.linux.Ethernet")
    (field [f_data JR.null])
    (define/public (jm_compareTo_1 _componentInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_data this)))))))
(define (Ethernet.jclassValue) Ethernet%)
(JR.registerType "Ethernet" Ethernet%)

(define (Ethernet.jinit_1 this _data)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_data this _data))))
(define (Ethernet.jnew_1 _data)
  (define this (new Ethernet% [jclass "Ethernet"]))
  (Ethernet.jinit_1 this _data)
  this)



