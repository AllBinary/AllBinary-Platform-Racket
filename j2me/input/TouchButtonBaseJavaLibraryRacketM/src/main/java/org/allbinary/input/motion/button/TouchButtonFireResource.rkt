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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./TouchButtonResource.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TouchButtonResource.rkt"))

(define TouchButtonFireResource%
  (class TouchButtonResource%
    (super-new)))
(define (TouchButtonFireResource.jclassValue) TouchButtonFireResource%)

(define TouchButtonFireResource.jcell_instance 'jnone)
(define (TouchButtonFireResource.jstatic_instance)
  (when (eq? TouchButtonFireResource.jcell_instance 'jnone) (set! TouchButtonFireResource.jcell_instance (TouchButtonFireResource.jnew_0)))
  TouchButtonFireResource.jcell_instance)
(define (TouchButtonFireResource.jsetstatic_instance value) (set! TouchButtonFireResource.jcell_instance value))

(define (TouchButtonFireResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_fire_64_by_64.png" "/touch_button_fire_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonFireResource.jnew_0)
  (define this (new TouchButtonFireResource% [jclass "TouchButtonFireResource"]))
  (TouchButtonFireResource.jinit_0 this)
  this)

(define (TouchButtonFireResource.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonFireResource.jstatic_instance)))))



