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
  "../../../org/allbinary/canvas/Processor.rkt"
  "../../../java/lang/Thread.rkt"
  "./ImageCacheBase.rkt")
(lazy-require ["../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createImageLater_3)])
(lazy-require ["../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/canvas/ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/gd/resource/GDLazyResources.rkt" (GDLazyResources.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/system/Memory.rkt" (Memory.jm_getInfo_0)])
(lazy-require ["../../../org/allbinary/thread/ConcurrentImageLoadingProcessor.rkt" (ConcurrentImageLoadingProcessor.jnew_1)])
(lazy-require ["../../../org/allbinary/thread/SynchObject.rkt" (SynchObject.jnew_0)])
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./ImageFactory.rkt" (ImageFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageCacheBase.rkt"))

(define ImageCache%
  (class ImageCacheBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageCache")
    (field [f_tsUtil JR.null])
    (field [f_concurrentImageLoadingProcessor JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_resourceUtil JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdResources JR.null])
    (field [f_loadNowList JR.null])
    (field [f_loadSoonList JR.null])
    (field [f_loadList JR.null])
    (field [f_loadAfterList JR.null])
    (field [f_lock JR.null])
    (field [f_firstTime #f])
    (field [f_totalLoaded 0])
    (field [f_progressEnded #f])
    (field [f_hasAnyLazyAnimationFactories #f])
    (field [f_processor JR.null])
    (field [f_endProcessor JR.null])
    (field [f_LOAD_IMAGE_FOR_ANIMATION JR.null])
    (define/public (jm_firstProcess_0)
    (let ([_logUtil JR.null][_isHTML JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _isHTML (J2MEUtil.jm_isHTML_0))
        (if _isHTML
            (begin
            (JR.set-field! f_processor this (Processor.jm_getInstance_0))
            (JR.set-field! f_endProcessor this (ImageCache_HTMLEndProcessor.jnew_1 this)))
            (begin
            (JR.set-field! f_processor this (ImageCache_NotHTMLProcessor.jnew_1 this))
            (JR.set-field! f_endProcessor this (ImageCache_NotHTMLEndProcessor.jnew_1 this))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)))))])
                (JR.send this jm_runTask_0)))))))
    (define/public (jm_addListener_1 _renderer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_waitForLoadNow_0)
    (let ([_abToGBUtil JR.null][_abCanvas JR.null])
      (let/ec jreturn
        (when (JR.get-field f_firstTime this)
            (begin
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _abCanvas (JR.get-field f_abCanvas _abToGBUtil))
            (let/ec jbreak (let jloop () (when (and (and (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0) (or (not (JR.send _abCanvas jm_isInitialized_0)) (and (JR.send _abCanvas jm_isInitialized_0) (JR.get-field f_hasAnyLazyAnimationFactories this)))) (not (JR.get-field f_progressEnded this)))
                    (let/ec jcontinue
                (Thread.jm_sleep_1 120)) (jloop))))
            (JR.set-field! f_firstTime this #f))))))
    (define/public (jm_loadImageForAnimation_0)
    (let ([_lazyImageRotationAnimation JR.null][_list JR.null][_size JR.null][_progressCanvas JR.null][_isHTML JR.null])
      (let/ec jreturn
        (set! _lazyImageRotationAnimation JR.null)
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (when (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0)
                (begin
                (JR.send (JR.get-field f_endProcessor this) jm_process_0)
                (if (JR.send (JR.get-field f_loadSoonList this) jm_isEmpty_0)
                    (begin
                    (if (JR.send (JR.get-field f_loadAfterList this) jm_isEmpty_0)
                        (begin
                        (if (JR.get-field f_firstTime this)
                            (begin
                            (void))
                            (if (JR.get-field f_newCanvas (JR.get-field f_gameGlobalsFactory this))
                            (begin
                            (void))
                            (begin
                            (JR.send this jm_loadNextImage_0))))
                        (jreturn (void)))
                        (begin
                        (set! _lazyImageRotationAnimation (JR.send (JR.get-field f_loadAfterList this) jm_get_1 0))
                        (when (JR.send this jm_loadImageForLazyAnimation_1 _lazyImageRotationAnimation)
                            (begin
                            (JR.send (JR.get-field f_loadAfterList this) jm_remove_1 _lazyImageRotationAnimation))))))
                    (begin
                    (set! _lazyImageRotationAnimation (JR.send (JR.get-field f_loadSoonList this) jm_get_1 0))
                    (when (JR.send this jm_loadImageForLazyAnimation_1 _lazyImageRotationAnimation)
                        (begin
                        (JR.send (JR.get-field f_loadSoonList this) jm_remove_1 _lazyImageRotationAnimation)))))
                (jreturn (void))))
            (set! _lazyImageRotationAnimation (JR.send (JR.get-field f_loadNowList this) jm_get_1 0))))
        (when (JR.send this jm_loadImageForLazyAnimation_1 _lazyImageRotationAnimation)
            (begin
            (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
                (JR.send (JR.get-field f_loadNowList this) jm_remove_1 _lazyImageRotationAnimation)))
            (when (not (= (JR.get-field f_layoutIndex _lazyImageRotationAnimation) 0))
                (begin
                (set! _list (JR.send this jm_getAssociated_1 _lazyImageRotationAnimation))
                (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
                    (set! _size (JR.send _list jm_size_0))
                    (when (> _size 0)
                        (begin
                        (JR.send (JR.get-field f_loadSoonList this) jm_addAllList_1 _list)))))))
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (set! _isHTML (J2MEUtil.jm_isHTML_0))
            (if (and (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0) (or (not _isHTML) (JR.get-field f_firstTime this)))
                (begin
                (JR.send _progressCanvas jm_endFromInitialLazyLoadingComplete_0))
                (begin
                (when (= (remainder (JR.get-field f_totalLoaded this) 10) 0)
                    (begin
                    (JR.send _progressCanvas jm_addNormalPortion_2 1 (JR.get-field f_LOAD_IMAGE_FOR_ANIMATION this)))))))))))
    (define/public (jm_loadImages_0)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (or (not (JR.send (JR.get-field f_loadList this) jm_isEmpty_0)) (not (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0)))
                (let/ec jcontinue
            (JR.send this jm_loadImageForAnimations_0)
            (JR.send this jm_loadNextImage_0)) (jloop)))))))
    (define/public (jm_loadImageForAnimations_0)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (not (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0))
                (let/ec jcontinue
            (JR.send this jm_loadImageForAnimation_0)) (jloop)))))))
    (define/public (jm_loadRemainingAnimations_0)
    (let ([_lazyImageRotationAnimation JR.null])
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (or (not (JR.send (JR.get-field f_loadAfterList this) jm_isEmpty_0)) (not (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0)))
                (let/ec jcontinue
            (let/ec jbreak (let jloop () (when (not (JR.send (JR.get-field f_loadNowList this) jm_isEmpty_0))
                    (let/ec jcontinue
                (JR.send this jm_loadImageForAnimation_0)) (jloop))))
            (set! _lazyImageRotationAnimation JR.null)
            (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
                (when (not (JR.send (JR.get-field f_loadAfterList this) jm_isEmpty_0))
                    (begin
                    (set! _lazyImageRotationAnimation (JR.send (JR.get-field f_loadAfterList this) jm_removeAt_1 0))))))
            (when (not (JR.null? _lazyImageRotationAnimation))
                (begin
                (JR.send this jm_loadImageForLazyAnimation_1 _lazyImageRotationAnimation)))) (jloop)))))))
    (define/public (jm_loadImageForLazyAnimation_1 _lazyImageRotationAnimation)
    (let ([_image JR.null])
      (let/ec jreturn
        (set! _image (JR.send (JR.get-field f_animationInterfaceFactoryInterface _lazyImageRotationAnimation) jm_getImage_0))
        (when (JR.send this jm_loadImage_1 _image)
            (begin
            (JR.send _lazyImageRotationAnimation jm_setRealAnimation_0)
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_loadNextImage_0)
    (let ([_image JR.null])
      (let/ec jreturn
        (set! _image JR.null)
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (when (= (JR.send (JR.get-field f_loadList this) jm_size_0) 0)
                (begin
                (jreturn (void))))
            (set! _image (JR.send (JR.get-field f_loadList this) jm_removeAt_1 0))))
        (JR.send this jm_loadImage_1 _image))))
    (define/public (jm_loadImage_1 _image)
    (let ([_key JR.null][_image2 JR.null])
      (let/ec jreturn
        (if (JR.send _image jm_isReady_0)
            (begin
            (jreturn #t))
            (begin
            (if (not (JR.null? (JR.send _image jm_getImage_0)))
                (begin
                (when (JR.send _image jm_setReady_0)
                    (begin
                    (when (JR.send _image jm_isReady_0)
                        (begin
                        (JR.update! (JR.get-field f_totalLoaded this) jold (JR.i32 (+ jold 1)))
                        (jreturn #t))))))
                (begin
                (set! _key (JR.send _image jm_getName_0))
                (set! _image2 (JR.send this jm_creatImage_1 _key))
                (if (JR.send _image2 jm_isReady_0)
                    (begin
                    (JR.send this jm_init_2 _image _image2)
                    (jreturn #t))
                    (begin
                    (JR.send _image jm_setImage_1 (JR.send _image2 jm_getImage_0))))))))
        (jreturn #f))))
    (define/public (jm_init_2 _image _image2)
    (let ()
      (let/ec jreturn
        (JR.send _image jm_init_1 (JR.send _image2 jm_getImage_0)))))
    (define/public (jm_creatImage_1 _key)
    (let ([_inputStream JR.null][_image JR.null])
      (let/ec jreturn
        (set! _inputStream (JR.classCall (JR.get-field f_resourceUtil this) 'jm_getResourceAsStream_1 _key))
        (set! _image (JR.send (ImageFactory.jm_getInstance_0) jm_createImageFromInputStream_1 _inputStream))
        (JR.send _image jm_setName_1 _key)
        (jreturn _image))))
    (define/override (jm_get_3 _caller _width _height)
    (let ([_foundIndex JR.null][_image JR.null])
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
            (when (> (JR.get-field f_nextIndex this) (JR.i32 (- (JR.length (JR.get-field f_widths this)) 1)))
                (begin
                (when (= _foundIndex (JR.i32 (- 1)))
                    (begin
                    (set! _foundIndex (JR.get-field f_nextIndex this))
                    (vector-set! (JR.get-field f_widths this) (JR.get-field f_nextIndex this) _width)
                    (vector-set! (JR.get-field f_heights this) (JR.get-field f_nextIndex this) _height)
                    (JR.update! (JR.get-field f_nextIndex this) jold (JR.i32 (+ jold 1)))))
                (JR.send (vector-ref (JR.get-field f_listOfList this) _foundIndex) jm_add_1 _image)))))
        (jreturn _image))))
    (define/override (jm_getWithKey_1 _key)
    (let ([_image JR.null][_inputStream JR.null])
      (let/ec jreturn
        (set! _image (JR.send this jm_getImage_1 _key))
        (when (eq? _image (NullImage.jstatic_NULL_IMAGE))
            (begin
            (set! _inputStream JR.null)
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception: Trying Again After GC" this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "InputStream: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _inputStream)) jm_toString_0) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
                (JR.send (JR.get-field f_tsUtil this) jm_gc_0)
                (JR.send (JR.get-field f_tsUtil this) jm_gc_0)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (Memory.jm_getInfo_0) this (JR.get-field f_GET (JR.get-field f_commonStrings this)))
                (Thread.jm_sleep_1 100)
                (set! _image (JR.send this jm_createImageFromInputStream_2 _key _inputStream))))])
                (set! _image (JR.send this jm_createImageFromInputStream_2 _key _inputStream)))
            (JR.send (JR.get-field f_hashtable this) jm_put_2 _key _image)))
        (jreturn _image))))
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
    (define/override (jm_createImageFromInputStream_2 _key _inputStream)
    (let ([_gdLazyResources JR.null][_resourceStringArray JR.null][_size JR.null][_index JR.null][_width JR.null][_height JR.null][_image JR.null])
      (let/ec jreturn
        (set! _gdLazyResources (GDLazyResources.jm_getInstance_0))
        (set! _resourceStringArray (JR.get-field f_requiredResourcesBeforeLoadingArray _gdLazyResources))
        (set! _size (JR.length _resourceStringArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (eq? _key (vector-ref _resourceStringArray _index))
                (begin
                (jreturn (JR.send this jm_creatImage_1 _key)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_runTask_0)
        (set! _index (JR.send this jm_getIndex_1 _key))
        (set! _width (vector-ref (JR.get-field f_imageResourceWidthArray _gdLazyResources) _index))
        (set! _height (vector-ref (JR.get-field f_imageResourceHeightArray _gdLazyResources) _index))
        (set! _image (JR.send this jm_createImageLater_3 _key _width _height))
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (JR.send (JR.get-field f_loadList this) jm_add_1 _image)))
        (jreturn _image))))
    (define/public (jm_createImageLater_3 _key _width _height)
    (let ()
      (let/ec jreturn
        (jreturn (Image.jm_createImageLater_3 _key _width _height)))))
    (define/public (jm_getAssociated_1 _lazyImageRotationAnimation)
    (let ([_list JR.null][_lazyImageRotationAnimation2 JR.null][_size JR.null][_index JR.null][_size2 JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (set! _lazyImageRotationAnimation2 JR.null)
            (set! _size (JR.send (JR.get-field f_loadAfterList this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _lazyImageRotationAnimation2 (JR.send (JR.get-field f_loadAfterList this) jm_get_1 _index))
                (when (= (JR.get-field f_instanceId _lazyImageRotationAnimation2) (JR.get-field f_instanceId _lazyImageRotationAnimation))
                    (begin
                    (JR.send _list jm_add_1 _lazyImageRotationAnimation2))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _size2 (JR.send _list jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size2)
                    (let/ec jcontinue
                (JR.send (JR.get-field f_loadAfterList this) jm_remove_1 (JR.send _list jm_get_1 _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _list))))
    (define/public (jm_add_1 _lazyImageRotationAnimation)
    (let ()
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
            (JR.send (JR.get-field f_loadAfterList this) jm_add_1 _lazyImageRotationAnimation))))))
    (define/public (jm_insertFirst_1 _lazyImageRotationAnimation)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.get-field f_loadNowList this) jm_contains_1 _lazyImageRotationAnimation)
            (begin
            (void))
            (begin
            (JR.synchronized (JR.get-field f_lock this) (lambda () (void)
                (JR.send (JR.get-field f_loadNowList this) jm_add_1 _lazyImageRotationAnimation)
                (JR.send (JR.get-field f_loadAfterList this) jm_remove_1 _lazyImageRotationAnimation)))))
        (JR.send this jm_runTask_0))))
    (define/public (jm_progressEnded_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_progressEnded this #t))))
    (define/public (jm_runTask_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_processor this) jm_process_0))))
    (define/override (jm_initProgress_0)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_firstTime this)
            (begin
            (JR.set-field! f_firstTime this #f))))))
    (define/public (jm_isLazy_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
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
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (set-field! f_concurrentImageLoadingProcessor this (ConcurrentImageLoadingProcessor.jnew_1 this))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_resourceUtil this (ResourceUtil.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_loadNowList this (BasicArrayListD.jnew_0))
    (set-field! f_loadSoonList this (BasicArrayListD.jnew_0))
    (set-field! f_loadList this (BasicArrayListD.jnew_0))
    (set-field! f_loadAfterList this (BasicArrayListD.jnew_0))
    (set-field! f_lock this (SynchObject.jnew_0))
    (set-field! f_firstTime this #t)
    (set-field! f_totalLoaded this 0)
    (set-field! f_progressEnded this #f)
    (set-field! f_hasAnyLazyAnimationFactories this #f)
    (set-field! f_processor this (ImageCache_FirstProcessor.jnew_1 this))
    (set-field! f_endProcessor this (Processor.jm_getInstance_0))
    (set-field! f_LOAD_IMAGE_FOR_ANIMATION this "Load Image Animation")
    (let ()
      (let/ec jreturn (void))))
(define (ImageCache.jnew_0)
  (JR.clinitChain ImageCacheBase%)
  (define this (new ImageCache% [jclass "ImageCache"]))
  (ImageCache.jinit_0 this)
  this)

(define ImageCache_NotHTMLProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageCache_NotHTMLProcessor")
    (field [f_jouter JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_concurrentImageLoadingProcessor (JR.get-field f_jouter this)) jm_runTask_0))))))
(define (ImageCache_NotHTMLProcessor.jclassValue) ImageCache_NotHTMLProcessor%)
(JR.registerType "ImageCache_NotHTMLProcessor" ImageCache_NotHTMLProcessor%)

(JR.registerClass! ImageCache_NotHTMLProcessor% Processor% #f)

(define (ImageCache_NotHTMLProcessor.jinit_1 this _jouter)
  (Processor.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (ImageCache_NotHTMLProcessor.jnew_1 _jouter)
  (JR.clinitChain Processor%)
  (define this (new ImageCache_NotHTMLProcessor% [jclass "ImageCache_NotHTMLProcessor"]))
  (ImageCache_NotHTMLProcessor.jinit_1 this _jouter)
  this)


(define ImageCache_NotHTMLEndProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageCache_NotHTMLEndProcessor")
    (field [f_jouter JR.null])
    (define/override (jm_process_0)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (JR.send _progressCanvas jm_endIfPaintedSinceStart_0))))))
(define (ImageCache_NotHTMLEndProcessor.jclassValue) ImageCache_NotHTMLEndProcessor%)
(JR.registerType "ImageCache_NotHTMLEndProcessor" ImageCache_NotHTMLEndProcessor%)

(JR.registerClass! ImageCache_NotHTMLEndProcessor% Processor% #f)

(define (ImageCache_NotHTMLEndProcessor.jinit_1 this _jouter)
  (Processor.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (ImageCache_NotHTMLEndProcessor.jnew_1 _jouter)
  (JR.clinitChain Processor%)
  (define this (new ImageCache_NotHTMLEndProcessor% [jclass "ImageCache_NotHTMLEndProcessor"]))
  (ImageCache_NotHTMLEndProcessor.jinit_1 this _jouter)
  this)


(define ImageCache_HTMLEndProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageCache_HTMLEndProcessor")
    (field [f_jouter JR.null])
    (define/override (jm_process_0)
    (let ([_size JR.null][_progressCanvas JR.null])
      (let/ec jreturn
            (set! _size (JR.get-field f_currentLayoutRequiredTotal (JR.get-field f_gdResources (JR.get-field f_jouter this))))
            (if (= _size 0)
                (begin
                (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (JR.send _progressCanvas jm_endIfPaintedSinceStart_0))
                (when (> (JR.get-field f_totalLoaded (JR.get-field f_jouter this)) (JR.idiv _size 12))
                (begin
                (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (JR.send _progressCanvas jm_endIfPaintedSinceStart_0)
                (JR.set-field! f_endProcessor (JR.get-field f_jouter this) (ImageCache_NotHTMLEndProcessor.jnew_1 (JR.get-field f_jouter this)))))))))))
(define (ImageCache_HTMLEndProcessor.jclassValue) ImageCache_HTMLEndProcessor%)
(JR.registerType "ImageCache_HTMLEndProcessor" ImageCache_HTMLEndProcessor%)

(JR.registerClass! ImageCache_HTMLEndProcessor% Processor% #f)

(define (ImageCache_HTMLEndProcessor.jinit_1 this _jouter)
  (Processor.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (ImageCache_HTMLEndProcessor.jnew_1 _jouter)
  (JR.clinitChain Processor%)
  (define this (new ImageCache_HTMLEndProcessor% [jclass "ImageCache_HTMLEndProcessor"]))
  (ImageCache_HTMLEndProcessor.jinit_1 this _jouter)
  this)


(define ImageCache_FirstProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ImageCache_FirstProcessor")
    (field [f_jouter JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_jouter this) jm_firstProcess_0))))))
(define (ImageCache_FirstProcessor.jclassValue) ImageCache_FirstProcessor%)
(JR.registerType "ImageCache_FirstProcessor" ImageCache_FirstProcessor%)

(JR.registerClass! ImageCache_FirstProcessor% Processor% #f)

(define (ImageCache_FirstProcessor.jinit_1 this _jouter)
  (Processor.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (ImageCache_FirstProcessor.jnew_1 _jouter)
  (JR.clinitChain Processor%)
  (define this (new ImageCache_FirstProcessor% [jclass "ImageCache_FirstProcessor"]))
  (ImageCache_FirstProcessor.jinit_1 this _jouter)
  this)




