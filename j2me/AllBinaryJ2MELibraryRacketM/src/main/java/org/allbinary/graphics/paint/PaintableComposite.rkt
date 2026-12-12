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
;; package org.allbinary.graphics.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./Paintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./Paintable.rkt"))

(define PaintableComposite%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.PaintableComposite")
    (field [f_paintableArray JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (JR.get-field f_paintableArray this)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_paintableArray this) _index) jm_paint_1 _graphics))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (JR.get-field f_paintableArray this)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_paintableArray this) _index) jm_paintThreed_1 _graphics))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
(define (PaintableComposite.jclassValue) PaintableComposite%)
(JR.registerType "PaintableComposite" PaintableComposite%)

(JR.registerClass! PaintableComposite% Paintable% #f)

(define (PaintableComposite.jinit_1 this _paintableArray)
  (Paintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paintableArray this _paintableArray))))
(define (PaintableComposite.jnew_1 _paintableArray)
  (JR.clinitChain Paintable%)
  (define this (new PaintableComposite% [jclass "PaintableComposite"]))
  (PaintableComposite.jinit_1 this _paintableArray)
  this)



