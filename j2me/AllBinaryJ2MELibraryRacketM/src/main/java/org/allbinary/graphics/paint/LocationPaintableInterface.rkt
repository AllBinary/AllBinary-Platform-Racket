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
;; package org.allbinary.graphics.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LocationPaintableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.LocationPaintableInterface")
    (define/public (jm_paintXY_3 _graphics _x _y)
      (raise (JR.newException "AbstractMethodError" "paintXY")))))
(define (LocationPaintableInterface.jclassValue) LocationPaintableInterface%)
(JR.registerType "LocationPaintableInterface" LocationPaintableInterface%)

(define (LocationPaintableInterface.jinit_0 this)
  (void))
(define (LocationPaintableInterface.jnew_0)
  (define this (new LocationPaintableInterface% [jclass "LocationPaintableInterface"]))
  (LocationPaintableInterface.jinit_0 this)
  this)



