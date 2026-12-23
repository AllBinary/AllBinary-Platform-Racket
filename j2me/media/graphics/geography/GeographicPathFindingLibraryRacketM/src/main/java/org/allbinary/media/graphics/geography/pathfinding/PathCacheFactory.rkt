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
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define PathCacheFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory")
    (field [f_basicArrayListUtil JR.null])
    (field [f_hashtable JR.null])
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hashtable this) jm_size_0)))))
    (define/public (jm_add_2 _pathId _list)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashtable this) jm_put_2 _pathId _list))))
    (define/public (jm_remove_1 _pathId)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashtable this) jm_remove_1 _pathId))))
    (define/public (jm_removeAll_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashtable this) jm_clear_0)
        (when (> (JR.send (JR.get-field f_hashtable this) jm_size_0) 0)
            (begin
            (raise (JR.newException "Exception" "Did not clear")))))))
    (define/public (jm_getOrCreate_1 _pathIdInteger)
    (let ([_listCanBeNull JR.null])
      (let/ec jreturn
        (set! _listCanBeNull (JR.send (JR.get-field f_hashtable this) jm_get_1 _pathIdInteger))
        (when (JR.null? _listCanBeNull)
            (begin
            (set! _listCanBeNull (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))))
        (jreturn _listCanBeNull))))))
(define (PathCacheFactory.jclassValue) PathCacheFactory%)
(JR.registerType "PathCacheFactory" PathCacheFactory%)

(define PathCacheFactory.jcell_pathFactory 'jnone)
(define (PathCacheFactory.jstatic_pathFactory)
  (when (eq? PathCacheFactory.jcell_pathFactory 'jnone) (set! PathCacheFactory.jcell_pathFactory (PathCacheFactory.jnew_0)))
  PathCacheFactory.jcell_pathFactory)
(define (PathCacheFactory.jsetstatic_pathFactory value) (set! PathCacheFactory.jcell_pathFactory value))

(define (PathCacheFactory.jinit_0 this)
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (let ()
      (let/ec jreturn (void))))
(define (PathCacheFactory.jnew_0)
  (define this (new PathCacheFactory% [jclass "PathCacheFactory"]))
  (PathCacheFactory.jinit_0 this)
  this)

(define (PathCacheFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PathCacheFactory.jstatic_pathFactory)))))



