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
;; package org.allbinary.image

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/io/InputStream.rkt"
  "../../../java/lang/Thread.rkt"
  "./ImageCacheBase.rkt")
(lazy-require ["../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/system/Memory.rkt" (Memory.jm_getInfo_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageCacheBase.rkt"))

(define ImageCache%
  (class ImageCacheBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageCache")
    (field [f_commonStrings JR.null])
    (field [f_tsUtil JR.null])
    (define/public (jm_addListener_1 _renderer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getIndex_1 _key)
    (let ([_gdResources JR.null][_resourceStringArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdResources (GDResources.jm_getInstance_0))
        (set! _resourceStringArray (JR.get-field f_resourceStringArray _gdResources))
        (set! _size (JR.length _resourceStringArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (eq? (vector-ref _resourceStringArray _index) _key)
                (begin
                (jreturn _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "unable to find key: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _key)) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
        (raise (JR.newException "RuntimeException")))))
    (define/override (jm_get_3 _caller _width _height)
    (let ([_foundIndex JR.null][_image JR.null][_widths JR.null])
      (let/ec jreturn
        (set! _foundIndex (JR.send this jm_getIndexWH_2 _width _height))
        (set! _image (JR.send this jm_getFromAvailable_3 _foundIndex _width _height))
        (when (eq? _image (NullImage.jstatic_NULL_IMAGE))
            (begin
            (JR.update! (JR.get-field f_volume this) jold (JR.i32 (+ jold (JR.i32 (* _width _height)))))
            (when (> (JR.get-field f_volume this) 32000)
                (begin
                (JR.send (JR.get-field f_tsUtil this) jm_gc_0)
                (JR.set-field! f_volume this 0)))
            (set! _image (JR.send this jm_createImage_3 _caller _width _height))
            (set! _widths (JR.get-field f_widths this))
            (when (> (JR.get-field f_nextIndex this) (JR.i32 (- (JR.length _widths) 1)))
                (begin
                (when (= _foundIndex (JR.i32 (- 1)))
                    (begin
                    (set! _foundIndex (JR.get-field f_nextIndex this))
                    (vector-set! _widths (JR.get-field f_nextIndex this) _width)
                    (vector-set! (JR.get-field f_heights this) (JR.get-field f_nextIndex this) _height)
                    (JR.update! (JR.get-field f_nextIndex this) jold (JR.i32 (+ jold 1)))))
                (JR.send (vector-ref (JR.get-field f_listOfList this) _foundIndex) jm_add_1 _image)))))
        (jreturn _image))))
    (define/override (jm_getWithKey_1 _key)
    (let ([_image JR.null][_resourceUtil JR.null][_resourceInputStream JR.null])
      (let/ec jreturn
        (set! _image (JR.send this jm_getImage_1 _key))
        (when (eq? _image (NullImage.jstatic_NULL_IMAGE))
            (begin
            (set! _resourceUtil (ResourceUtil.jm_getInstance_0))
            (set! _resourceInputStream (JR.classCall _resourceUtil 'jm_getResourceAsStream_1 _key))
            (when (JR.null? _resourceInputStream)
                (begin
                (raise (JR.newException "RuntimeException" (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Image resource is not available for key: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _key)) jm_toString_0)))))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception: Trying Again After GC" this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "InputStream: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _resourceInputStream)) jm_toString_0) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
                (JR.send (JR.get-field f_tsUtil this) jm_gc_0)
                (JR.send (JR.get-field f_tsUtil this) jm_gc_0)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (Memory.jm_getInfo_0) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
                (Thread.jm_sleep_1 100)
                (set! _image (JR.send this jm_createImageFromInputStream_2 _key _resourceInputStream))))])
                (set! _image (JR.send this jm_createImageFromInputStream_2 _key _resourceInputStream)))
            (if (J2MEUtil.jm_isHTML_0)
                (begin
                (void))
                (begin
                (JR.send _resourceInputStream jm_close_0)))
            (JR.send (JR.get-field f_hashtable this) jm_put_2 _key _image)))
        (jreturn _image))))
    (define/public (jm_loadImageForAnimation_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_progressEnded_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_runTask_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isLazy_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (ImageCache.jclassValue) ImageCache%)
(JR.registerType "ImageCache" ImageCache%)

(JR.registerClass! ImageCache% ImageCacheBase% #f)

(define ImageCache.jcell_NULL_IMAGE_CACHE 'jnone)
(define (ImageCache.jstatic_NULL_IMAGE_CACHE)
  (JR.clinitChain ImageCacheBase%)
  (when (eq? ImageCache.jcell_NULL_IMAGE_CACHE 'jnone) (set! ImageCache.jcell_NULL_IMAGE_CACHE (ImageCache.jnew_0)))
  ImageCache.jcell_NULL_IMAGE_CACHE)
(define (ImageCache.jsetstatic_NULL_IMAGE_CACHE value)
  (JR.clinitChain ImageCacheBase%) (set! ImageCache.jcell_NULL_IMAGE_CACHE value))

(define (ImageCache.jinit_0 this)
  (ImageCacheBase.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageCache.jnew_0)
  (JR.clinitChain ImageCacheBase%)
  (define this (new ImageCache% [jclass "ImageCache"]))
  (ImageCache.jinit_0 this)
  this)



