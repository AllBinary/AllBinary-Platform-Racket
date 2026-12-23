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
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt"
  "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/MachineAccessControlAddressInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/logic/system/hardware/components/interfaces/MachineAccessControlAddressInterface.rkt"))

(define MachineAccessControlAddress%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.linux.MachineAccessControlAddress")
    (define/public (jm_compareTo_1 _componentInterface)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
(define (MachineAccessControlAddress.jclassValue) MachineAccessControlAddress%)
(JR.registerType "MachineAccessControlAddress" MachineAccessControlAddress%)

(define (MachineAccessControlAddress.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MachineAccessControlAddress.jnew_0)
  (define this (new MachineAccessControlAddress% [jclass "MachineAccessControlAddress"]))
  (MachineAccessControlAddress.jinit_0 this)
  this)



