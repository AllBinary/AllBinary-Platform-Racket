#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/identification/BasicGroupFactory.rkt" (BasicGroupFactory.jm_getInstance_0)])
(lazy-require ["./RTSFormInput.rkt" (RTSFormInput.jnew_1)])
(provide (all-defined-out))

(define NullRTSFormInputFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.NullRTSFormInputFactory")))
(define (NullRTSFormInputFactory.jclassValue) NullRTSFormInputFactory%)
(JR.registerType "NullRTSFormInputFactory" NullRTSFormInputFactory%)

(define NullRTSFormInputFactory.jcell_SINGLETON 'jnone)
(define (NullRTSFormInputFactory.jstatic_SINGLETON)
  (when (eq? NullRTSFormInputFactory.jcell_SINGLETON 'jnone) (set! NullRTSFormInputFactory.jcell_SINGLETON (RTSFormInput.jnew_1 (JR.get-field f_NONE_ARRAY (BasicGroupFactory.jm_getInstance_0)))))
  NullRTSFormInputFactory.jcell_SINGLETON)
(define (NullRTSFormInputFactory.jsetstatic_SINGLETON value) (set! NullRTSFormInputFactory.jcell_SINGLETON value))

(define (NullRTSFormInputFactory.jinit_0 this)
  (void))
(define (NullRTSFormInputFactory.jnew_0)
  (define this (new NullRTSFormInputFactory% [jclass "NullRTSFormInputFactory"]))
  (NullRTSFormInputFactory.jinit_0 this)
  this)

(define (NullRTSFormInputFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullRTSFormInputFactory.jstatic_SINGLETON)))))



