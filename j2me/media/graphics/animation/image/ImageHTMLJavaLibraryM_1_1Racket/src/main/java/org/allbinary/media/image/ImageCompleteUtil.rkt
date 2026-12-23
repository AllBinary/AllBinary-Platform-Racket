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
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageCompleteUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageCompleteUtil")
    (field [f_ISREADY JR.null])
    (field [f_COMPLETE JR.null])
    (define/public (jm_waitForImage_2 _image _name)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isReady_3 _image _name _timeDelayHelper)
    (let ([_playnImage JR.null][_playnCoreImage JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _playnImage _image)
        (set! _playnCoreImage (JR.send _playnImage jm_getImage_0))
        (when (or (not (JR.send _playnCoreImage jm_isReady_0)) (<= (JR.i32 (+ (JR.send _playnCoreImage jm_width_0) (JR.send _playnCoreImage jm_height_0))) 0))
            (begin
            (JR.send this jm_handleTimeout_1 _name)
            (jreturn #f)))
        (when (not (JR.send _image jm_isReady_0))
            (begin
            (JR.send _image jm_init_1 (JR.send _image jm_getImage_0))
            (when (not (JR.send _image jm_isReady_0))
                (begin
                (PreLogUtil.jm_put_3 (JR.concat "Waiting for Not Ready Image: " (JR.send _image jm_getName_0)) this (JR.get-field f_ISREADY this))))))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_COMPLETE this) (JR.send _image jm_getName_0)) this (JR.get-field f_SUCCESS _commonStrings))
        (jreturn #t))))
    (define/public (jm_handleTimeout_1 _name)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_waitForAll_0)
    (let ()
      (let/ec jreturn (void))))))
(define (ImageCompleteUtil.jclassValue) ImageCompleteUtil%)
(JR.registerType "ImageCompleteUtil" ImageCompleteUtil%)

(define ImageCompleteUtil.jcell_instance 'jnone)
(define (ImageCompleteUtil.jstatic_instance)
  (when (eq? ImageCompleteUtil.jcell_instance 'jnone) (set! ImageCompleteUtil.jcell_instance (ImageCompleteUtil.jnew_0)))
  ImageCompleteUtil.jcell_instance)
(define (ImageCompleteUtil.jsetstatic_instance value) (set! ImageCompleteUtil.jcell_instance value))

(define (ImageCompleteUtil.jinit_0 this)
    (set-field! f_ISREADY this "isReady")
    (set-field! f_COMPLETE this "Image loading complete for: ")
  (void))
(define (ImageCompleteUtil.jnew_0)
  (define this (new ImageCompleteUtil% [jclass "ImageCompleteUtil"]))
  (ImageCompleteUtil.jinit_0 this)
  this)

(define (ImageCompleteUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageCompleteUtil.jstatic_instance)))))



