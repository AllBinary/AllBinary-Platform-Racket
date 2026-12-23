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
  "../../../../../../allbinary_java.rkt"
  "./PointsInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./PointsInterface.rkt"))

(define Points%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.Points")
    (field [f_pointVector JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pointVector this) jm_clear_0))))
    (define/public (jm_getPoints_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pointVector this)))))
    (define/public (jm_addPoints_1 _vector)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pointVector this) jm_addAll2_1 _vector))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (if (> (JR.send (JR.get-field f_pointVector this) jm_size_0) 1)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pointVector this) jm_size_0)))))))
(define (Points.jclassValue) Points%)
(JR.registerType "Points" Points%)

(define (Points.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointVector this (BasicArrayListD.jnew_0)))))
(define (Points.jnew_0)
  (define this (new Points% [jclass "Points"]))
  (Points.jinit_0 this)
  this)



