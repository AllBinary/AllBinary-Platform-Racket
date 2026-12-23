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
  "../../../../../java/awt/Point.rkt"
  "../../../../../java/awt/Rectangle.rkt"
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../org/allbinary/input/automation/AbstractInputRobot.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./InputRobotInterface.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/PointFactory.rkt" (PointFactory.jm_getInstance_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/input/automation/AbstractInputRobot.rkt"))
(provide (all-from-out "./InputRobotInterface.rkt"))

(define NullInputRobot%
  (class AbstractInputRobot%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.NullInputRobot")
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullInputRobot.jstatic_NAME)))))
    (define/override (jm_getHelpSet_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getMousePoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (PointFactory.jm_getInstance_2 0 0)))))
    (define/public (jm_keyPress_1 _keycode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "KeyCode: " (JR.str _keycode)) this "keyPress"))))
    (define/public (jm_keyRelease_1 _keycode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "KeyCode: " (JR.str _keycode)) this "keyRelease"))))
    (define/override (jm_mouseMove_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "X: " (JR.str _x)) " Y: ") (JR.str _y)) this "mouseMove"))))
    (define/public (jm_mousePress_1 _buttons)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Buttons: " (JR.str _buttons)) this "mousePress"))))
    (define/public (jm_mouseRelease_1 _buttons)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Buttons: " (JR.str _buttons)) this "mouseRelease"))))
    (define/public (jm_createScreenCapture_1 _screenRect)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_delay_1 _ms)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getAutoDelay_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_getPixelColor_2 _x _y)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_isAutoWaitForIdle_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_mouseWheel_1 _wheelAmt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setAutoDelay_1 _ms)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setAutoWaitForIdle_1 _isOn)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn "DirectXWindowsInputRobot"))))
    (define/public (jm_waitForIdle_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_mouseMove_1 _point)
    (let ()
      (let/ec jreturn
        (super jm_mouseMove_1 _point))))
    (define/override (jm_mouseMoveToTarget_1 _rectangle)
    (let ()
      (let/ec jreturn
        (super jm_mouseMoveToTarget_1 _rectangle))))
    (define/override (jm_mouseMoveToTarget_3 _rectangle _x _y)
    (let ()
      (let/ec jreturn
        (super jm_mouseMoveToTarget_3 _rectangle _x _y))))))
(define (NullInputRobot.jclassValue) NullInputRobot%)
(JR.registerType "NullInputRobot" NullInputRobot%)

(JR.registerClass! NullInputRobot% AbstractInputRobot% #f)

(define NullInputRobot.jcell_LIBRARY_NAME 'jnone)
(define (NullInputRobot.jstatic_LIBRARY_NAME)
  (when (eq? NullInputRobot.jcell_LIBRARY_NAME 'jnone) (set! NullInputRobot.jcell_LIBRARY_NAME "null"))
  NullInputRobot.jcell_LIBRARY_NAME)
(define (NullInputRobot.jsetstatic_LIBRARY_NAME value)
  (JR.clinitChain AbstractInputRobot%) (set! NullInputRobot.jcell_LIBRARY_NAME value))

(define NullInputRobot.jcell_NAME 'jnone)
(define (NullInputRobot.jstatic_NAME)
  (when (eq? NullInputRobot.jcell_NAME 'jnone) (set! NullInputRobot.jcell_NAME "NULL"))
  NullInputRobot.jcell_NAME)
(define (NullInputRobot.jsetstatic_NAME value)
  (JR.clinitChain AbstractInputRobot%) (set! NullInputRobot.jcell_NAME value))

(define (NullInputRobot.jinit_0 this)
  (AbstractInputRobot.jinit_1 this JR.null)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (NullInputRobot.jnew_0)
  (JR.clinitChain AbstractInputRobot%)
  (define this (new NullInputRobot% [jclass "NullInputRobot"]))
  (NullInputRobot.jinit_0 this)
  this)



