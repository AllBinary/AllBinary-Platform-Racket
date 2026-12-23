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
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "./ScrollCurrentSelectionForm.rkt")
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isJ2ME_0 J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/vector/RectangleAdjustedAnimation.rkt" (RectangleAdjustedAnimation.jnew_5)])
(lazy-require ["../../../../org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.rkt" (RectangleFilledAdjustedAnimation.jnew_5)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["./ItemPaintableFactory.rkt" (ItemPaintableFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ScrollCurrentSelectionForm.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define CommandCurrentSelectionForm%
  (class ScrollCurrentSelectionForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.CommandCurrentSelectionForm")
    (inherit/super jm_getSelectedIndex_0)
    (field [f_selectedAnimationArray JR.null])
    (field [f_unSelectedAnimationArray JR.null])
    (define/public (jm_centeredLeft_1 _width)
    (let ()
      (let/ec jreturn
        (jreturn (JR.idiv (JR.i32 (- (JR.send (JR.get-field f_rectangle this) jm_getMaxX_0) _width)) 2)))))
    (define/override (jm_getXVerticalForm_4 _index _item _dx _dy)
    (let ([_buttonWidth JR.null])
      (let/ec jreturn
        (set! _buttonWidth (JR.i32 (- (JR.i32 (+ (JR.send _item jm_getMinimumWidth_0) (JR.get-field f_border this))) (CommandCurrentSelectionForm.jstatic_BUTTON_GAP))))
        (jreturn (JR.i32 (+ (JR.i32 (+ (JR.i32 (- (JR.send this jm_centeredLeft_1 _buttonWidth) _dx)) (JR.get-field f_halfBorder this))) (CommandCurrentSelectionForm.jstatic_BUTTON_GAP)))))))
    (define/override (jm_getSelectedIndexForPointVerticalDx_4 _index _item _dx _dy)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_centeredLeft_1 (JR.i32 (+ (JR.send _item jm_getMinimumWidth_0) (JR.get-field f_border this))))))))
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateAll_2 _graphics (JR.send this jm_getAllitems_0))
        (super jm_updateMeasurement_1 _graphics))))
    (define/public (jm_initAnimations_0)
    (let ([_nullAnimation JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nullAnimation (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
        (begin
            (set! _index (JR.length (JR.get-field f_selectedAnimationArray this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_selectedAnimationArray this) _index _nullAnimation)) (jloop)))))
        (begin
            (set! _index (JR.length (JR.get-field f_unSelectedAnimationArray this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_unSelectedAnimationArray this) _index _nullAnimation)) (jloop))))))))
    (define/public (jm_addAll_1 _items)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.length _items))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send this jm_addAt_2 _index (vector-ref _items _index))) (jloop))))))))
    (define/public (jm_addAt_2 _index _item)
    (let ([_basicColorFactory JR.null][_buttonColor JR.null][_selectedButtonColor JR.null][_width JR.null][_height JR.null][_adjustedBorder JR.null][_offset JR.null][_rectWidth JR.null][_rectHeight JR.null])
      (let/ec jreturn
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set! _buttonColor (JR.get-field f_TRANSPARENT_GREY _basicColorFactory))
        (set! _selectedButtonColor (JR.get-field f_TRANSPARENT_RED _basicColorFactory))
        (set! _width (JR.send _item jm_getMinimumWidth_0))
        (set! _height (JR.send _item jm_getMinimumHeight_0))
        (set! _adjustedBorder (CommandCurrentSelectionForm.jstatic_BUTTON_GAP))
        (set! _offset (JR.i32 (- (JR.i32 (+ (JR.get-field f_halfBorder this) _adjustedBorder)))))
        (set! _rectWidth (JR.i32 (- (JR.i32 (+ _width (JR.get-field f_border this))) _adjustedBorder)))
        (set! _rectHeight (JR.i32 (- (JR.i32 (+ _height (JR.get-field f_border this))) _adjustedBorder)))
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (begin
            (vector-set! (JR.get-field f_selectedAnimationArray this) _index (RectangleAdjustedAnimation.jnew_5 _rectWidth _rectHeight _offset _offset _selectedButtonColor)))
            (begin
            (vector-set! (JR.get-field f_selectedAnimationArray this) _index (RectangleFilledAdjustedAnimation.jnew_5 _rectWidth _rectHeight _offset _offset _selectedButtonColor))))
        (set! _adjustedBorder 4)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (begin
            (vector-set! (JR.get-field f_unSelectedAnimationArray this) _index (RectangleAdjustedAnimation.jnew_5 _rectWidth _rectHeight _offset _offset _buttonColor)))
            (begin
            (vector-set! (JR.get-field f_unSelectedAnimationArray this) _index (RectangleFilledAdjustedAnimation.jnew_5 _rectWidth _rectHeight _offset _offset _buttonColor)))))))
    (define/public (jm_updateAll_2 _graphics _items)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.length _items))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send (vector-ref _items _index) jm_preMeasurement_1 _graphics)
            (JR.send this jm_updateAt_2 _index (vector-ref _items _index))) (jloop))))))))
    (define/public (jm_updateAt_2 _index _item)
    (let ([_basicColorFactory JR.null][_buttonColor JR.null][_selectedButtonColor JR.null][_width JR.null][_height JR.null][_adjustedBorder JR.null][_offset JR.null][_rectWidth JR.null][_rectHeight JR.null][_rectangleAdjustedAnimation JR.null])
      (let/ec jreturn
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set! _buttonColor (JR.get-field f_TRANSPARENT_GREY _basicColorFactory))
        (set! _selectedButtonColor (JR.get-field f_TRANSPARENT_RED _basicColorFactory))
        (set! _width (JR.send _item jm_getMinimumWidth_0))
        (set! _height (JR.send _item jm_getMinimumHeight_0))
        (set! _adjustedBorder (CommandCurrentSelectionForm.jstatic_BUTTON_GAP))
        (set! _offset (JR.i32 (- (JR.i32 (+ (JR.get-field f_halfBorder this) _adjustedBorder)))))
        (set! _rectWidth (JR.i32 (- (JR.i32 (+ _width (JR.get-field f_border this))) _adjustedBorder)))
        (set! _rectHeight (JR.i32 (- (JR.i32 (+ _height (JR.get-field f_border this))) _adjustedBorder)))
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (begin
            (set! _rectangleAdjustedAnimation (vector-ref (JR.get-field f_selectedAnimationArray this) _index))
            (JR.send _rectangleAdjustedAnimation jm_setWidth_1 _rectWidth)
            (JR.send _rectangleAdjustedAnimation jm_setHeight_1 _rectHeight)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetX_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetY_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setBasicColorP_1 _selectedButtonColor))
            (begin
            (set! _rectangleAdjustedAnimation (vector-ref (JR.get-field f_selectedAnimationArray this) _index))
            (JR.send _rectangleAdjustedAnimation jm_setWidth_1 _rectWidth)
            (JR.send _rectangleAdjustedAnimation jm_setHeight_1 _rectHeight)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetX_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetY_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setBasicColorP_1 _selectedButtonColor)))
        (set! _adjustedBorder 4)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (begin
            (set! _rectangleAdjustedAnimation (vector-ref (JR.get-field f_unSelectedAnimationArray this) _index))
            (JR.send _rectangleAdjustedAnimation jm_setWidth_1 _rectWidth)
            (JR.send _rectangleAdjustedAnimation jm_setHeight_1 _rectHeight)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetX_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetY_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setBasicColorP_1 _buttonColor))
            (begin
            (set! _rectangleAdjustedAnimation (vector-ref (JR.get-field f_unSelectedAnimationArray this) _index))
            (JR.send _rectangleAdjustedAnimation jm_setWidth_1 _rectWidth)
            (JR.send _rectangleAdjustedAnimation jm_setHeight_1 _rectHeight)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetX_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setOffsetY_1 _offset)
            (JR.send _rectangleAdjustedAnimation jm_setBasicColorP_1 _buttonColor))))))
    (define/public (jm_getSelectedCommand_0)
    (let ([_index JR.null][_commandTextItem JR.null])
      (let/ec jreturn
        (set! _index (super jm_getSelectedIndex_0))
        (set! _commandTextItem (JR.send this jm_get_1 _index))
        (jreturn (JR.send _commandTextItem jm_getCommand_0)))))
    (define/override (jm_append_1 _item)
    (let ([_result JR.null])
      (let/ec jreturn
        (set! _result (super jm_append_1 _item))
        (JR.send this jm_addAt_2 _result _item)
        (jreturn _result))))
    (define/override (jm_delete_1 _itemNum)
    (let ()
      (let/ec jreturn
        (super jm_delete_1 _itemNum))))
    (define/override (jm_deleteAll_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_initAnimations_0)
        (super jm_deleteAll_0))))
    (define/override (jm_insert_2 _itemNum _item)
    (let ()
      (let/ec jreturn
        (super jm_insert_2 _itemNum _item))))
    (define/override (jm_set_2 _itemNum _item)
    (let ()
      (let/ec jreturn
        (super jm_set_2 _itemNum _item))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (super jm_paint_1 _graphics))))
    (define/override (jm_paintItem_5 _graphics _index _item _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_selectedAnimationArray this) _index) jm_paintXY_3 _graphics _x _y)
        (jreturn (super jm_paintItem_5 _graphics _index _item _x _y)))))
    (define/override (jm_paintUnselectedItem_5 _graphics _index _item _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_unSelectedAnimationArray this) _index) jm_paintXY_3 _graphics _x _y)
        (jreturn (super jm_paintUnselectedItem_5 _graphics _index _item _x _y)))))))
