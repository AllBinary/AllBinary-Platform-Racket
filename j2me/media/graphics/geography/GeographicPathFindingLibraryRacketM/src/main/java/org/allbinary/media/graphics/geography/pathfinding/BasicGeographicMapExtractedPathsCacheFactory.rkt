#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.graphics.geography.pathfinding

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/cache/BaseBasicArrayListCache.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(lazy-require ["./BasicGeographicMapExtractedPathCacheFactory.rkt" (BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/cache/BaseBasicArrayListCache.rkt"))

(define BasicGeographicMapExtractedPathsCacheFactory%
  (class BaseBasicArrayListCache%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory")
    (field [f_maxConcurrentPaths 0])
    (field [f_maxPaths 0])
    (define/public (jm_init_2 _maxConcurrentPaths _maxPaths)
    (let ([_index JR.null])
      (let/ec jreturn
        (when (not (= _maxConcurrentPaths (JR.get-field f_maxConcurrentPaths this)))
            (begin
            (begin
                (set! _index _maxConcurrentPaths)
                (let/ec jbreak (let jloop () (when (>= _index (JR.get-field f_maxConcurrentPaths this))
                    (let/ec jcontinue
                (JR.send (JR.get-field f_list this) jm_add_1 (BasicArrayListS.jnew_1 _maxPaths)))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (JR.set-field! f_maxConcurrentPaths this _maxConcurrentPaths)))
        (JR.set-field! f_maxPaths this _maxPaths))))
    (define/public (jm_getPaths_0)
    (let ()
      (let/ec jreturn
        (if (> (JR.send (JR.get-field f_list this) jm_size_0) 0)
            (begin
            (jreturn (JR.send (JR.get-field f_list this) jm_removeAt_1 0)))
            (begin
            (jreturn (BasicArrayListS.jnew_1 (JR.get-field f_maxPaths this))))))))
    (define/public (jm_release_1 _list)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0) jm_release_1 (JR.send _list jm_get_1 _index)))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (JR.send _list jm_clear_0)
        (JR.send (JR.get-field f_list this) jm_add_1 _list))))))
(define (BasicGeographicMapExtractedPathsCacheFactory.jclassValue) BasicGeographicMapExtractedPathsCacheFactory%)
(JR.registerType "BasicGeographicMapExtractedPathsCacheFactory" BasicGeographicMapExtractedPathsCacheFactory%)

(JR.registerClass! BasicGeographicMapExtractedPathsCacheFactory% BaseBasicArrayListCache% #f)

(define BasicGeographicMapExtractedPathsCacheFactory.jcell_instance 'jnone)
(define (BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance)
  (JR.clinitChain BaseBasicArrayListCache%)
  (when (eq? BasicGeographicMapExtractedPathsCacheFactory.jcell_instance 'jnone) (set! BasicGeographicMapExtractedPathsCacheFactory.jcell_instance (BasicGeographicMapExtractedPathsCacheFactory.jnew_0)))
  BasicGeographicMapExtractedPathsCacheFactory.jcell_instance)
(define (BasicGeographicMapExtractedPathsCacheFactory.jsetstatic_instance value)
  (JR.clinitChain BaseBasicArrayListCache%) (set! BasicGeographicMapExtractedPathsCacheFactory.jcell_instance value))

(define (BasicGeographicMapExtractedPathsCacheFactory.jinit_0 this)
  (BaseBasicArrayListCache.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn (void))))
(define (BasicGeographicMapExtractedPathsCacheFactory.jnew_0)
  (JR.clinitChain BaseBasicArrayListCache%)
  (define this (new BasicGeographicMapExtractedPathsCacheFactory% [jclass "BasicGeographicMapExtractedPathsCacheFactory"]))
  (BasicGeographicMapExtractedPathsCacheFactory.jinit_0 this)
  this)

(define (BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0)
  (JR.clinitChain BaseBasicArrayListCache%)
    (let ()
      (let/ec jreturn
        (jreturn (BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance)))))



