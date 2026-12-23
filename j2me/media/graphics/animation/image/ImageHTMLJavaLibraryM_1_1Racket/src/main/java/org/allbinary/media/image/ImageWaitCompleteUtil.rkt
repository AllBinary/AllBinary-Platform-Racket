#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../allbinary_java.rkt"
  "./ImageCompleteUtil.rkt")
(lazy-require ["../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageCompleteUtil.rkt"))

(define ImageWaitCompleteUtil%
  (class ImageCompleteUtil%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageWaitCompleteUtil")
    (field [f_logUtil JR.null])
    (define/override (jm_waitForImage_2 _image _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_timeDelayHelper this) jm_setStartTimeTNT_0)
        (JR.send this jm_waitForATime_3 _image _name (JR.get-field f_timeDelayHelper this)))))
    (define/override (jm_handleTimeout_1 _name)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTimeTNT_0)
            (begin
            (raise (JR.newException "Exception" (JR.concat "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " _name))))))))
    (define/override (jm_waitForATime_3 _image _name _timeDelayHelper)
    (let ([_playnImage JR.null][_playnCoreImage JR.null])
      (let/ec jreturn
        (set! _playnImage _image)
        (set! _playnCoreImage (JR.send _playnImage jm_getImage_0))
        (let/ec jbreak (let jloop () (when (or (not (JR.send _playnCoreImage jm_isReady_0)) (<= (JR.i32 (+ (JR.send _playnCoreImage jm_width_0) (JR.send _playnCoreImage jm_height_0))) 0))
                (let/ec jcontinue
            (when (JR.send _timeDelayHelper jm_isTimeTNT_0)
                (begin
                (raise (JR.newException "Exception" (JR.concat "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " _name)))))) (jloop))))
        (when (not (JR.send _image jm_isReady_0))
            (begin
            (JR.send _image jm_init_1 (JR.send _image jm_getImage_0)))))))
    (define/override (jm_waitForAll_0)
    (let ([_hashtable JR.null][_objectArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_allTimeDelayHelper this) jm_setStartTimeTNT_0)
        (set! _hashtable (JR.send (GameFeatureImageCacheFactory.jm_getInstance_0) jm_getHashtableP_0))
        (set! _objectArray (JR.send (HashtableUtil.jm_getInstance_0) jm_getKeysAsArray_1 _hashtable))
        (set! _size (JR.length _objectArray))
        (PreLogUtil.jm_put_3 (JR.concat "Image Total: " (JR.str _size)) this "waitForAll")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send this jm_waitForATime_3 (JR.send _hashtable jm_get_1 (vector-ref _objectArray _index)) (vector-ref _objectArray _index) (JR.get-field f_allTimeDelayHelper this)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ImageWaitCompleteUtil.jclassValue) ImageWaitCompleteUtil%)
(JR.registerType "ImageWaitCompleteUtil" ImageWaitCompleteUtil%)

(JR.registerClass! ImageWaitCompleteUtil% ImageCompleteUtil% #f)

(define (ImageWaitCompleteUtil.jinit_0 this)
  (ImageCompleteUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 18000))
    (set-field! f_allTimeDelayHelper this (TimeDelayHelper.jnew_1 120000))
    (let ()
      (let/ec jreturn (void))))
(define (ImageWaitCompleteUtil.jnew_0)
  (JR.clinitChain ImageCompleteUtil%)
  (define this (new ImageWaitCompleteUtil% [jclass "ImageWaitCompleteUtil"]))
  (ImageWaitCompleteUtil.jinit_0 this)
  this)



