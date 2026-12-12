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
;; package org.allbinary.game.layer.identification

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GroupItemArrayFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.identification.GroupItemArrayFactoryInterface")
    (define/public (jm_getInstance_1 _groupInterface)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (GroupItemArrayFactoryInterface.jclassValue) GroupItemArrayFactoryInterface%)
(JR.registerType "GroupItemArrayFactoryInterface" GroupItemArrayFactoryInterface%)

(define (GroupItemArrayFactoryInterface.jinit_0 this)
  (void))
(define (GroupItemArrayFactoryInterface.jnew_0)
  (define this (new GroupItemArrayFactoryInterface% [jclass "GroupItemArrayFactoryInterface"]))
  (GroupItemArrayFactoryInterface.jinit_0 this)
  this)



