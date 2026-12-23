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
;; package org.allbinary.logic.visual.transform.template.customizer.bodies

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BodyData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData")
    (field [f_NAME JR.null])
    (field [f_VIEWNAMEKEY JR.null])
    (field [f_MIN 0])))
(define (BodyData.jclassValue) BodyData%)
(JR.registerType "BodyData" BodyData%)

(define BodyData.jcell_instance 'jnone)
(define (BodyData.jstatic_instance)
  (when (eq? BodyData.jcell_instance 'jnone) (set! BodyData.jcell_instance (BodyData.jnew_0)))
  BodyData.jcell_instance)
(define (BodyData.jsetstatic_instance value) (set! BodyData.jcell_instance value))

(define (BodyData.jinit_0 this)
    (set-field! f_NAME this "BODY_NAME")
    (set-field! f_VIEWNAMEKEY this "Body")
    (set-field! f_MIN this 0)
    (let ()
      (let/ec jreturn (void))))
(define (BodyData.jnew_0)
  (define this (new BodyData% [jclass "BodyData"]))
  (BodyData.jinit_0 this)
  this)

(define (BodyData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BodyData.jstatic_instance)))))



