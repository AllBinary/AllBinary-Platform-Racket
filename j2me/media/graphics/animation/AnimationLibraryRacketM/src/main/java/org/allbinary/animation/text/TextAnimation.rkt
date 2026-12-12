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
;; package org.allbinary.animation.text

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/IndexedAnimation.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt")
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/graphics/threed/SWTJOGLProcessor.rkt" (SWTJOGLProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./TextChangeListener.rkt" (TextChangeListener.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/IndexedAnimation.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define TextAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.text.TextAnimation")
    (field [f_updateMyFontProcessor JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_textArrayP JR.null])
    (field [f_anchor 0])
    (field [f_fontHeight 0])
    (field [f_offsetY 0])
    (field [f_textChangeListener JR.null])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null][_adjustedFontHeight JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_fontHeight this (JR.send _font jm_getHeight_0))
        (set! _adjustedFontHeight (JR.d2i (- (* (JR.toDouble (JR.get-field f_fontHeight this)) 2.00))))
        (JR.set-field! f_offsetY this (if (JR.send (SWTJOGLProcessor.jm_getInstance_0) jm_isJOGL_0) _adjustedFontHeight 0))
        (JR.send (JR.get-field f_textChangeListener this) jm_onMeasure_0)
        (JR.set-field! f_textChangeListener this (TextChangeListener.jm_getInstance_0))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (JR.send this jm_paintXYNoUpdate_3 _graphics _x _y))))
    (define/public (jm_paintXYNoUpdate_3 _graphics _x _y)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0))
        (set! _size (JR.length (JR.get-field f_textArrayP this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _graphics jm_drawString_4 (vector-ref (JR.get-field f_textArrayP this) _index) _x (JR.i32 (+ (JR.i32 (+ _y (JR.get-field f_offsetY this))) (JR.i32 (* _index (JR.get-field f_fontHeight this))))) (JR.get-field f_anchor this)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_setTextWithOnMeasure_2 _text _textChangeListener)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setText_1 _text)
        (JR.set-field! f_textChangeListener this _textChangeListener))))
    (define/public (jm_setText_1 _text)
    (let ([_list JR.null][_index JR.null][_startIndex JR.null][_endIndex JR.null][_textArray JR.null][_size JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (when (> (string-length _text) 0)
            (begin
            (set! _index 0)
            (set! _startIndex 0)
            (set! _endIndex 0)
            (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _startIndex _index)
                (set! _index (JR.indexOf _text 10 _startIndex))
                (set! _endIndex _index)
                (when (< _index 0)
                    (begin
                    (set! _endIndex (string-length _text))))
                (JR.send _list jm_add_1 (JR.substring _text _startIndex _endIndex))
                (when (< _index 0)
                    (begin
                    (jbreak (void))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop))))))
        (if (> (JR.send _list jm_size_0) 0)
            (begin
            (set! _textArray (JR.newArray JR.null (JR.send _list jm_size_0)))
            (set! _size (JR.send _list jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (vector-set! _textArray _index (JR.send _list jm_get_1 _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.set-field! f_textArrayP this _textArray))
            (begin
            (JR.set-field! f_textArrayP this (JR.get-field f_ONE_EMPTY_STRING_ARRAY (StringUtil.jm_getInstance_0)))))
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/public (jm_getTextArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_textArrayP this)))))
    (define/public (jm_getFontHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fontHeight this)))))))
(define (TextAnimation.jclassValue) TextAnimation%)
(JR.registerType "TextAnimation" TextAnimation%)

(JR.registerClass! TextAnimation% IndexedAnimation% #f)

(define (TextAnimation.jinit_2 this _text _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    (JR.set-field! f_updateMyFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this))
    (JR.set-field! f_textArrayP this (JR.get-field f_ONE_EMPTY_STRING_ARRAY (StringUtil.jm_getInstance_0)))
    (JR.set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (JR.set-field! f_fontHeight this 0)
    (JR.set-field! f_offsetY this 0)
    (JR.set-field! f_textChangeListener this (TextChangeListener.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setText_1 _text))))
(define (TextAnimation.jnew_2 _text _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new TextAnimation% [jclass "TextAnimation"]))
  (TextAnimation.jinit_2 this _text _animationBehavior)
  this)



