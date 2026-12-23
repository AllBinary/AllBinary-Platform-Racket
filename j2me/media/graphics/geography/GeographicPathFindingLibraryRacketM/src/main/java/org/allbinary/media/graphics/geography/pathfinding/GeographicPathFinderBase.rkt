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
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GeographicPathFinderBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase")
    (field [f_commonStrings JR.null])
    (define/public (jm_searchTotalPath_3 _startPathFindingNodeList _endPathFindingNodeList _totalPaths)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_searchTotalPathN_4 _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GeographicPathFinderBase.jclassValue) GeographicPathFinderBase%)
(JR.registerType "GeographicPathFinderBase" GeographicPathFinderBase%)

(define GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE 'jnone)
(define (GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE)
  (when (eq? GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE 'jnone) (set! GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE (GeographicPathFinderBase.jnew_0)))
  GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE)
(define (GeographicPathFinderBase.jsetstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE value) (set! GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE value))

(define (GeographicPathFinderBase.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (GeographicPathFinderBase.jnew_0)
  (define this (new GeographicPathFinderBase% [jclass "GeographicPathFinderBase"]))
  (GeographicPathFinderBase.jinit_0 this)
  this)



