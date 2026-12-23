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
  "../../../java/lang/Runnable.rkt"
  "./AllBinaryMidlet.rkt")
(lazy-require ["../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/globals/Globals.rkt" (Globals.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/thread/PrimaryThreadPool.rkt" (PrimaryThreadPool.jm_getInstance_0)])
(lazy-require ["./MidletExitProcessorFactory.rkt" (MidletExitProcessorFactory.jm_getInstance_0)])
(lazy-require ["./ExitRunnable.rkt" (ExitRunnable.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryMidlet.rkt"))

;AndroidToJ2ME
(define ProgressMidlet%
  (class AllBinaryMidlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.midlet.ProgressMidlet")
    (field [f_abeClientInformation JR.null])
    (define/public (jm_preInit_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_exitProgress_1 _isProgress)
    (let ([_processor JR.null][_primaryThreadPool JR.null][_runnable JR.null])
      (let/ec jreturn
        (set! _processor (JR.send (MidletExitProcessorFactory.jm_getInstance_0) jm_getExitInstance_1 this))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "exit" _e)
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "exit" _e)))])
                (JR.send _processor jm_process_0))))])
            (set! _primaryThreadPool (PrimaryThreadPool.jm_getInstance_0))
            (set! _runnable (ExitRunnable.jnew_3 this _processor _isProgress))
            (JR.send _primaryThreadPool jm_runTask_1 _runnable)))))))
(define (ProgressMidlet.jclassValue) ProgressMidlet%)
(JR.registerType "ProgressMidlet" ProgressMidlet%)

(JR.registerClass! ProgressMidlet% AllBinaryMidlet% #f)

(define (ProgressMidlet.jinit_1 this _clientInformationFactory)
  (AllBinaryMidlet.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.send (Globals.jm_getInstance_0) jm_init_2 (JR.send (TsUtil.jm_getInstance_0) jm_getClassClassLoader_1 this) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.send this jm_preInit_0)
        (JR.set-field! f_abeClientInformation this (JR.send _clientInformationFactory jm_getInstance_0)))))
(define (ProgressMidlet.jnew_1 _clientInformationFactory)
  (JR.clinitChain AllBinaryMidlet%)
  (define this (new ProgressMidlet% [jclass "ProgressMidlet"]))
  (ProgressMidlet.jinit_1 this _clientInformationFactory)
  this)



