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
(lazy-require ["../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageCompleteUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageCompleteUtil")
    (field [f_timeDelayHelper JR.null])
    (field [f_allTimeDelayHelper JR.null])
    (define/public (jm_waitForImage_2 _image _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_timeDelayHelper this) jm_setStartTime_0)
        (JR.send this jm_waitForATime_3 _image _name (JR.get-field f_timeDelayHelper this)))))
    (define/public (jm_isReady_3 _image _name _timeDelayHelper)
    (let ([_playnImage JR.null])
      (let/ec jreturn
        (set! _playnImage _image)
        (when (and (not (JR.send (JR.send _playnImage jm_getImage_0) jm_isReady_0)) (eq? (JR.i32 (+ (JR.send (JR.send _playnImage jm_getImage_0) jm_width_0) (JR.send (JR.send _playnImage jm_getImage_0) jm_height_0))) 0))
            (begin
            (when (JR.send _timeDelayHelper jm_isTime_0)
                (begin
                (raise (JR.newException "Exception" (JR.concat "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " _name)))))
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_waitForATime_3 _image _name _timeDelayHelper)
    (let ([_playnImage JR.null])
      (let/ec jreturn
        (set! _playnImage _image)
        (let/ec jbreak (let jloop () (when (and (not (JR.send (JR.send _playnImage jm_getImage_0) jm_isReady_0)) (eq? (JR.i32 (+ (JR.send (JR.send _playnImage jm_getImage_0) jm_width_0) (JR.send (JR.send _playnImage jm_getImage_0) jm_height_0))) 0))
                (let/ec jcontinue
            (when (JR.send _timeDelayHelper jm_isTime_0)
                (begin
                (raise (JR.newException "Exception" (JR.concat "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " _name)))))) (jloop)))))))
    (define/public (jm_waitForAll_0)
    (let ([_hashtable JR.null][_objectArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_allTimeDelayHelper this) jm_setStartTime_0)
        (set! _hashtable (JR.send (GameFeatureImageCacheFactory.jm_getInstance_0) jm_getHashtable_0))
        (set! _objectArray (JR.send (HashtableUtil.jm_getInstance_0) jm_getKeysAsArray_1 _hashtable))
        (set! _size (JR.length _objectArray))
        (PreLogUtil.jm_put_3 (JR.concat "Total: " (JR.str _size)) this "waitForAll")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send this jm_waitForATime_3 (JR.send _hashtable jm_get_1 (vector-ref _objectArray _index)) (vector-ref _objectArray _index) (JR.get-field f_allTimeDelayHelper this)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ImageCompleteUtil.jclassValue) ImageCompleteUtil%)
(JR.registerType "ImageCompleteUtil" ImageCompleteUtil%)

(define ImageCompleteUtil.jcell_instance 'jnone)
(define (ImageCompleteUtil.jstatic_instance)
  (when (eq? ImageCompleteUtil.jcell_instance 'jnone) (set! ImageCompleteUtil.jcell_instance (ImageCompleteUtil.jnew_0)))
  ImageCompleteUtil.jcell_instance)
(define (ImageCompleteUtil.jsetstatic_instance value) (set! ImageCompleteUtil.jcell_instance value))

(define (ImageCompleteUtil.jinit_0 this)
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 18000))
    (set-field! f_allTimeDelayHelper this (TimeDelayHelper.jnew_1 120000))
  (void))
(define (ImageCompleteUtil.jnew_0)
  (define this (new ImageCompleteUtil% [jclass "ImageCompleteUtil"]))
  (ImageCompleteUtil.jinit_0 this)
  this)

(define (ImageCompleteUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageCompleteUtil.jstatic_instance)))))



