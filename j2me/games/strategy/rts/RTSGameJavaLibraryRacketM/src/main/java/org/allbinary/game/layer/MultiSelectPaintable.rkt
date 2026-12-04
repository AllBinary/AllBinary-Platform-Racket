#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./SelectionHudPaintable.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./SelectionHudPaintable.rkt"))

(define MultiSelectPaintable%
  (class SelectionHudPaintable%
    (super-new)
    (field [f_rootNameList JR.null])
    (field [f_totalCharArray JR.null])
    (field [f_rootNamesString JR.null])
    (field [f_TOTAL JR.null])
    (field [f_totalWidth 0])
    (field [f_textLine2Y 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _font (send _graphics jm_getFont_0))
        (set-field! f_totalWidth this (send _font jm_stringWidth_1 (get-field f_TOTAL this)))
        (set-field! f_textLine2Y this (JR.i32 (+ (get-field f_y this) (send _font jm_getHeight_0)))))))
    (define/public (jm_update_1 _list)
    (let ([_size JR.null][_rtsLayer JR.null][_index JR.null][_COMMA_SEP JR.null][_stringBuffer JR.null][_rootName JR.null])
      (let/ec jreturn
        (send this jm_clear_0)
        (set! _size (send _list jm_size_0))
        (set-field! f_totalCharArray this (JR.className (send this jm_getPrimitiveLongUtil_0)))
        (begin
            (set! _index (JR.i32 (- (send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (send _list jm_get_1 _index))
            (when (not (send (get-field f_rootNameList this) jm_contains_1 (send _rtsLayer jm_getRootName_0)))
                (begin
                (send (get-field f_rootNameList this) jm_add_1 (send _rtsLayer jm_getRootName_0)))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set! _COMMA_SEP (get-field f_COMMA_SEP (CommonSeps.jm_getInstance_0)))
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _index (JR.i32 (- (send (get-field f_rootNameList this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rootName (send (get-field f_rootNameList this) jm_get_1 _index))
            (send _stringBuffer jm_append_1 _rootName)
            (when (not (= _index 0))
                (begin
                (send _stringBuffer jm_append_1 _COMMA_SEP))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set-field! f_rootNamesString this (send _stringBuffer jm_toString_0)))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (send (get-field f_rootNameList this) jm_clear_0))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (send _graphics jm_setColor_1 (get-field f_backgroundColor this))
        (send _graphics jm_drawRect_4 (send this jm_getX_0) (get-field f_y this) (send this jm_getWidth_0) (send this jm_getHeight_0))
        (send _graphics jm_setColor_1 (send this jm_getColor_0))
        (send _graphics jm_drawString_4 (get-field f_TOTAL this) (get-field f_textX this) (get-field f_y this) 0)
        (send _graphics jm_drawChars_6 (get-field f_totalCharArray this) 0 (JR.className (send this jm_getPrimitiveLongUtil_0)) (JR.i32 (+ (get-field f_textX this) (get-field f_totalWidth this))) (get-field f_y this) 0)
        (send _graphics jm_drawString_4 (get-field f_rootNamesString this) (get-field f_textX this) (get-field f_textLine2Y this) 0))))))
(define (MultiSelectPaintable.jclassValue) MultiSelectPaintable%)

(JR.registerClass! MultiSelectPaintable% SelectionHudPaintable% #f)

(define (MultiSelectPaintable.jinit_0 this)
  (SelectionHudPaintable.jinit_0 this)
    (set-field! f_rootNameList this (BasicArrayListD.jnew_0))
    (set-field! f_totalCharArray this (get-field f_NULL_CHAR_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_rootNamesString this (get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_TOTAL this "Total Selected: ")
    (set-field! f_backgroundColor this (JR.className (get-field f_GREY (BasicColorFactory.jm_getInstance_0))))
    
    
    (let ()
      (let/ec jreturn (void))))
(define (MultiSelectPaintable.jnew_0)
  (JR.clinitChain SelectionHudPaintable%)
  (define this (new MultiSelectPaintable% [jclass "MultiSelectPaintable"]))
  (MultiSelectPaintable.jinit_0 this)
  this)



