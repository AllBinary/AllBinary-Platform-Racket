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
;; package org.allbinary.bounds

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BoundsVisitorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.bounds.BoundsVisitorInterface")
    (define/public (jm_getX_0)
      (raise (JR.newException "AbstractMethodError" "getX")))
    (define/public (jm_getY_0)
      (raise (JR.newException "AbstractMethodError" "getY")))
    (define/public (jm_maxX_0)
      (raise (JR.newException "AbstractMethodError" "maxX")))
    (define/public (jm_maxY_0)
      (raise (JR.newException "AbstractMethodError" "maxY")))
    (define/public (jm_minX_0)
      (raise (JR.newException "AbstractMethodError" "minX")))
    (define/public (jm_minY_0)
      (raise (JR.newException "AbstractMethodError" "minY")))))
(define (BoundsVisitorInterface.jclassValue) BoundsVisitorInterface%)
(JR.registerType "BoundsVisitorInterface" BoundsVisitorInterface%)

(define (BoundsVisitorInterface.jinit_0 this)
  (void))
(define (BoundsVisitorInterface.jnew_0)
  (define this (new BoundsVisitorInterface% [jclass "BoundsVisitorInterface"]))
  (BoundsVisitorInterface.jinit_0 this)
  this)



