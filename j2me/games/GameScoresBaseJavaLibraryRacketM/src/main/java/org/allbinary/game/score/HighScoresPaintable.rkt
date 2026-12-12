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
;; package org.allbinary.game.score

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/color/ColorChangeListener.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["./NullHighScoresSingletonFactory.rkt" (NullHighScoresSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/color/ColorChangeListener.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define HighScoresPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.HighScoresPaintable")
    (field [f_displayInfoSingleton JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_basicColor JR.null])
    (field [f_highScores JR.null])
    (field [f_anchor 0])
    (field [f_charHeight 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_charHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ([_colorChangeEvent JR.null])
      (let/ec jreturn
        (set! _colorChangeEvent _eventObject)
        (JR.set-field! f_basicColor this (JR.send _colorChangeEvent jm_getBasicColorP_0)))))
    (define/override (jm_paint_1 _graphics)
    (let ([_width JR.null][_height JR.null][_heading JR.null][_topScoresWidth JR.null][_charHeight JR.null][_columnTwoHeading JR.null][_columnTwoHeadingWidth JR.null][_index JR.null][_largestSecondColumnWidth JR.null][_list JR.null][_size JR.null][_vectorIndex JR.null][_highScore JR.null][_nextScoreWidth JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (set! _width (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastWidth_0))
        (set! _height (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastHeight_0))
        (JR.send _graphics jm_setColor_1 (JR.valueCall (JR.send this jm_getBasicColorP_0) 'jm_intValue_0))
        (set! _heading (JR.send (JR.get-field f_highScores this) jm_getHeading_0))
        (set! _topScoresWidth (arithmetic-shift (JR.send (JR.send _graphics jm_getFont_0) jm_stringWidth_1 _heading) (- (bitwise-and 1 31))))
        (set! _charHeight (JR.get-field f_charHeight this))
        (JR.send _graphics jm_drawString_4 _heading (JR.i32 (- (arithmetic-shift _width (- (bitwise-and 1 31))) _topScoresWidth)) _charHeight (JR.get-field f_anchor this))
        (JR.send _graphics jm_drawString_4 (JR.send (JR.get-field f_highScores this) jm_getColumnOneHeading_0) 10 (JR.i32 (* _charHeight 3)) (JR.get-field f_anchor this))
        (set! _columnTwoHeading (JR.send (JR.get-field f_highScores this) jm_getColumnTwoHeading_0))
        (set! _columnTwoHeadingWidth (JR.send (JR.send _graphics jm_getFont_0) jm_stringWidth_1 _columnTwoHeading))
        (JR.send _graphics jm_drawString_4 _columnTwoHeading (JR.i32 (- (JR.i32 (- _width 10)) _columnTwoHeadingWidth)) (JR.i32 (* _charHeight 3)) (JR.get-field f_anchor this))
        (set! _index 4)
        (set! _largestSecondColumnWidth _columnTwoHeadingWidth)
        (set! _list (JR.send (JR.get-field f_highScores this) jm_getList_0))
        (set! _size (JR.send _list jm_size_0))
        (set! _vectorIndex 0)
        (set! _highScore JR.null)
        (let/ec jbreak (let jloop () (when (and (< _vectorIndex _size) (< (JR.i32 (* _charHeight _index)) (JR.i32 (- _height (JR.i32 (* _charHeight 2))))))
                (let/ec jcontinue
            (set! _highScore (vector-ref (JR.get-field f_objectArray _list) _vectorIndex))
            (set! _nextScoreWidth (JR.send (JR.send _graphics jm_getFont_0) jm_stringWidth_1 (JR.send _highScore jm_getScoreString_0)))
            (when (> _nextScoreWidth _largestSecondColumnWidth)
                (begin
                (set! _largestSecondColumnWidth _nextScoreWidth)))
            (set! _vectorIndex (JR.i32 (+ _vectorIndex 1)))) (jloop))))
        (set! _vectorIndex 0)
        (let/ec jbreak (let jloop () (when (and (< _vectorIndex _size) (< (JR.i32 (* _charHeight _index)) (JR.i32 (- _height (JR.i32 (* _charHeight 2))))))
                (let/ec jcontinue
            (set! _highScore (vector-ref (JR.get-field f_objectArray _list) _vectorIndex))
            (JR.send _graphics jm_drawString_4 (JR.send _highScore jm_getName_0) 10 (JR.i32 (* _charHeight _index)) (JR.get-field f_anchor this))
            (JR.send _graphics jm_drawString_4 (JR.send _highScore jm_getScoreString_0) (JR.i32 (- (JR.i32 (- _width 10)) _largestSecondColumnWidth)) (JR.i32 (* _charHeight _index)) (JR.get-field f_anchor this))
            (set! _index (JR.i32 (+ _index 1)))
            (set! _vectorIndex (JR.i32 (+ _vectorIndex 1)))) (jloop)))))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicColor this _basicColor))))
    (define/public (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicColor this)))))
    (define/public (jm_setHighScores_1 _highScores)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_highScores this _highScores))))))
(define (HighScoresPaintable.jclassValue) HighScoresPaintable%)
(JR.registerType "HighScoresPaintable" HighScoresPaintable%)

(JR.registerClass! HighScoresPaintable% Paintable% #f)

(define (HighScoresPaintable.jinit_0 this)
  (Paintable.jinit_0 this)
    (JR.set-field! f_displayInfoSingleton this (DisplayInfoSingleton.jm_getInstance_0))
    (JR.set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (JR.set-field! f_basicColor this (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    (JR.set-field! f_highScores this (NullHighScoresSingletonFactory.jm_getInstance_0))
    (JR.set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    
    (let ()
      (let/ec jreturn (void))))
(define (HighScoresPaintable.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new HighScoresPaintable% [jclass "HighScoresPaintable"]))
  (HighScoresPaintable.jinit_0 this)
  this)



