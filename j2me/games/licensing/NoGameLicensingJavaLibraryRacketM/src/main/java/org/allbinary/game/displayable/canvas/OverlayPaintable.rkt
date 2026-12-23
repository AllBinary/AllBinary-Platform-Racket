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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt"))

(define OverlayPaintable%
  (class InitUpdatePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.OverlayPaintable")
    (field [f_logUtil JR.null])
    (define/override (jm_update_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_UPDATE _commonStrings) _e)))])
            (void)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (OverlayPaintable.jclassValue) OverlayPaintable%)
(JR.registerType "OverlayPaintable" OverlayPaintable%)

(JR.registerClass! OverlayPaintable% InitUpdatePaintable% #f)

(define (OverlayPaintable.jinit_0 this)
  (InitUpdatePaintable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (OverlayPaintable.jnew_0)
  (JR.clinitChain InitUpdatePaintable%)
  (define this (new OverlayPaintable% [jclass "OverlayPaintable"]))
  (OverlayPaintable.jinit_0 this)
  this)



