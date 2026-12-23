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
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas.rkt"
  "../../../../../org/allbinary/game/input/event/RawKeyEventListener.rkt")
(lazy-require ["../../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isJ2ME_0)])
(lazy-require ["../../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/PlatformKeyFactory.rkt" (PlatformKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/form/item/validation/TextItemVisitor.rkt" (TextItemVisitor.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./ABTextFieldItem.rkt" (ABTextFieldItem.jnew_10)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/input/event/RawKeyEventListener.rkt"))

(define CustomTextBox%
  (class GameCommandCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.CustomTextBox")
    (field [f_textFieldItem JR.null])
    (field [f_inputFactory JR.null])
    (define/public (jm_submit_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onEventRaw_3 _keyCode _deviceId _repeated)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START (JR.get-field f_commonStrings this))) jm_appendint_1 _keyCode) jm_toString_0) this "onEvent")
        (JR.send this jm_keyPressedByDevice_2 _keyCode _deviceId))))
    (define/override (jm_keyPressed_1 _keyCode)
    (let ()
      (let/ec jreturn
        (JR.send this jm_keyPressedByDevice_2 _keyCode 0))))
    (define/override (jm_keyReleased_1 _keyCode)
    (let ()
      (let/ec jreturn
        (JR.send this jm_keyReleasedByDevice_2 _keyCode 0))))
    (define/override (jm_keyRepeated_1 _keyCode)
    (let ()
      (let/ec jreturn
        (JR.send this jm_keyRepeatedByDevice_2 _keyCode 0))))
    (define/override (jm_keyPressedByDevice_2 _keyCode _deviceId)
    (let ([_platformKeyFactory JR.null][_input JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_KEY_PRESSED (JR.get-field f_gameInputStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _keyCode) jm_toString_0) this (JR.get-field f_KEY_PRESSED (JR.get-field f_gameInputStrings this)))
            (set! _platformKeyFactory (PlatformKeyFactory.jm_getInstance_0))
            (set! _input (JR.send (JR.get-field f_inputFactory this) jm_getInstanceById_1 _keyCode))
            (if (JR.send _platformKeyFactory jm_isSubmission_1 _input)
                (begin
                (JR.send this jm_submit_0))
                (begin
                (JR.send (JR.get-field f_textFieldItem this) jm_keyPressed_1 _keyCode)))))))
    (define/override (jm_keyReleasedByDevice_2 _keyCode _deviceId)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_setColor_1 (JR.get-field f_backgroundColor this))
        (JR.send _graphics jm_fillRect_4 0 0 (JR.send (JR.get-field f_displayInfo this) jm_getLastWidth_0) (JR.send (JR.get-field f_displayInfo this) jm_getLastHeight_0))
        (JR.send _graphics jm_setColor_1 (JR.get-field f_foregroundColor this))
        (when (not (J2MEUtil.jm_isJ2ME_0))
            (begin
            (JR.send _graphics jm_drawString_4 (JR.send this jm_getTitle_0) 8 1 0)))
        (JR.send this jm_paintXY_3 _graphics 8 (JR.i32 (+ (JR.send (JR.send _graphics jm_getFont_0) jm_getHeight_0) 2)))
        (super jm_paint_1 _graphics))))
    (define/public (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_textFieldItem this) jm_paintXY_3 _graphics _x _y))))
    (define/public (jm_getTextFieldItem_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_textFieldItem this)))))))
(define (CustomTextBox.jclassValue) CustomTextBox%)
(JR.registerType "CustomTextBox" CustomTextBox%)

(JR.registerClass! CustomTextBox% GameCommandCanvas% #f)

(define (CustomTextBox.jinit_8 this _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
  (GameCommandCanvas.jinit_4 this _cmdListener _label _backgroundBasicColor _foregroundBasicColor)
    
    (set-field! f_inputFactory this (InputFactory.jm_getInstance_0))
    (let ([_stringUtil JR.null][_textFieldItem JR.null])
      (let/ec jreturn
        (void)
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _textFieldItem (ABTextFieldItem.jnew_10 this (TextItemVisitor.jnew_0) (JR.get-field f_EMPTY_STRING _stringUtil) (JR.get-field f_EMPTY_STRING _stringUtil) _maxSize 0 (JR.get-field f_EMPTY_STRING _stringUtil) _font _backgroundBasicColor _foregroundBasicColor))
        (JR.send _textFieldItem jm_setString_1 _text)
        (JR.set-field! f_textFieldItem this _textFieldItem)
        (JR.send this jm_setTitle_1 _label))))
(define (CustomTextBox.jnew_8 _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain GameCommandCanvas%)
  (define this (new CustomTextBox% [jclass "CustomTextBox"]))
  (CustomTextBox.jinit_8 this _cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor)
  this)



