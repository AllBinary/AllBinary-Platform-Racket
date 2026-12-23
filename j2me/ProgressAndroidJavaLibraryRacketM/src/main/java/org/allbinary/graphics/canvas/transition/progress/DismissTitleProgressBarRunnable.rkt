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
(lazy-require ["../../../../../../org/allbinary/animation/transition/TransistionTypes.rkt" (TransistionTypes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ProgressRunnable.rkt"))

(define DismissTitleProgressBarRunnable%
  (class ProgressRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable")
    (field [f_logUtil JR.null])
    (field [f_ZOOM_OUT_AND_IN JR.null])
    (define/override (jm_run_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (JR.send (JR.get-field f_midletActivity this) jm_onDismissProgress_1 (JR.get-field f_ZOOM_OUT_AND_IN this))))))))
(define (DismissTitleProgressBarRunnable.jclassValue) DismissTitleProgressBarRunnable%)
(JR.registerType "DismissTitleProgressBarRunnable" DismissTitleProgressBarRunnable%)

(JR.registerClass! DismissTitleProgressBarRunnable% ProgressRunnable% #f)

(define (DismissTitleProgressBarRunnable.jinit_2 this _midletActivity _progressCanvas)
  (ProgressRunnable.jinit_2 this _midletActivity _progressCanvas)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_ZOOM_OUT_AND_IN this (JR.typedArray #\I (vector (JR.get-field f_ZOOM_OUT (TransistionTypes.jm_getInstance_0)) (JR.get-field f_ZOOM_IN (TransistionTypes.jm_getInstance_0)))))
    (let ()
      (let/ec jreturn
        (void))))
(define (DismissTitleProgressBarRunnable.jnew_2 _midletActivity _progressCanvas)
  (JR.clinitChain ProgressRunnable%)
  (define this (new DismissTitleProgressBarRunnable% [jclass "DismissTitleProgressBarRunnable"]))
  (DismissTitleProgressBarRunnable.jinit_2 this _midletActivity _progressCanvas)
  this)



