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
;; package org.allbinary.logic.system.os.solaris

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/system/os/GenericOperatingSystem.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/system/os/GenericOperatingSystem.rkt"))

(define SolarisOS%
  (class GenericOperatingSystem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.solaris.SolarisOS")
    (define/override (jm_isAutoHide_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (SolarisOS.jclassValue) SolarisOS%)
(JR.registerType "SolarisOS" SolarisOS%)

(JR.registerClass! SolarisOS% GenericOperatingSystem% #f)

(define (SolarisOS.jinit_0 this)
  (GenericOperatingSystem.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scalable this #t))))
(define (SolarisOS.jnew_0)
  (JR.clinitChain GenericOperatingSystem%)
  (define this (new SolarisOS% [jclass "SolarisOS"]))
  (SolarisOS.jinit_0 this)
  this)



