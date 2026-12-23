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
;; package org.allbinary.graphics.canvas.transition.progress

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./ProgressRunnable.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ProgressRunnable.rkt"))

(define TitleProgressBarPortionSetProgressRunnable%
  (class ProgressRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable")
    (field [f_logUtil JR.null])
    (define/override (jm_run_0)
    (let ([_progressCanvas JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (set! _progressCanvas (JR.get-field f_progressCanvas this))
            (JR.send (JR.get-field f_midletActivity this) jm_onSetProgress_2 (JR.castIntegral 'INT (JR.f32 (+ (JR.send (JR.get-field f_progressCanvas this) jm_getValue_0) (JR.f32 (JR.fdiv (JR.send (JR.get-field f_progressCanvas this) jm_getMaxValue_0) (JR.f32 (JR.send _progressCanvas jm_getPortion_0))))))) (JR.send (JR.get-field f_progressCanvas this) jm_getText_0))))))))
(define (TitleProgressBarPortionSetProgressRunnable.jclassValue) TitleProgressBarPortionSetProgressRunnable%)
(JR.registerType "TitleProgressBarPortionSetProgressRunnable" TitleProgressBarPortionSetProgressRunnable%)

(JR.registerClass! TitleProgressBarPortionSetProgressRunnable% ProgressRunnable% #f)

(define (TitleProgressBarPortionSetProgressRunnable.jinit_2 this _midletActivity _progressCanvas)
  (ProgressRunnable.jinit_2 this _midletActivity _progressCanvas)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (TitleProgressBarPortionSetProgressRunnable.jnew_2 _midletActivity _progressCanvas)
  (JR.clinitChain ProgressRunnable%)
  (define this (new TitleProgressBarPortionSetProgressRunnable% [jclass "TitleProgressBarPortionSetProgressRunnable"]))
  (TitleProgressBarPortionSetProgressRunnable.jinit_2 this _midletActivity _progressCanvas)
  this)



