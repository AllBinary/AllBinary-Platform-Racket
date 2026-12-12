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
;; package org.allbinary.game.identification

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GroupInterfaceCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.identification.GroupInterfaceCompositeInterface")
    (define/public (jm_getGroupInterface_0)
      (raise (JR.newException "AbstractMethodError" "getGroupInterface")))))
(define (GroupInterfaceCompositeInterface.jclassValue) GroupInterfaceCompositeInterface%)
(JR.registerType "GroupInterfaceCompositeInterface" GroupInterfaceCompositeInterface%)

(define (GroupInterfaceCompositeInterface.jinit_0 this)
  (void))
(define (GroupInterfaceCompositeInterface.jnew_0)
  (define this (new GroupInterfaceCompositeInterface% [jclass "GroupInterfaceCompositeInterface"]))
  (GroupInterfaceCompositeInterface.jinit_0 this)
  this)



