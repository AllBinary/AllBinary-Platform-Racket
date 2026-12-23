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
  "../../../../../java/awt/Rectangle.rkt"
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/Point.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define InputRobotInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.InputRobotInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getHelpSet_0)
      (raise (JR.newException "AbstractMethodError" "getHelpSet")))
    (define/public (jm_createScreenCapture_1 _screenRect)
      (raise (JR.newException "AbstractMethodError" "createScreenCapture")))
    (define/public (jm_delay_1 _ms)
      (raise (JR.newException "AbstractMethodError" "delay")))
    (define/public (jm_getAutoDelay_0)
      (raise (JR.newException "AbstractMethodError" "getAutoDelay")))
    (define/public (jm_getPixelColor_2 _x _y)
      (raise (JR.newException "AbstractMethodError" "getPixelColor")))
    (define/public (jm_isAutoWaitForIdle_0)
      (raise (JR.newException "AbstractMethodError" "isAutoWaitForIdle")))
    (define/public (jm_keyPress_1 _keycode)
      (raise (JR.newException "AbstractMethodError" "keyPress")))
    (define/public (jm_keyRelease_1 _keycode)
      (raise (JR.newException "AbstractMethodError" "keyRelease")))
    (define/public (jm_getMousePoint_0)
      (raise (JR.newException "AbstractMethodError" "getMousePoint")))
    (define/public (jm_mouseMove_2 _x _y)
      (raise (JR.newException "AbstractMethodError" "mouseMove")))
    (define/public (jm_mousePress_1 _buttons)
      (raise (JR.newException "AbstractMethodError" "mousePress")))
    (define/public (jm_mouseRelease_1 _buttons)
      (raise (JR.newException "AbstractMethodError" "mouseRelease")))
    (define/public (jm_mouseWheel_1 _wheelAmt)
      (raise (JR.newException "AbstractMethodError" "mouseWheel")))
    (define/public (jm_setAutoDelay_1 _ms)
      (raise (JR.newException "AbstractMethodError" "setAutoDelay")))
    (define/public (jm_setAutoWaitForIdle_1 _isOn)
      (raise (JR.newException "AbstractMethodError" "setAutoWaitForIdle")))
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))
    (define/public (jm_waitForIdle_0)
      (raise (JR.newException "AbstractMethodError" "waitForIdle")))
    (define/public (jm_mouseMove_1 _point)
      (raise (JR.newException "AbstractMethodError" "mouseMove")))
    (define/public (jm_mouseMoveToTarget_1 _rectangle)
      (raise (JR.newException "AbstractMethodError" "mouseMoveToTarget")))
    (define/public (jm_mouseMoveToTarget_3 _rectangle _x _y)
      (raise (JR.newException "AbstractMethodError" "mouseMoveToTarget")))))
(define (InputRobotInterface.jclassValue) InputRobotInterface%)
(JR.registerType "InputRobotInterface" InputRobotInterface%)

(define (InputRobotInterface.jinit_0 this)
  (void))
(define (InputRobotInterface.jnew_0)
  (define this (new InputRobotInterface% [jclass "InputRobotInterface"]))
  (InputRobotInterface.jinit_0 this)
  this)



