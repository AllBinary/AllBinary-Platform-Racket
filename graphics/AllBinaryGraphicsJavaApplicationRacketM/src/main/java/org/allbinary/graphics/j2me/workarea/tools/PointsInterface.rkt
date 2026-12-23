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
;; package org.allbinary.graphics.j2me.workarea.tools

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PointsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.PointsInterface")
    (define/public (jm_getPoints_0)
      (raise (JR.newException "AbstractMethodError" "getPoints")))
    (define/public (jm_addPoints_1 _vector)
      (raise (JR.newException "AbstractMethodError" "addPoints")))))
(define (PointsInterface.jclassValue) PointsInterface%)
(JR.registerType "PointsInterface" PointsInterface%)

(define (PointsInterface.jinit_0 this)
  (void))
(define (PointsInterface.jnew_0)
  (define this (new PointsInterface% [jclass "PointsInterface"]))
  (PointsInterface.jinit_0 this)
  this)



