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
;; package org.allbinary.game.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./FeaturedResourceFactory.rkt")
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/relationship/RelativeLayerRelationship.rkt" (RelativeLayerRelationship.jnew_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./FeaturedResourceFactory.rkt"))

(define FeaturedResourceRelativeRelationshipFactory%
  (class FeaturedResourceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory")
    (field [f_basicArrayListUtil JR.null])
    (define/public (jm_getRelativeRelationshipList_2 _resource _layer)
    (let ([_featureReleaseList JR.null][_size JR.null][_featureInterface JR.null][_list JR.null][_index JR.null])
      (let/ec jreturn
        (set! _featureReleaseList (JR.send this jm_getList_0))
        (set! _size (JR.send (JR.send this jm_getList_0) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _featureInterface (vector-ref (JR.get-field f_objectArray _featureReleaseList) _index))
            (when (JR.send _featureInterface jm_isFeature_0)
                (begin
                (set! _list (JR.send _featureInterface jm_getResourceRelativeRelationshipList_1 _resource))
                (when (not (eq? _list (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                    (begin
                    (jreturn (JR.send this jm_duplicate_2 _list _layer)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Not available for current feature selection or Resource: ") jm_append_1 _resource) jm_toString_0))))))
    (define/public (jm_duplicate_2 _list _layer)
    (let ([_pointFactory JR.null][_newList JR.null][_size JR.null][_relativeRelationship JR.null][_index JR.null])
      (let/ec jreturn
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _newList (BasicArrayListD.jnew_0))
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _relativeRelationship (vector-ref (JR.get-field f_objectArray _list) _index))
            (JR.send _newList jm_add_1 (RelativeLayerRelationship.jnew_3 _layer (JR.send _pointFactory jm_createXY_2 (JR.send _relativeRelationship jm_getX_0) (JR.send _relativeRelationship jm_getY_0)) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _newList))))))
(define (FeaturedResourceRelativeRelationshipFactory.jclassValue) FeaturedResourceRelativeRelationshipFactory%)
(JR.registerType "FeaturedResourceRelativeRelationshipFactory" FeaturedResourceRelativeRelationshipFactory%)

(JR.registerClass! FeaturedResourceRelativeRelationshipFactory% FeaturedResourceFactory% #f)

(define FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE 'jnone)
(define (FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE)
  (JR.clinitChain FeaturedResourceFactory%)
  (when (eq? FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE 'jnone) (set! FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE (FeaturedResourceRelativeRelationshipFactory.jnew_0)))
  FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE)
(define (FeaturedResourceRelativeRelationshipFactory.jsetstatic_INSTANCE value)
  (JR.clinitChain FeaturedResourceFactory%) (set! FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE value))

(define (FeaturedResourceRelativeRelationshipFactory.jinit_0 this)
  (FeaturedResourceFactory.jinit_0 this)
    (JR.set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (FeaturedResourceRelativeRelationshipFactory.jnew_0)
  (JR.clinitChain FeaturedResourceFactory%)
  (define this (new FeaturedResourceRelativeRelationshipFactory% [jclass "FeaturedResourceRelativeRelationshipFactory"]))
  (FeaturedResourceRelativeRelationshipFactory.jinit_0 this)
  this)

(define (FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0)
  (JR.clinitChain FeaturedResourceFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE)))))



