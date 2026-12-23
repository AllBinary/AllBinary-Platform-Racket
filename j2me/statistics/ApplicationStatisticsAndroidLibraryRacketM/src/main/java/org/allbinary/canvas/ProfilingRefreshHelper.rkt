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
  "../../../java/lang/System.rkt"
  "../../../java/lang/Integer.rkt"
  "./AndroidGameStatistics.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./AndroidGameStatistics.rkt"))

(define ProfilingRefreshHelper%
  (class AndroidGameStatistics%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.ProfilingRefreshHelper")
    (field [f_firstTime #f])
    (field [f_bestFrameProcessingTime 0])
    (field [f_worstFrameProcessingTime 0])
    (field [f_frameProcessingTimeElapsed 0])
    (define/override (jm_initView_1 _view)
    (let ()
      (let/ec jreturn
        (super jm_initView_1 _view)
        (JR.set-field! f_frameProcessingTimeElapsed this (JR.send (JR.send this jm_getTimeDelayHelper_0) jm_getStartTime_0))
        (JR.set-field! f_bestFrameProcessingTime this (Integer.jstatic_MAX_VALUE))
        (JR.set-field! f_worstFrameProcessingTime this 0))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frameProcessingTimeElapsed this (JR.i64 (- (JR.currentTimeMillis) (JR.get-field f_frameProcessingTimeElapsed this))))
        (if (not (eq? (JR.get-field f_firstTime this) #t))
            (begin
            (when (> (JR.get-field f_frameProcessingTimeElapsed this) (JR.get-field f_worstFrameProcessingTime this))
                (begin
                (JR.set-field! f_worstFrameProcessingTime this (JR.castIntegral 'INT (JR.get-field f_frameProcessingTimeElapsed this)))))
            (when (< (JR.get-field f_frameProcessingTimeElapsed this) (JR.get-field f_bestFrameProcessingTime this))
                (begin
                (JR.set-field! f_bestFrameProcessingTime this (JR.castIntegral 'INT (JR.get-field f_frameProcessingTimeElapsed this))))))
            (begin
            (JR.set-field! f_firstTime this #f)))
        (super jm_nextFrame_0))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (super jm_toString_0)) jm_append_1 " Worst: ") jm_appendint_1 (JR.get-field f_worstFrameProcessingTime this)) jm_append_1 " Best: ") jm_appendint_1 (JR.get-field f_bestFrameProcessingTime this)) jm_toString_0)))))))
(define (ProfilingRefreshHelper.jclassValue) ProfilingRefreshHelper%)
(JR.registerType "ProfilingRefreshHelper" ProfilingRefreshHelper%)

(JR.registerClass! ProfilingRefreshHelper% AndroidGameStatistics% #f)

(define ProfilingRefreshHelper.jcell_instance 'jnone)
(define (ProfilingRefreshHelper.jstatic_instance)
  (JR.clinitChain AndroidGameStatistics%)
  (when (eq? ProfilingRefreshHelper.jcell_instance 'jnone) (set! ProfilingRefreshHelper.jcell_instance (ProfilingRefreshHelper.jnew_0)))
  ProfilingRefreshHelper.jcell_instance)
(define (ProfilingRefreshHelper.jsetstatic_instance value)
  (JR.clinitChain AndroidGameStatistics%) (set! ProfilingRefreshHelper.jcell_instance value))

(define (ProfilingRefreshHelper.jinit_0 this)
  (AndroidGameStatistics.jinit_0 this)
    (set-field! f_firstTime this #t)
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (ProfilingRefreshHelper.jnew_0)
  (JR.clinitChain AndroidGameStatistics%)
  (define this (new ProfilingRefreshHelper% [jclass "ProfilingRefreshHelper"]))
  (ProfilingRefreshHelper.jinit_0 this)
  this)

(define (ProfilingRefreshHelper.jm_getInstance_0)
  (JR.clinitChain AndroidGameStatistics%)
    (let ()
      (let/ec jreturn
        (jreturn (ProfilingRefreshHelper.jstatic_instance)))))