(define (CommandCurrentSelectionForm.jclassValue) CommandCurrentSelectionForm%)
(JR.registerType "CommandCurrentSelectionForm" CommandCurrentSelectionForm%)

(JR.registerClass! CommandCurrentSelectionForm% ScrollCurrentSelectionForm% #f)

(define CommandCurrentSelectionForm.jcell_BUTTON_GAP 'jnone)
(define (CommandCurrentSelectionForm.jstatic_BUTTON_GAP)
  (when (eq? CommandCurrentSelectionForm.jcell_BUTTON_GAP 'jnone) (set! CommandCurrentSelectionForm.jcell_BUTTON_GAP 3))
  CommandCurrentSelectionForm.jcell_BUTTON_GAP)
(define (CommandCurrentSelectionForm.jsetstatic_BUTTON_GAP value)
  (JR.clinitChain ScrollCurrentSelectionForm%) (set! CommandCurrentSelectionForm.jcell_BUTTON_GAP value))

(define (CommandCurrentSelectionForm.jinit_6 this _title _items _border _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor)
  (ScrollCurrentSelectionForm.jinit_8 this _title _items (ItemPaintableFactory.jm_getInstance_0) _border (JR.i32 (- 3)) _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor)
    (set-field! f_selectedAnimationArray this (JR.newArray JR.null 16))
    (set-field! f_unSelectedAnimationArray this (JR.newArray JR.null 16))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initAnimations_0)
        (JR.send this jm_addAll_1 _items))))
(define (CommandCurrentSelectionForm.jnew_6 _title _items _border _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ScrollCurrentSelectionForm%)
  (define this (new CommandCurrentSelectionForm% [jclass "CommandCurrentSelectionForm"]))
  (CommandCurrentSelectionForm.jinit_6 this _title _items _border _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor)
  this)



