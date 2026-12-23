#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.android

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ViewSwapper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.ViewSwapper")
    (field [f_rootViewId 0])
    (field [f_activity JR.null])
    (field [f_currentMainViewId 0])
    (field [f_mainViewArray JR.null])
    (field [f_topViewArray JR.null])
    (define/public (jm_setMainViews_1 _viewArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mainViewArray this _viewArray))))
    (define/public (jm_setTopViewArray_1 _topViewArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_topViewArray this _topViewArray))))
    (define/public (jm_setMainView_1 _id)
    (let ([_viewGroup JR.null][_index JR.null])
      (let/ec jreturn
        (set! _viewGroup (JR.send (JR.get-field f_activity this) jm_findViewById_1 (JR.get-field f_rootViewId this)))
        (when (not (= _id (JR.get-field f_currentMainViewId this)))
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_topViewArray this)))
                    (let/ec jcontinue
                (JR.send _viewGroup jm_removeView_1 (vector-ref (JR.get-field f_topViewArray this) _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_mainViewArray this)))
                    (let/ec jcontinue
                (when (not (= _id (JR.send (vector-ref (JR.get-field f_mainViewArray this) _index) jm_getId_0)))
                    (begin
                    (JR.send _viewGroup jm_removeView_1 (vector-ref (JR.get-field f_mainViewArray this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_mainViewArray this)))
                    (let/ec jcontinue
                (when (= _id (JR.send (vector-ref (JR.get-field f_mainViewArray this) _index) jm_getId_0))
                    (begin
                    (JR.send _viewGroup jm_addView_1 (vector-ref (JR.get-field f_mainViewArray this) _index))
                    (JR.set-field! f_currentMainViewId this _id))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_topViewArray this)))
                    (let/ec jcontinue
                (JR.send _viewGroup jm_addView_1 (vector-ref (JR.get-field f_topViewArray this) _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))))
(define (ViewSwapper.jclassValue) ViewSwapper%)
(JR.registerType "ViewSwapper" ViewSwapper%)

(define ViewSwapper.jcell_NULL_VIEW_ARRAY 'jnone)
(define (ViewSwapper.jstatic_NULL_VIEW_ARRAY)
  (when (eq? ViewSwapper.jcell_NULL_VIEW_ARRAY 'jnone) (set! ViewSwapper.jcell_NULL_VIEW_ARRAY (JR.newArray JR.null 0)))
  ViewSwapper.jcell_NULL_VIEW_ARRAY)
(define (ViewSwapper.jsetstatic_NULL_VIEW_ARRAY value) (set! ViewSwapper.jcell_NULL_VIEW_ARRAY value))

(define (ViewSwapper.jinit_2 this _activity _rootViewId)
    
    
    (set-field! f_currentMainViewId this (JR.i32 (- 1)))
    (set-field! f_mainViewArray this (ViewSwapper.jstatic_NULL_VIEW_ARRAY))
    (set-field! f_topViewArray this (ViewSwapper.jstatic_NULL_VIEW_ARRAY))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_activity this _activity)
        (JR.set-field! f_rootViewId this _rootViewId))))
(define (ViewSwapper.jnew_2 _activity _rootViewId)
  (define this (new ViewSwapper% [jclass "ViewSwapper"]))
  (ViewSwapper.jinit_2 this _activity _rootViewId)
  this)



