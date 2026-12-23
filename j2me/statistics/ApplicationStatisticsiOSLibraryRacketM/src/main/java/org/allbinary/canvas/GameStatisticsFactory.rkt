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
;; package org.allbinary.canvas

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./BaseGameStatistics.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseGameStatistics.rkt"))

;ActualPlatform
(define GameStatisticsFactory%
  (class BaseGameStatistics%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.GameStatisticsFactory")
    (field [f_stringBuffer JR.null])
    (define/override (jm_add_1 _string)
    (let ()
      (let/ec jreturn
        (when (> (JR.valueCall (JR.get-field f_stringBuffer this) 'jm_length_0) 12000)
            (begin
            (JR.send (JR.get-field f_stringBuffer this) jm_delete_2 0 (JR.valueCall (JR.get-field f_stringBuffer this) 'jm_length_0))
            (JR.send (JR.get-field f_stringBuffer this) jm_append_1 "Old Stats Cleared")))
        (JR.send (JR.get-field f_stringBuffer this) jm_append_1 _string))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (super jm_toString_0)) jm_append_1 (JR.send (JR.get-field f_stringBuffer this) jm_toString_0)) jm_toString_0)))))))
(define (GameStatisticsFactory.jclassValue) GameStatisticsFactory%)
(JR.registerType "GameStatisticsFactory" GameStatisticsFactory%)

(JR.registerClass! GameStatisticsFactory% BaseGameStatistics% #f)

(define GameStatisticsFactory.jcell_instance 'jnone)
(define (GameStatisticsFactory.jstatic_instance)
  (JR.clinitChain BaseGameStatistics%)
  (when (eq? GameStatisticsFactory.jcell_instance 'jnone) (set! GameStatisticsFactory.jcell_instance (GameStatisticsFactory.jnew_0)))
  GameStatisticsFactory.jcell_instance)
(define (GameStatisticsFactory.jsetstatic_instance value)
  (JR.clinitChain BaseGameStatistics%) (set! GameStatisticsFactory.jcell_instance value))

(define (GameStatisticsFactory.jinit_0 this)
  (BaseGameStatistics.jinit_0 this)
    (set-field! f_stringBuffer this (StringMaker.jnew_0))
  (void))
(define (GameStatisticsFactory.jnew_0)
  (JR.clinitChain BaseGameStatistics%)
  (define this (new GameStatisticsFactory% [jclass "GameStatisticsFactory"]))
  (GameStatisticsFactory.jinit_0 this)
  this)

(define (GameStatisticsFactory.jm_getInstance_0)
  (JR.clinitChain BaseGameStatistics%)
    (let ()
      (let/ec jreturn
        (jreturn (GameStatisticsFactory.jstatic_instance)))))



