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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil.rkt" (OpenGLFeatureUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define DrawVerticalStringUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.draw.DrawVerticalStringUtil")
    (field [f_EMPTY_STRING JR.null])
    (field [f_anchor 0])
    (field [f_charHeight 0])
    (field [f_offsetY 0])
    (field [f_offsetXArray JR.null])
    (define/public (jm_updateMeasurement_2 _graphics _string)
    (let ([_openGLFeatureUtil JR.null][_font JR.null][_size JR.null][_aChar JR.null][_offsetXArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _openGLFeatureUtil (OpenGLFeatureUtil.jm_getInstance_0))
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_charHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_offsetY this 0)
        (if (J2MEUtil.jm_isHTML_0)
            (begin
            (JR.update! (JR.get-field f_charHeight this) jold (JR.i32 (+ jold 1))))
            (when (JR.send _openGLFeatureUtil jm_isAnyThreed_0)
            (begin
            (JR.update! (JR.get-field f_charHeight this) jold (JR.i32 (+ jold 2)))
            (if (AndroidUtil.jm_isAndroid_0)
                (begin
                (void))
                (begin
                (JR.set-field! f_offsetY this (JR.i32 (+ 2 (JR.idiv (JR.i32 (* (JR.get-field f_charHeight this) 2)) 3)))))))))
        (set! _size (string-length _string))
        (set! _aChar 0)
        (set! _offsetXArray (JR.newTypedArray #\I 0 _size))
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _aChar (JR.charAt _string _index))
            (when (JR.send _openGLFeatureUtil jm_isAnyThreed_0)
                (begin
                (vector-set! _offsetXArray _index (JR.idiv (JR.send _font jm_charWidth_1 _aChar) 2)))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (JR.set-field! f_offsetXArray this _offsetXArray))))
    (define/public (jm_paintVerticle_5 _graphics _string _x _y _anchor)
    (let ([_size JR.null][_aChar JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (string-length _string))
        (set! _aChar 0)
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _aChar (JR.charAt _string _index))
            (JR.send _graphics jm_drawChar_4 _aChar (JR.i32 (+ _x (vector-ref (JR.get-field f_offsetXArray this) _index))) (JR.i32 (+ (JR.i32 (+ _y (JR.i32 (* (JR.get-field f_charHeight this) _index)))) (JR.get-field f_offsetY this))) _anchor))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_drawCenterString_6 _graphics _string _offset _length _x _y)
    (let ([_width JR.null])
      (let/ec jreturn
        (set! _width (arithmetic-shift (JR.send (JR.send _graphics jm_getFont_0) jm_substringWidth_3 _string _offset _length) (- (bitwise-and 1 31))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Exception: stringLength: ") jm_appendint_1 (string-length _string)) jm_append_1 " offset: ") jm_appendint_1 _offset) jm_append_1 " currentLength: ") jm_appendint_1 _length) jm_toString_0) this "drawCenterString")))])
            (JR.send _graphics jm_drawSubstring_6 _string _offset _length (JR.i32 (- _x _width)) _y (JR.get-field f_anchor this))))))
    (define/public (jm_drawCenterStrings_5 _graphics _stringArray _maxWidth _x _y)
    (let ([_extraLines JR.null][_string JR.null][_width JR.null][_minTotalLines JR.null][_linePortion JR.null][_offset JR.null][_currentLength JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _extraLines 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _stringArray))
                (let/ec jcontinue
            (set! _string (vector-ref _stringArray _index))
            (when (not (eq? _string (JR.get-field f_EMPTY_STRING this)))
                (begin
                (set! _width (JR.send (JR.send _graphics jm_getFont_0) jm_stringWidth_1 _string))
                (set! _minTotalLines 1)
                (when (> _width _maxWidth)
                    (begin
                    (set! _minTotalLines (JR.i32 (+ (JR.idiv _width _maxWidth) 1)))))
                (set! _linePortion (JR.idiv (string-length _string) _minTotalLines))
                (set! _offset 0)
                (set! _currentLength _linePortion)
                (set! _size (string-length _string))
                (let/ec jbreak (let jloop () (when (< _offset _size)
                        (let/ec jcontinue
                    (when (> (JR.i32 (+ _offset _currentLength)) _size)
                        (begin
                        (set! _currentLength (JR.i32 (- _size _offset)))))
                    (when (not (= (JR.i32 (+ _offset _currentLength)) _size))
                        (begin
                        (let/ec jbreak (let jloop () (when (and (> _currentLength 0) (not (eq? (JR.valueCall (vector-ref _stringArray _index) 'jm_charAt_1 (JR.i32 (+ _offset _currentLength))) 32)))
                                (let/ec jcontinue
                            (set! _currentLength (JR.i32 (- _currentLength 1)))) (jloop))))
                        (when (<= _currentLength 4)
                            (begin
                            (set! _currentLength _linePortion)))))
                    (JR.send this jm_drawCenterString_6 _graphics _string _offset _currentLength _x (JR.i32 (+ _y (JR.i32 (* (JR.i32 (+ _index (let ([jvalue _extraLines]) (set! _extraLines (JR.i32 (+ _extraLines 1))) jvalue))) (JR.get-field f_charHeight this))))))
                    (set! _offset (JR.i32 (+ _offset _currentLength)))
                    (set! _currentLength _linePortion)) (jloop))))
                (set! _extraLines (JR.i32 (- _extraLines 1))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (DrawVerticalStringUtil.jclassValue) DrawVerticalStringUtil%)
(JR.registerType "DrawVerticalStringUtil" DrawVerticalStringUtil%)

(define DrawVerticalStringUtil.jcell_instance 'jnone)
(define (DrawVerticalStringUtil.jstatic_instance)
  (when (eq? DrawVerticalStringUtil.jcell_instance 'jnone) (set! DrawVerticalStringUtil.jcell_instance (DrawVerticalStringUtil.jnew_0)))
  DrawVerticalStringUtil.jcell_instance)
(define (DrawVerticalStringUtil.jsetstatic_instance value) (set! DrawVerticalStringUtil.jcell_instance value))

(define (DrawVerticalStringUtil.jinit_0 this)
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    
    
    (set-field! f_offsetXArray this (JR.get-field f_NULL_INT_ARRAY (NullUtil.jm_getInstance_0)))
  (void))
(define (DrawVerticalStringUtil.jnew_0)
  (define this (new DrawVerticalStringUtil% [jclass "DrawVerticalStringUtil"]))
  (DrawVerticalStringUtil.jinit_0 this)
  this)

(define (DrawVerticalStringUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DrawVerticalStringUtil.jstatic_instance)))))



