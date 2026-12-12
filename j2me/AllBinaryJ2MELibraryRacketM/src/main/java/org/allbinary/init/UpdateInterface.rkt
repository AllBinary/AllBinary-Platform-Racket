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
;; package org.allbinary.init

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define UpdateInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.init.UpdateInterface")
    (define/public (jm_update_0)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (UpdateInterface.jclassValue) UpdateInterface%)
(JR.registerType "UpdateInterface" UpdateInterface%)

(define (UpdateInterface.jinit_0 this)
  (void))
(define (UpdateInterface.jnew_0)
  (define this (new UpdateInterface% [jclass "UpdateInterface"]))
  (UpdateInterface.jinit_0 this)
  this)



