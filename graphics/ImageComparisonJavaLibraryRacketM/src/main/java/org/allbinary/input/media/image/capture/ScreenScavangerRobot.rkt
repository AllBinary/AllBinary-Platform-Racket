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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Dimension.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../java/awt/Toolkit.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ScreenScavangerRobot%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.ScreenScavangerRobot")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getScreenAsBufferedImages_0)
    (let ([_dimScreenSize JR.null][_rectScreenSize JR.null][_robotHashtable JR.null][_bufferedImageArray JR.null][_index JR.null][_inputRobotInterface JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getScreenAsBufferedImages")
        (set! _dimScreenSize (JR.send (Toolkit.jm_getDefaultToolkit_0) jm_getScreenSize_0))
        (set! _rectScreenSize (Rectangle.jnew_1 _dimScreenSize))
        (set! _robotHashtable (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_0))
        (set! _bufferedImageArray (JR.newArray JR.null 1))
        (set! _index 0)
        (set! _inputRobotInterface (JR.send _robotHashtable jm_get_1 "Java Robot"))
        (vector-set! _bufferedImageArray _index (JR.send _inputRobotInterface jm_createScreenCapture_1 _rectScreenSize))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Finish" this "getScreenAsBufferedImages")
        (jreturn _bufferedImageArray))))))
(define (ScreenScavangerRobot.jclassValue) ScreenScavangerRobot%)
(JR.registerType "ScreenScavangerRobot" ScreenScavangerRobot%)

(define (ScreenScavangerRobot.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ScreenScavangerRobot.jnew_0)
  (define this (new ScreenScavangerRobot% [jclass "ScreenScavangerRobot"]))
  (ScreenScavangerRobot.jinit_0 this)
  this)



