#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./FrameQuality.rkt" (FrameQuality.jnew_0 FrameQuality.jm_name_1 FrameQuality.jstatic_ULTRA FrameQuality.jstatic_NONE FrameQuality.jstatic_DEMO FrameQuality.jstatic_LEGACY FrameQuality.jstatic_LOW FrameQuality.jstatic_MEDIUM)])
(provide (all-defined-out))

(define BaseAdaptiveQuality%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.BaseAdaptiveQuality")
    (field [f_QUALITY JR.null])
    (field [f_CACHED JR.null])
    (field [f_START_METHOD JR.null])
    (field [f_MEASURED JR.null])
    (field [f_SCENE JR.null])
    (field [f_DEMO JR.null])
    (field [f_AVERAGE_MS JR.null])
    (field [f_TARGET_MS JR.null])
    (field [f_LATE_PERCENT JR.null])
    (field [f_STABLE JR.null])
    (field [f_NEXT_LAUNCH JR.null])
    (field [f_MEASURE_METHOD JR.null])
    (field [f_sampler JR.null])
    (field [f_source JR.null])
    (field [f_tag JR.null])
    (field [f_saved 0])
    (field [f_qualityLevel 0])
    (field [f_reportedStable #f])
    (field [f_lastScene 0])
    (field [f_pendingLegacy #f])
    (define/public (jm_restore_1 _saved)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_saved this _saved)
        (JR.set-field! f_qualityLevel this (if (and (>= _saved (FrameQuality.jstatic_LEGACY)) (<= _saved (FrameQuality.jstatic_ULTRA))) _saved (FrameQuality.jstatic_ULTRA))))))
    (define/public (jm_save_1 _level)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_qualityLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_qualityLevel this)))))
    (define/public (jm_legacy_0)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_qualityLevel this) (FrameQuality.jstatic_LEGACY))))))
    (define/public (jm_start_1 _maximum)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_qualityLevel this (min _maximum (JR.get-field f_qualityLevel this)))
        (JR.send (JR.get-field f_sampler this) jm_reset_0)
        (JR.set-field! f_lastScene this (FrameQuality.jstatic_NONE))
        (JR.set-field! f_reportedStable this #f)
        (JR.send (LogUtil.jm_getInstance_0) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_tag this)) jm_append_1 (JR.get-field f_QUALITY this)) jm_append_1 (FrameQuality.jm_name_1 (JR.get-field f_qualityLevel this))) jm_append_1 (JR.get-field f_CACHED this)) jm_appendboolean_1 (= (JR.get-field f_saved this) (JR.get-field f_qualityLevel this))) jm_toString_0) this (JR.get-field f_START_METHOD this)))))
    (define/public (jm_samplingDemo_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.send (JR.get-field f_source this) jm_scene_0) (FrameQuality.jstatic_DEMO))
            (begin
            (jreturn #t)))
        (when (not (= (JR.get-field f_lastScene this) (FrameQuality.jstatic_NONE)))
            (begin
            (JR.set-field! f_lastScene this (FrameQuality.jstatic_NONE))
            (JR.send (JR.get-field f_sampler this) jm_reset_0)
            (JR.set-field! f_reportedStable this #f)))
        (jreturn #f))))
    (define/public (jm_measure_3 _now _drewScene _canRestartDemo)
    (let ([_scene JR.null][_target JR.null][_result JR.null][_stable JR.null])
      (let/ec jreturn
        (when (or (JR.send this jm_legacy_0) (JR.get-field f_pendingLegacy this))
            (begin
            (jreturn #f)))
        (set! _scene (if _drewScene (JR.send (JR.get-field f_source this) jm_scene_0) (FrameQuality.jstatic_NONE)))
        (when (not (= _scene (JR.get-field f_lastScene this)))
            (begin
            (JR.set-field! f_lastScene this _scene)
            (JR.set-field! f_reportedStable this #f)
            (JR.send (JR.get-field f_sampler this) jm_reset_0)))
        (when (not (= _scene (FrameQuality.jstatic_DEMO)))
            (begin
            (jreturn #f)))
        (set! _target (JR.send (JR.get-field f_source this) jm_targetMs_0))
        (set! _result (JR.send (JR.get-field f_sampler this) jm_sample_4 _now _scene _target (JR.get-field f_qualityLevel this)))
        (when (< _result 0)
            (begin
            (jreturn #f)))
        (set! _stable (= _result (JR.get-field f_qualityLevel this)))
        (when (and _stable (JR.get-field f_reportedStable this))
            (begin
            (jreturn #f)))
        (JR.set-field! f_reportedStable this _stable)
        (JR.set-field! f_pendingLegacy this (and (= _result (FrameQuality.jstatic_LEGACY)) (not _canRestartDemo)))
        (JR.send (LogUtil.jm_getInstance_0) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_tag this)) jm_append_1 (JR.get-field f_MEASURED this)) jm_append_1 (FrameQuality.jm_name_1 (JR.get-field f_qualityLevel this))) jm_append_1 (JR.get-field f_SCENE this)) jm_append_1 (JR.get-field f_DEMO this)) jm_append_1 (JR.get-field f_AVERAGE_MS this)) jm_appendint_1 (JR.send (JR.get-field f_sampler this) jm_averageMs_0)) jm_append_1 (JR.get-field f_TARGET_MS this)) jm_appendint_1 _target) jm_append_1 (JR.get-field f_LATE_PERCENT this)) jm_appendint_1 (JR.send (JR.get-field f_sampler this) jm_latePercent_0)) jm_append_1 (JR.get-field f_QUALITY this)) jm_append_1 (FrameQuality.jm_name_1 _result)) jm_append_1 (JR.get-field f_STABLE this)) jm_appendboolean_1 _stable) jm_append_1 (JR.get-field f_NEXT_LAUNCH this)) jm_appendboolean_1 (JR.get-field f_pendingLegacy this)) jm_toString_0) this (JR.get-field f_MEASURE_METHOD this))
        (when (not (= _result (JR.get-field f_saved this)))
            (begin
            (JR.send this jm_save_1 _result)
            (JR.set-field! f_saved this _result)))
        (when (or _stable (JR.get-field f_pendingLegacy this))
            (begin
            (jreturn #f)))
        (JR.set-field! f_qualityLevel this _result)
        (jreturn #t))))))
(define (BaseAdaptiveQuality.jclassValue) BaseAdaptiveQuality%)
(JR.registerType "BaseAdaptiveQuality" BaseAdaptiveQuality%)

(define (BaseAdaptiveQuality.jinit_2 this _source _tag)
    (set-field! f_QUALITY this " quality=")
    (set-field! f_CACHED this " cached=")
    (set-field! f_START_METHOD this "start")
    (set-field! f_MEASURED this " measured=")
    (set-field! f_SCENE this " scene=")
    (set-field! f_DEMO this "demo")
    (set-field! f_AVERAGE_MS this " averageMs=")
    (set-field! f_TARGET_MS this " targetMs=")
    (set-field! f_LATE_PERCENT this " latePercent=")
    (set-field! f_STABLE this " stable=")
    (set-field! f_NEXT_LAUNCH this " nextLaunch=")
    (set-field! f_MEASURE_METHOD this "measure")
    (set-field! f_sampler this (FrameQuality.jnew_0))
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_source this _source)
        (JR.set-field! f_tag this _tag))))
(define (BaseAdaptiveQuality.jnew_2 _source _tag)
  (define this (new BaseAdaptiveQuality% [jclass "BaseAdaptiveQuality"]))
  (BaseAdaptiveQuality.jinit_2 this _source _tag)
  this)

(define (BaseAdaptiveQuality.jm_scaledSize_2 _size _level)
    (let ()
      (let/ec jreturn
        (when (or (= _level (FrameQuality.jstatic_LOW)) (= _level (FrameQuality.jstatic_MEDIUM)))
            (begin
            (jreturn (max 1 (JR.idiv (JR.i32 (* _size (if (= _level (FrameQuality.jstatic_MEDIUM)) 3 2))) 4)))))
        (jreturn _size))))



