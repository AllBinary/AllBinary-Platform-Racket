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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/input/media/image/InputImageIOInterfaceFactory.rkt" (InputImageIOInterfaceFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageActionScriptOutputProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor")
    (field [f_logUtil JR.null])))
(define (ImageActionScriptOutputProcessor.jclassValue) ImageActionScriptOutputProcessor%)
(JR.registerType "ImageActionScriptOutputProcessor" ImageActionScriptOutputProcessor%)

(define (ImageActionScriptOutputProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageActionScriptOutputProcessor.jnew_0)
  (define this (new ImageActionScriptOutputProcessor% [jclass "ImageActionScriptOutputProcessor"]))
  (ImageActionScriptOutputProcessor.jinit_0 this)
  this)

(define (ImageActionScriptOutputProcessor.jm_process_2 _imageActionScriptOutputInterface _frame)
    (let ([_logUtil JR.null][_commonStrings JR.null][_imageTypes JR.null][_vector JR.null][_size JR.null][_imageType JR.null][_imageIOInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.concat "Start - Processing at: " (JR.send _imageActionScriptOutputInterface jm_toString_0)) "ImageActionScriptOutputProcessor" (JR.get-field f_PROCESS _commonStrings))
        (set! _imageTypes (JR.send _imageActionScriptOutputInterface jm_getImageTypes_0))
        (set! _vector (JR.send _imageTypes jm_getVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _imageType (JR.send _vector jm_get_1 _index))
            (set! _imageIOInterface (InputImageIOInterfaceFactory.jm_getInstance_1 _imageType))
            (JR.send _imageIOInterface jm_save_1 _frame))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))



