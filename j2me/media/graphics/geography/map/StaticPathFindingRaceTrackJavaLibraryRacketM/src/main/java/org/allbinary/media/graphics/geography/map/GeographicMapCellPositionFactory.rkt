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
  "./GeographicMapCellPositionBaseFactory.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./BasicGeographicMapCellPositionFactory.rkt" (BasicGeographicMapCellPositionFactory.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapCellPositionBaseFactory.rkt"))

(define GeographicMapCellPositionFactory%
  (class GeographicMapCellPositionBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory")
    (field [f_logUtil JR.null])
    (define/override (jm_getInstance_1 _geographicMapInterface)
    (let ([_commonStrings JR.null][_allBinaryTiledLayer JR.null][_geographicMapCellPositionFactoryCanBeNull JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _allBinaryTiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _geographicMapCellPositionFactoryCanBeNull (JR.send (GeographicMapCellPositionFactory.jstatic_hashtable) jm_get_1 (JR.send _allBinaryTiledLayer jm_getDataId_0)))
        (if (JR.null? _geographicMapCellPositionFactoryCanBeNull)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Creating GeographicMapCellPositionFactory for TileLayer: ") jm_appendint_1 (JR.valueCall (JR.send _allBinaryTiledLayer jm_getDataId_0) 'jm_intValue_0)) jm_toString_0) this (JR.get-field f_GET_INSTANCE _commonStrings))
            (set! _geographicMapCellPositionFactoryCanBeNull (BasicGeographicMapCellPositionFactory.jnew_1 _geographicMapInterface))
            (JR.send (GeographicMapCellPositionFactory.jstatic_hashtable) jm_put_2 (JR.send _allBinaryTiledLayer jm_getDataId_0) _geographicMapCellPositionFactoryCanBeNull)
            (jreturn _geographicMapCellPositionFactoryCanBeNull))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Reusing GeographicMapCellPositionFactory for TileLayer: ") jm_appendint_1 (JR.valueCall (JR.send _allBinaryTiledLayer jm_getDataId_0) 'jm_intValue_0)) jm_toString_0) this (JR.get-field f_GET_INSTANCE _commonStrings))
            (jreturn _geographicMapCellPositionFactoryCanBeNull))))))))
(define (GeographicMapCellPositionFactory.jclassValue) GeographicMapCellPositionFactory%)
(JR.registerType "GeographicMapCellPositionFactory" GeographicMapCellPositionFactory%)

(JR.registerClass! GeographicMapCellPositionFactory% GeographicMapCellPositionBaseFactory% #f)

(define GeographicMapCellPositionFactory.jcell_hashtable 'jnone)
(define (GeographicMapCellPositionFactory.jstatic_hashtable)
  (JR.clinitChain GeographicMapCellPositionBaseFactory%)
  (when (eq? GeographicMapCellPositionFactory.jcell_hashtable 'jnone) (set! GeographicMapCellPositionFactory.jcell_hashtable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0)))
  GeographicMapCellPositionFactory.jcell_hashtable)
(define (GeographicMapCellPositionFactory.jsetstatic_hashtable value)
  (JR.clinitChain GeographicMapCellPositionBaseFactory%) (set! GeographicMapCellPositionFactory.jcell_hashtable value))

(define (GeographicMapCellPositionFactory.jinit_0 this)
  (GeographicMapCellPositionBaseFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (GeographicMapCellPositionFactory.jnew_0)
  (JR.clinitChain GeographicMapCellPositionBaseFactory%)
  (define this (new GeographicMapCellPositionFactory% [jclass "GeographicMapCellPositionFactory"]))
  (GeographicMapCellPositionFactory.jinit_0 this)
  this)

(define (GeographicMapCellPositionFactory.jm_getHashtable_0)
  (JR.clinitChain GeographicMapCellPositionBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapCellPositionFactory.jstatic_hashtable)))))



