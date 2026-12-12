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
;; package org.allbinary.graphics.draw

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt")
(lazy-require ["../../../../org/allbinary/logic/java/character/CharArrayFactory.rkt" (CharArrayFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define KeyValueDrawCharArray%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.draw.KeyValueDrawCharArray")
    (field [f_myFontProcessor JR.null])
    (field [f_LABEL JR.null])
    (field [f_labelX 0])
    (field [f_valueX 0])
    (field [f_value JR.null])
    (field [f_len 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_labelWidth JR.null])
      (let/ec jreturn
        (set! _labelWidth (JR.i32 (- (JR.send (JR.send _graphics jm_getFont_0) jm_stringWidth_1 (JR.get-field f_LABEL this)) (string-length (JR.get-field f_LABEL this)))))
        (JR.set-field! f_valueX this (JR.i32 (+ _labelWidth (JR.get-field f_labelX this))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_paint_2 _graphics _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (JR.send _graphics jm_drawString_4 (JR.get-field f_LABEL this) (JR.get-field f_labelX this) _y 0)
        (JR.send _graphics jm_drawChars_6 (JR.get-field f_value this) 0 (JR.get-field f_len this) (JR.get-field f_valueX this) _y 0))))
    (define/public (jm_update_2 _value _len)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this _value)
        (JR.set-field! f_len this _len))))))
(define (KeyValueDrawCharArray.jclassValue) KeyValueDrawCharArray%)
(JR.registerType "KeyValueDrawCharArray" KeyValueDrawCharArray%)

(define (KeyValueDrawCharArray.jinit_2 this _label _x)
    (JR.set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    
    
    
    (JR.set-field! f_value this (JR.send (CharArrayFactory.jm_getInstance_0) jm_getZeroCharArray_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_LABEL this _label)
        (JR.set-field! f_labelX this _x))))
(define (KeyValueDrawCharArray.jnew_2 _label _x)
  (define this (new KeyValueDrawCharArray% [jclass "KeyValueDrawCharArray"]))
  (KeyValueDrawCharArray.jinit_2 this _label _x)
  this)



