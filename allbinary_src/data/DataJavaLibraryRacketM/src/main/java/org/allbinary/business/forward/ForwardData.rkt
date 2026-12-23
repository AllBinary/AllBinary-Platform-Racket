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
;; package org.allbinary.business.forward

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ForwardData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.forward.ForwardData")
    (field [f_PAGE JR.null])
    (field [f_NAME JR.null])
    (field [f_VALUE JR.null])))
(define (ForwardData.jclassValue) ForwardData%)
(JR.registerType "ForwardData" ForwardData%)

(define ForwardData.jcell_instance 'jnone)
(define (ForwardData.jstatic_instance)
  (when (eq? ForwardData.jcell_instance 'jnone) (set! ForwardData.jcell_instance (ForwardData.jnew_0)))
  ForwardData.jcell_instance)
(define (ForwardData.jsetstatic_instance value) (set! ForwardData.jcell_instance value))

(define (ForwardData.jinit_0 this)
    (set-field! f_PAGE this "FORWARD_PAGE")
    (set-field! f_NAME this "FORWARD_NAME")
    (set-field! f_VALUE this "FORWARD_VALUE")
    (let ()
      (let/ec jreturn (void))))
(define (ForwardData.jnew_0)
  (define this (new ForwardData% [jclass "ForwardData"]))
  (ForwardData.jinit_0 this)
  this)

(define (ForwardData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ForwardData.jstatic_instance)))))



