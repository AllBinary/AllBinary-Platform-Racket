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
;; package org.allbinary.input.automation

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/Point.rkt"
  "../../../../java/awt/Rectangle.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./PointHelper.rkt" (PointHelper.jm_getCenterPoint_1)])
(provide (all-defined-out))

(define AbstractInputRobot%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.AbstractInputRobot")
    (field [f_logUtil JR.null])
    (field [f_helpSet JR.null])
    (define/public (jm_getHelpSet_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_helpSet this)))))
    (define/public (jm_mouseMove_1 _point)
    (let ()
      (let/ec jreturn
        (JR.send this jm_mouseMove_2 (JR.get-field f_x _point) (JR.get-field f_y _point))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Moved Mouse To: x: " (JR.str (JR.get-field f_x _point))) " y: ") (JR.str (JR.get-field f_y _point))) this "moveMouse"))))
    (define/public (jm_mouseMoveToTarget_3 _rectangle _x _y)
    (let ([_point JR.null])
      (let/ec jreturn
        (set! _point (PointHelper.jm_getCenterPoint_1 _rectangle))
        (JR.send this jm_mouseMove_2 (JR.i32 (+ (JR.get-field f_x _point) _x)) (JR.i32 (+ (JR.get-field f_y _point) _y)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Moved Mouse To: x: " (JR.str (JR.get-field f_x _point))) " y: ") (JR.str (JR.get-field f_y _point))) " in the middle of: ") (JR.str _rectangle)) this "moveMouseToTarget"))))
    (define/public (jm_mouseMoveToTarget_1 _rectangle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_mouseMoveToTarget_3 _rectangle 0 0))))
    (define/public (jm_mouseMove_2 _x _y)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setHelpSet_1 _helpSet)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_helpSet this _helpSet))))))
(define (AbstractInputRobot.jclassValue) AbstractInputRobot%)
(JR.registerType "AbstractInputRobot" AbstractInputRobot%)

(define (AbstractInputRobot.jinit_1 this _helpSet)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setHelpSet_1 _helpSet))))
(define (AbstractInputRobot.jnew_1 _helpSet)
  (define this (new AbstractInputRobot% [jclass "AbstractInputRobot"]))
  (AbstractInputRobot.jinit_1 this _helpSet)
  this)



