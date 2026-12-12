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
;; package org.allbinary.logic.java.bool

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

(define BooleanFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.bool.BooleanFactory")
    (field [f_TRUE JR.null])
    (field [f_FALSE JR.null])
    (field [f_TRUE_STRING JR.null])
    (field [f_FALSE_STRING JR.null])
    (field [f_YES JR.null])
    (field [f_NO JR.null])
    (define/public (jm_toStringb_1 _bool)
    (let ()
      (let/ec jreturn
        (if _bool
            (begin
            (jreturn (JR.get-field f_TRUE_STRING this)))
            (begin
            (jreturn (JR.get-field f_FALSE_STRING this)))))))))
(define (BooleanFactory.jclassValue) BooleanFactory%)
(JR.registerType "BooleanFactory" BooleanFactory%)

(define BooleanFactory.jcell_instance 'jnone)
(define (BooleanFactory.jstatic_instance)
  (when (eq? BooleanFactory.jcell_instance 'jnone) (set! BooleanFactory.jcell_instance (BooleanFactory.jnew_0)))
  BooleanFactory.jcell_instance)
(define (BooleanFactory.jsetstatic_instance value) (set! BooleanFactory.jcell_instance value))

(define (BooleanFactory.jinit_0 this)
    (JR.set-field! f_TRUE this #t)
    (JR.set-field! f_FALSE this #f)
    (JR.set-field! f_TRUE_STRING this (JR.str (JR.get-field f_TRUE this)))
    (JR.set-field! f_FALSE_STRING this (JR.str (JR.get-field f_FALSE this)))
    (JR.set-field! f_YES this "yes")
    (JR.set-field! f_NO this "no")
  (void))
(define (BooleanFactory.jnew_0)
  (define this (new BooleanFactory% [jclass "BooleanFactory"]))
  (BooleanFactory.jinit_0 this)
  this)

(define (BooleanFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BooleanFactory.jstatic_instance)))))



