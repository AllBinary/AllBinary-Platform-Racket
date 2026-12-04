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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/text/TextAnimation.rkt" (TextAnimation.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define GeographicMapCellHistory%
  (class JObject%
    (super-new)
    (field [f_logUtil JR.null])
    (field [f_booleanFactory JR.null])
    (field [f_list JR.null])
    (field [f_visitedList JR.null])
    (field [f_MISSED_INFO JR.null])
    (field [f_animation JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_totalVisited 0])
    (field [f_halfWidth 0])
    (field [f_fontHeight 0])
    (field [f_RED 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (send _graphics jm_getFont_0))
        (set-field! f_fontHeight this (send _font jm_getHeight_0))
        (set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_getTotalVisited_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_totalVisited this)))))
    (define/public (jm_getTotalNotVisited_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (send this jm_getSize_0) (get-field f_totalVisited this)))))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_list this) jm_size_0)))))
    (define/public (jm_trackAll_1 _list)
    (let ([_size JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (send _list jm_size_0))
        (send (get-field f_list this) jm_ensureCapacity_1 _size)
        (send (get-field f_visitedList this) jm_ensureCapacity_1 _size)
        (set! _geographicMapCellPosition JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _geographicMapCellPosition (send _list jm_get_1 _index))
            (send this jm_track_1 _geographicMapCellPosition))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_track_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (when (not (send (get-field f_list this) jm_contains_1 _geographicMapCellPosition))
            (begin
            (send (get-field f_list this) jm_add_1 _geographicMapCellPosition)
            (send (get-field f_visitedList this) jm_add_1 (get-field f_FALSE (get-field f_booleanFactory this))))))))
    (define/public (jm_getTracked_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_list this)))))
    (define/public (jm_getVisited_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_visitedList this)))))
    (define/public (jm_getAfterIfNotLast_1 _geographicMapCellPosition)
    (let ([_localList JR.null][_index JR.null])
      (let/ec jreturn
        (set! _localList (get-field f_list this))
        (set! _index (send _localList jm_indexOf_1 _geographicMapCellPosition))
        (when (> (send _localList jm_size_0) (JR.i32 (+ _index 1)))
            (begin
            (jreturn (send _localList jm_get_1 (JR.i32 (+ _index 1))))))
        (jreturn _geographicMapCellPosition))))
    (define/public (jm_getFirstUnvisited_0)
    (let ([_localList JR.null][_localVisitedList JR.null][_size JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (set! _localList (get-field f_list this))
        (set! _localVisitedList (get-field f_visitedList this))
        (set! _size (send _localVisitedList jm_size_0))
        (set! _value JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _value (send (get-field f_visitedList this) jm_get_1 _index))
            (when (eq? _value (get-field f_FALSE (get-field f_booleanFactory this)))
                (begin
                (jreturn (send _localList jm_get_1 _index)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (send _localList jm_get_1 0)))))
    (define/public (jm_getFirstUnvisitedIndex_0)
    (let ([_localVisitedList JR.null][_size JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (set! _localVisitedList (get-field f_visitedList this))
        (set! _size (send _localVisitedList jm_size_0))
        (set! _value JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _value (send (get-field f_visitedList this) jm_get_1 _index))
            (when (eq? _value (get-field f_FALSE (get-field f_booleanFactory this)))
                (begin
                (jreturn _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn 0))))
    (define/public (jm_getInPathButNotTracked_1 _pathList)
    (let ([_inPathButNotTrackedList JR.null][_localList JR.null][_size JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _inPathButNotTrackedList (BasicArrayListD.jnew_0))
        (set! _localList (get-field f_list this))
        (set! _size (send _pathList jm_size_0))
        (set! _geographicMapCellPosition JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _geographicMapCellPosition (send _pathList jm_get_1 _index))
            (when (not (send _localList jm_contains_1 _geographicMapCellPosition))
                (begin
                (send _inPathButNotTrackedList jm_add_1 _geographicMapCellPosition))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _inPathButNotTrackedList))))
    (define/public (jm_isVisited_1 _geographicMapCellPosition)
    (let ([_index JR.null][_value JR.null])
      (let/ec jreturn
        (set! _index (send (get-field f_list this) jm_indexOf_1 _geographicMapCellPosition))
        (if (not (= _index (JR.i32 (- 1))))
            (begin
            (set! _value (send (get-field f_visitedList this) jm_get_1 _index))
            (when (eq? _value (get-field f_TRUE (get-field f_booleanFactory this)))
                (begin
                (jreturn #t))))
            (begin
            (void)))
        (jreturn #f))))
    (define/public (jm_visit_1 _geographicMapCellPosition)
    (let ([_index JR.null][_value JR.null][_TRUE JR.null])
      (let/ec jreturn
        (set! _index (send (get-field f_list this) jm_indexOf_1 _geographicMapCellPosition))
        (set! _value JR.null)
        (if (not (= _index (JR.i32 (- 1))))
            (begin
            (set! _value (send (get-field f_visitedList this) jm_get_1 _index))
            (set! _TRUE (get-field f_TRUE (get-field f_booleanFactory this)))
            (when (not (eq? _value _TRUE))
                (begin
                (send (get-field f_visitedList this) jm_set_2 _index _TRUE)
                (set-field! f_totalVisited this (JR.i32 (+ (get-field f_totalVisited this) 1)))
                (jreturn #t))))
            (begin
            (void)))
        (jreturn #f))))
    (define/public (jm_isAllVisited_0)
    (let ()
      (let/ec jreturn
        (if (= (get-field f_totalVisited this) (JR.i32 (- (send this jm_getSize_0) 1)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isAllVisited2_0)
    (let ()
      (let/ec jreturn
        (if (= (get-field f_totalVisited this) (send this jm_getSize_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isPortionVisited_1 _basicDecimal)
    (let ([_size JR.null][_numberRequired JR.null][_numberNotVisited JR.null])
      (let/ec jreturn
        (set! _size (send this jm_getSize_0))
        (set! _numberRequired (JR.idiv (JR.i32 (arithmetic-shift _size (bitwise-and (send _basicDecimal jm_getScaledFactor_0) 31))) (JR.i32 (send _basicDecimal jm_getUnscaled_0))))
        (set! _numberNotVisited (JR.i32 (- (JR.i32 (- (send this jm_getSize_0) 1)) (get-field f_totalVisited this))))
        (if (> (JR.i32 (- _size _numberNotVisited)) _numberRequired)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_reset_0)
    (let ([_localVisitedList JR.null][_localFalseBoolean JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _localVisitedList (get-field f_visitedList this))
        (set! _localFalseBoolean (get-field f_FALSE (get-field f_booleanFactory this)))
        (set! _size (send _localVisitedList jm_size_0))
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (send _localVisitedList jm_set_2 _index _localFalseBoolean))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set-field! f_totalVisited this 0))))
    (define/public (jm_paintNotVisitedRelativeToPoint_3 _graphics _tiledLayer _point)
    (let ([_x JR.null][_y JR.null][_height JR.null])
      (let/ec jreturn
        (set! _x (JR.i32 (- (send _point jm_getX_0) (send _tiledLayer jm_getXP_0))))
        (set! _y (JR.i32 (- (send _point jm_getY_0) (send _tiledLayer jm_getYP_0))))
        (when (= (get-field f_halfWidth this) 0)
            (begin
            (set-field! f_halfWidth this (arithmetic-shift (JR.className (send _graphics jm_getFont_0)) (- (bitwise-and 1 31))))))
        (set! _height (JR.i32 (* 2 (get-field f_fontHeight this))))
        (send (get-field f_animation this) jm_paintXY_3 _graphics (JR.i32 (+ _x (get-field f_halfWidth this))) (JR.i32 (+ _y _height))))))
    (define/public (jm_paintNotVisited_2 _graphics _geographicMapInterface)
    (let ([_localVisitedList JR.null][_size JR.null][_geographicMapCellPosition JR.null][_isCellVisitedBoolean JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this "paintNotVisited" _e))])
            (send (get-field f_myFontProcessor this) jm_process_1 _graphics)
            (send _graphics jm_setColor_1 (get-field f_RED this))
            (set! _localVisitedList (get-field f_visitedList this))
            (set! _size (send _localVisitedList jm_size_0))
            (set! _geographicMapCellPosition JR.null)
            (set! _isCellVisitedBoolean JR.null)
            (begin
                (set! _index _size)
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                    (let/ec jcontinue
                (set! _geographicMapCellPosition (send (get-field f_list this) jm_get_1 _index))
                (set! _isCellVisitedBoolean (send _localVisitedList jm_get_1 _index))
                (when (not _isCellVisitedBoolean)
                    (begin
                    (send this jm_paintNotVisitedRelativeToPoint_3 _graphics (send _geographicMapInterface jm_getAllBinaryTiledLayer_0) (send _geographicMapCellPosition jm_getPoint_0))))) (jloop)))))))))
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (send (get-field f_list this) jm_clear_0)
        (send (get-field f_visitedList this) jm_clear_0)
        (set-field! f_totalVisited this 0))))))
(define (GeographicMapCellHistory.jclassValue) GeographicMapCellHistory%)

(define GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY 'jnone)
(define (GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)
  (when (eq? GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY 'jnone) (set! GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (JR.newArray JR.null 0)))
  GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)
(define (GeographicMapCellHistory.jsetstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY value) (set! GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY value))

(define (GeographicMapCellHistory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_booleanFactory this (BooleanFactory.jm_getInstance_0))
    
    
    (set-field! f_MISSED_INFO this "Missed")
    (set-field! f_animation this (TextAnimation.jnew_2 (get-field f_MISSED_INFO this) (AnimationBehavior.jm_getInstance_0)))
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    
    (set-field! f_halfWidth this 0)
    (set-field! f_fontHeight this 0)
    (set-field! f_RED this (JR.className (get-field f_RED (BasicColorFactory.jm_getInstance_0))))
    (let ()
      (let/ec jreturn
        (set-field! f_list this (BasicArrayListD.jnew_0))
        (set-field! f_visitedList this (BasicArrayListD.jnew_0))
        (send this jm_init_0))))
(define (GeographicMapCellHistory.jnew_0)
  (define this (new GeographicMapCellHistory% [jclass "GeographicMapCellHistory"]))
  (GeographicMapCellHistory.jinit_0 this)
  this)



