#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../javax/microedition/lcdui/Canvas.rkt")
(lazy-require ["../../../../../org/allbinary/canvas/GameStatisticsFactory.rkt" (GameStatisticsFactory.jm_getInstance_0)])
(provide (all-defined-out))

;J2MEForJ2ME
(define NullDisplayable%
  (class Canvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.NullDisplayable")
    (field [f_baseGameStatistics JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_baseGameStatistics this) jm_nextRefresh_0))))))
(define (NullDisplayable.jclassValue) NullDisplayable%)
(JR.registerType "NullDisplayable" NullDisplayable%)

(JR.registerClass! NullDisplayable% Canvas% #f)

(define NullDisplayable.jcell_SINGLETON 'jnone)
(define (NullDisplayable.jstatic_SINGLETON)
  (JR.clinitChain Canvas%)
  (when (eq? NullDisplayable.jcell_SINGLETON 'jnone) (set! NullDisplayable.jcell_SINGLETON (NullDisplayable.jnew_0)))
  NullDisplayable.jcell_SINGLETON)
(define (NullDisplayable.jsetstatic_SINGLETON value)
  (JR.clinitChain Canvas%) (set! NullDisplayable.jcell_SINGLETON value))

(define (NullDisplayable.jinit_0 this)
  (Canvas.jinit_0 this)
    (set-field! f_baseGameStatistics this (GameStatisticsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (NullDisplayable.jnew_0)
  (JR.clinitChain Canvas%)
  (define this (new NullDisplayable% [jclass "NullDisplayable"]))
  (NullDisplayable.jinit_0 this)
  this)

(define (NullDisplayable.jm_getInstance_0)
  (JR.clinitChain Canvas%)
    (let ()
      (let/ec jreturn
        (jreturn (NullDisplayable.jstatic_SINGLETON)))))



