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
;; package views.generic.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define InventoryColumnUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.InventoryColumnUtil")
    (field [f_logUtil JR.null])
    (field [f_basicItemData JR.null])
    (define/public (jm_getColumnWhereLike_3 _inventoryEntity _category _column)
    (let ([_keywords JR.null][_vectorOfHashMaps JR.null][_size JR.null][_hashMap JR.null][_categoryName JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Start Category: " _category) this "getKeywords")
        (set! _keywords (BasicArrayListD.jnew_0))
        (set! _vectorOfHashMaps (JR.send _inventoryEntity jm_getAllRows_0))
        (set! _size (JR.send _vectorOfHashMaps jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _hashMap (JR.send _vectorOfHashMaps jm_get_1 _index))
            (set! _categoryName (JR.send _hashMap jm_get_1 (JR.get-field f_CATEGORY (JR.get-field f_basicItemData this))))
            (when (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _categoryName)) (JR.startsWith _categoryName _category))
                (begin
                (JR.send _keywords jm_add_1 (JR.send _hashMap jm_get_1 _column)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _keywords))))))
(define (InventoryColumnUtil.jclassValue) InventoryColumnUtil%)
(JR.registerType "InventoryColumnUtil" InventoryColumnUtil%)

(define InventoryColumnUtil.jcell_instance 'jnone)
(define (InventoryColumnUtil.jstatic_instance)
  (when (eq? InventoryColumnUtil.jcell_instance 'jnone) (set! InventoryColumnUtil.jcell_instance (InventoryColumnUtil.jnew_0)))
  InventoryColumnUtil.jcell_instance)
(define (InventoryColumnUtil.jsetstatic_instance value) (set! InventoryColumnUtil.jcell_instance value))

(define (InventoryColumnUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
  (void))
(define (InventoryColumnUtil.jnew_0)
  (define this (new InventoryColumnUtil% [jclass "InventoryColumnUtil"]))
  (InventoryColumnUtil.jinit_0 this)
  this)

(define (InventoryColumnUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InventoryColumnUtil.jstatic_instance)))))



