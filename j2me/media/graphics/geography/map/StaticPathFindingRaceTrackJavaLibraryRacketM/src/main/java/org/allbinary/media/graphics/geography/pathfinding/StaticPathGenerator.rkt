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
;; package org.allbinary.media.graphics.geography.pathfinding

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "./PathGeneratorInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/graphics/geography/map/PathData.rkt" (PathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["./PathCacheFactory.rkt" (PathCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./PathGeneratorInterface.rkt"))

(define StaticPathGenerator%
  (class JObject%
    (super-new)
    (field [f_logUtil JR.null])
    (field [f_basicArrayListUtil JR.null])
    (define/public (jm_init_2 _geographicMapInterface _totalPaths)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 _geographicMapCellPositionFactory _pathList)
    (let ([_list JR.null][_size JR.null][_basicGeographicMapCellPosition JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (set! _size (send _pathList jm_size_0))
        (set! _basicGeographicMapCellPosition JR.null)
        (set! _geographicMapCellPosition JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _basicGeographicMapCellPosition (send _pathList jm_get_1 _index))
            (set! _geographicMapCellPosition (send _geographicMapCellPositionFactory jm_getAt_2 (send _basicGeographicMapCellPosition jm_getColumn_0) (send _basicGeographicMapCellPosition jm_getRow_0)))
            (send _list jm_add_1 _geographicMapCellPosition))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _list))))
    (define/public (jm_createList_4 _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths)
    (let ([_commonStrings JR.null][_pathCacheFactory JR.null][_mapIdInteger JR.null][_list JR.null][_smallIntegerSingletonFactory JR.null][_geographicMapCellPositionFactory JR.null][_id JR.null][_basicList JR.null][_size JR.null][_pathList JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_GET_INSTANCE _commonStrings) _e)
            (jreturn (BasicArrayListD.jnew_0)))])
            (set! _pathCacheFactory (PathCacheFactory.jm_getInstance_0))
            (set! _mapIdInteger (JR.className (send _geographicMapInterface jm_getAllBinaryTiledLayer_0)))
            (set! _list (send _pathCacheFactory jm_getOrCreate_1 _mapIdInteger))
            (when (eq? _list (send (get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))
                (begin
                (set! _list (BasicArrayListD.jnew_0))
                (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
                (set! _geographicMapCellPositionFactory (send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
                (set! _id (JR.i32 (+ (get-field f_OFFSET (PathData.jm_getInstance_0)) (JR.i32 (JR.toIntegral _mapIdInteger)))))
                (set! _basicList (send _pathCacheFactory jm_getOrCreate_1 (send _smallIntegerSingletonFactory jm_getAt_1 _id)))
                (set! _size (send _basicList jm_size_0))
                (set! _pathList JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _pathList (send this jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 _geographicMapCellPositionFactory (send _basicList jm_get_1 _index)))
                    (send _list jm_add_1 _pathList))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (send _pathCacheFactory jm_add_2 _mapIdInteger _list)
                (send _pathCacheFactory jm_remove_1 (send _smallIntegerSingletonFactory jm_getAt_1 _id))))
            (send (get-field f_logUtil this) jm_putF_3 (send (send (send (StringMaker.jnew_0) jm_append_1 "Using Cached Path(s): ") jm_append_1 (send (StringUtil.jm_getInstance_0) jm_toString_1 _list)) jm_toString_0) this (get-field f_GET_INSTANCE _commonStrings))
            (jreturn _list)))))))
(define (StaticPathGenerator.jclassValue) StaticPathGenerator%)

(define (StaticPathGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (PreLogUtil.jm_put_3 "Using Static Path Finding" this (get-field f_CONSTRUCTOR (CommonStrings.jm_getInstance_0))))))
(define (StaticPathGenerator.jnew_0)
  (define this (new StaticPathGenerator% [jclass "StaticPathGenerator"]))
  (StaticPathGenerator.jinit_0 this)
  this)



