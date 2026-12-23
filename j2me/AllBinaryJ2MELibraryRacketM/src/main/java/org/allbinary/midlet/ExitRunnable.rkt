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
;; package org.allbinary.midlet

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Runnable.rkt")
(lazy-require ["../../../javax/microedition/lcdui/NullCanvas.rkt" (NullCanvas.jstatic_NULL_CANVAS)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ExitRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.midlet.ExitRunnable")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_midlet JR.null])
    (field [f_processor JR.null])
    (field [f_isProgress #f])
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
                (JR.send (JR.get-field f_processor this) jm_process_0))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_midlet this) jm_destroyAppInRunnable_2 #f (JR.get-field f_isProgress this))
            (JR.send (JR.get-field f_midlet this) jm_setDisplay_1 (NullCanvas.jstatic_NULL_CANVAS))
            (JR.send (JR.get-field f_midlet this) jm_notifyDestroyed_0)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_processor this) jm_process_0)))))))
(define (ExitRunnable.jclassValue) ExitRunnable%)
(JR.registerType "ExitRunnable" ExitRunnable%)

(define (ExitRunnable.jinit_3 this _midlet _processor _isProgress)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_midlet this _midlet)
        (JR.set-field! f_isProgress this _isProgress)
        (JR.set-field! f_processor this _processor))))
(define (ExitRunnable.jnew_3 _midlet _processor _isProgress)
  (define this (new ExitRunnable% [jclass "ExitRunnable"]))
  (ExitRunnable.jinit_3 this _midlet _processor _isProgress)
  this)



