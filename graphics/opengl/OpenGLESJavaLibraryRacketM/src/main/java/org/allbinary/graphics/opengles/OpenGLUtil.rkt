#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/renderer/RendererStrings.rkt" (RendererStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/PreResourceImageUtil.rkt" (PreResourceImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory.rkt" (OpenGLImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/SynchObject.rkt" (SynchObject.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./OpenGLCapabilities.rkt" (OpenGLCapabilities.jm_getInstance_0)])
(lazy-require ["./OpenGLLogUtil.rkt" (OpenGLLogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define OpenGLUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_renderStrings JR.null])
    (field [f_canvasStrings JR.null])
    (field [f_displayInfoSingleton JR.null])
    (field [f_preResourceImageUtil JR.null])
    (field [f_lockObject JR.null])
    (field [f_anyType JR.null])
    (field [f_list JR.null])
    (field [f_runnableList JR.null])
    (field [f_created #f])
    (field [f_surfaceCreatedAndInitialized #f])
    (define/public (jm_onSurfaceCreated_1 _gl)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_SURFACE_CREATED (JR.get-field f_renderStrings this)) _e)))])
            (when (not (JR.get-field f_created this))
                (begin
                (JR.set-field! f_created this #t)
                (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0)) (JR.send (OpenGLCapabilities.jm_getInstance_0) jm_toString_0)) this (JR.get-field f_ON_SURFACE_CREATED (JR.get-field f_renderStrings this)))))))))
    (define/public (jm_onSurfaceCreated_2 _gl _loadTextures)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_SURFACE_CREATED (JR.get-field f_renderStrings this)) _e)))])
            (JR.send _loadTextures jm_load_1 _gl)
            (JR.send (OpenGLLogUtil.jm_getInstance_0) jm_logError_1 _gl)))))
    (define/public (jm_onSurfaceChanged_2 _gl _graphics)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_surfaceCreatedAndInitialized this))
            (begin
            (JR.send _graphics jm_init_0)
            (JR.set-field! f_surfaceCreatedAndInitialized this #t)))
        (JR.send _graphics jm_update_0)
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send _progressCanvas jm_update_1 _graphics)
        (JR.send (OpenGLImageCacheFactory.jm_getInstance_0) jm_update_1 _gl)
        (JR.send this jm_processRunnables_0)
        (JR.send this jm_set_1 _gl))))
    (define/public (jm_addImage_1 _image)
    (let ([_encapsulateImage JR.null])
      (let/ec jreturn
        (set! _encapsulateImage (JR.send (JR.get-field f_preResourceImageUtil this) jm_encapsulate_1 _image))
        (when (not (eq? _encapsulateImage _image))
            (begin
            (JR.synchronized (JR.get-field f_anyType this) (lambda () (void)
                (JR.send (JR.get-field f_list this) jm_add_1 _encapsulateImage)))
            (jreturn _encapsulateImage)))
        (jreturn _image))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_anyType this) (lambda () (void)
            (JR.send (JR.get-field f_list this) jm_clear_0))))))
    (define/public (jm_addRunnable_1 _runnable)
    (let ()
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (when (not (JR.send (JR.get-field f_runnableList this) jm_contains_1 _runnable))
                (begin
                (JR.send (JR.get-field f_runnableList this) jm_add_1 _runnable)
                (JR.send (JR.get-field f_displayInfoSingleton this) jm_add_1 (JR.get-field f_SCALED_IMAGES (JR.get-field f_canvasStrings this))))))))))
    (define/public (jm_processRunnables_0)
    (let ([_runnable JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (set! _runnable JR.null)
            (set! _size (JR.send (JR.get-field f_runnableList this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _runnable (JR.send (JR.get-field f_runnableList this) jm_get_1 _index))
                (JR.send _runnable jm_run_0))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_runnableList this) jm_clear_0))))))
    (define/public (jm_set_1 _gl)
    (let ([_size JR.null][_image JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_list this) jm_size_0))
        (set! _image JR.null)
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 _size)
                (let/ec jcontinue
            (set! _image (JR.send (JR.get-field f_list this) jm_get_1 _index2))
            (JR.send _image jm_set_1 _gl))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))))))
(define (OpenGLUtil.jclassValue) OpenGLUtil%)
(JR.registerType "OpenGLUtil" OpenGLUtil%)

(define OpenGLUtil.jcell_instance 'jnone)
(define (OpenGLUtil.jstatic_instance)
  (when (eq? OpenGLUtil.jcell_instance 'jnone) (set! OpenGLUtil.jcell_instance (OpenGLUtil.jnew_0)))
  OpenGLUtil.jcell_instance)
(define (OpenGLUtil.jsetstatic_instance value) (set! OpenGLUtil.jcell_instance value))

(define (OpenGLUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_renderStrings this (RendererStrings.jm_getInstance_0))
    (set-field! f_canvasStrings this (CanvasStrings.jm_getInstance_0))
    (set-field! f_displayInfoSingleton this (DisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_preResourceImageUtil this (PreResourceImageUtil.jm_getInstance_0))
    (set-field! f_lockObject this (SynchObject.jnew_0))
    (set-field! f_anyType this (SynchObject.jnew_0))
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (set-field! f_runnableList this (BasicArrayListD.jnew_0))
    (set-field! f_created this #f)
    (set-field! f_surfaceCreatedAndInitialized this #f)
  (void))
(define (OpenGLUtil.jnew_0)
  (define this (new OpenGLUtil% [jclass "OpenGLUtil"]))
  (OpenGLUtil.jinit_0 this)
  this)

(define (OpenGLUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLUtil.jstatic_instance)))))



