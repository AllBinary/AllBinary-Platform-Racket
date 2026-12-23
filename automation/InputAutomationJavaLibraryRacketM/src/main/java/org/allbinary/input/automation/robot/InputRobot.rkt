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
;; package org.allbinary.input.automation.robot

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Robot.rkt"
  "../../../../../java/awt/GraphicsDevice.rkt"
  "../../../../../java/awt/MouseInfo.rkt"
  "../../../../../java/awt/Point.rkt"
  "../../../../../java/awt/Rectangle.rkt"
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./InputRobotInterface.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/PointHelper.rkt" (PointHelper.jm_getCenterPoint_1)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./InputRobotInterface.rkt"))

(define InputRobot%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.InputRobot")
    (field [f_logUtil JR.null])
    (field [f_robot JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputRobot.jstatic_NAME)))))
    (define/public (jm_getHelpSet_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getMousePoint_0)
    (let ([_point JR.null])
      (let/ec jreturn
        (set! _point (JR.send (MouseInfo.jm_getPointerInfo_0) jm_getLocation_0))
        (jreturn _point))))
    (define/public (jm_mouseMoveToTarget_3 _rectangle _x _y)
    (let ([_point JR.null][_message JR.null])
      (let/ec jreturn
        (set! _point (PointHelper.jm_getCenterPoint_1 _rectangle))
        (JR.send (JR.get-field f_robot this) jm_mouseMove_2 (JR.i32 (+ (JR.get-field f_x _point) _x)) (JR.i32 (+ (JR.get-field f_y _point) _y)))
        (set! _message (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Moved Mouse To: x: ") jm_appendint_1 (JR.get-field f_x _point)) jm_append_1 " y: ") jm_appendint_1 (JR.get-field f_y _point)) jm_append_1 " in the middle of: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _rectangle)) jm_toString_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 _message this "moveMouseToTarget"))))
    (define/public (jm_mouseMove_1 _point)
    (let ()
      (let/ec jreturn
        (JR.send this jm_mouseMove_2 (JR.get-field f_x _point) (JR.get-field f_y _point)))))
    (define/public (jm_mouseMove_2 jp1 jp2)
      (cond
        [(and (exact-integer? jp1) (exact-integer? jp2))
         ((lambda (_x _y)
    (let ([_message JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_mouseMove_2 _x _y)
        (set! _message (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Moved Mouse To: x: ") jm_appendint_1 _x) jm_append_1 " y: ") jm_appendint_1 _y) jm_toString_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 _message this "moveMouse")))) jp1 jp2)]
        [else
         ((lambda (_x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_mouseMove_2 _x _y)))) jp1 jp2)]))
    (define/public (jm_mouseMoveToTarget_1 _rectangle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_mouseMoveToTarget_3 _rectangle 0 0))))
    (define/public (jm_createScreenCapture_1 _screenRect)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_robot this) jm_createScreenCapture_1 _screenRect)))))
    (define/public (jm_delay_1 _ms)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_delay_1 _ms))))
    (define/public (jm_getAutoDelay_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_robot this) jm_getAutoDelay_0)))))
    (define/public (jm_getPixelColor_2 _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_robot this) jm_getPixelColor_2 _x _y)))))
    (define/public (jm_isAutoWaitForIdle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_robot this) jm_isAutoWaitForIdle_0)))))
    (define/public (jm_keyPress_1 _keycode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_keyPress_1 _keycode))))
    (define/public (jm_keyRelease_1 _keycode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_keyRelease_1 _keycode))))
    (define/public (jm_mousePress_1 _buttons)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_mousePress_1 _buttons))))
    (define/public (jm_mouseRelease_1 _buttons)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_mouseRelease_1 _buttons))))
    (define/public (jm_mouseWheel_1 _wheelAmt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_mouseWheel_1 _wheelAmt))))
    (define/public (jm_setAutoDelay_1 _ms)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_setAutoDelay_1 _ms))))
    (define/public (jm_setAutoWaitForIdle_1 _isOn)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_setAutoWaitForIdle_1 _isOn))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_robot this) jm_toString_0)))))
    (define/public (jm_waitForIdle_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_robot this) jm_waitForIdle_0))))
    (define/public (jm_on_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_off_0)
    (let ()
      (let/ec jreturn (void))))))
(define (InputRobot.jclassValue) InputRobot%)
(JR.registerType "InputRobot" InputRobot%)

(define InputRobot.jcell_NAME 'jnone)
(define (InputRobot.jstatic_NAME)
  (when (eq? InputRobot.jcell_NAME 'jnone) (set! InputRobot.jcell_NAME "Java Robot"))
  InputRobot.jcell_NAME)
(define (InputRobot.jsetstatic_NAME value) (set! InputRobot.jcell_NAME value))

(define (InputRobot.jinit_1 this _graphicsDevice)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_robot this (Robot.jnew_1 _graphicsDevice)))))
(define (InputRobot.jnew_1 _graphicsDevice)
  (define this (new InputRobot% [jclass "InputRobot"]))
  (InputRobot.jinit_1 this _graphicsDevice)
  this)



