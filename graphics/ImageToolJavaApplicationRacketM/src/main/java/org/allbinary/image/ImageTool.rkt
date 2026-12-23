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
;; package org.allbinary.image

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/awt/EventQueue.rkt")
(lazy-require ["../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(lazy-require ["../../../org/allbinary/image/gui/ImageToolJFrame.rkt" (ImageToolJFrame.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageTool%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageTool")
    (field [f_logUtil JR.null])))
(define (ImageTool.jclassValue) ImageTool%)
(JR.registerType "ImageTool" ImageTool%)

(define (ImageTool.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageTool.jnew_0)
  (define this (new ImageTool% [jclass "ImageTool"]))
  (ImageTool.jinit_0 this)
  this)

(define (ImageTool.jm_main_1 _args)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (EventQueue.jm_invokeLater_1 (let* (
      [janon_m1 (lambda (janonSelf) (let ([this janonSelf])
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION _commonStrings) janonSelf (get-field f_RUN _commonStrings) _e)))])
                    (send _logUtil jm_putF_3 (get-field f_START _commonStrings) janonSelf (get-field f_RUN _commonStrings))
                    (send (ImageToolJFrame.jnew_0) jm_setVisible_1 #t))))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))



