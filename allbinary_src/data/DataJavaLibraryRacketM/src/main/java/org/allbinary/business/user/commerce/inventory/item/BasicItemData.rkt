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
;; package org.allbinary.business.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.BasicItemData")
    (field [f_ITEM JR.null])
    (field [f_TOTAL JR.null])
    (field [f_ID JR.null])
    (field [f_NUMBER JR.null])
    (field [f_INBASKETS JR.null])
    (field [f_WEIGHT JR.null])
    (field [f_NEWORUSED JR.null])
    (field [f_SUMMARY JR.null])
    (field [f_DISTRIBUTOR JR.null])
    (field [f_IDUSEDBYDISTRIBUTOR JR.null])
    (field [f_PRODUCEDBY JR.null])
    (field [f_PRODUCTIONDATE JR.null])
    (field [f_STARTPRODUCTIONDATE JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_KEYWORDS JR.null])
    (field [f_CATEGORY JR.null])
    (field [f_TYPE JR.null])
    (field [f_IMAGE JR.null])
    (field [f_SMALLIMAGE JR.null])
    (field [f_MEDIUMIMAGE JR.null])
    (field [f_LARGEIMAGE JR.null])
    (field [f_PRICE JR.null])
    (field [f_COMMENT JR.null])
    (field [f_CUSTOMS JR.null])
    (field [f_DOWNLOADS JR.null])
    (field [f_GROUPS JR.null])
    (field [f_OPTIONS JR.null])
    (field [f_PERMISSIONS JR.null])
    (field [f_SPECIALS JR.null])))
(define (BasicItemData.jclassValue) BasicItemData%)
(JR.registerType "BasicItemData" BasicItemData%)

(define BasicItemData.jcell_instance 'jnone)
(define (BasicItemData.jstatic_instance)
  (when (eq? BasicItemData.jcell_instance 'jnone) (set! BasicItemData.jcell_instance (BasicItemData.jnew_0)))
  BasicItemData.jcell_instance)
(define (BasicItemData.jsetstatic_instance value) (set! BasicItemData.jcell_instance value))

(define (BasicItemData.jinit_0 this)
    (set-field! f_ITEM this "BASICITEM")
    (set-field! f_TOTAL this "BASICITEM_TOTAL")
    (set-field! f_ID this "BASICITEM_ID")
    (set-field! f_NUMBER this "BASICITEM_NUMBER")
    (set-field! f_INBASKETS this "BASICITEM_IN_BASKETS")
    (set-field! f_WEIGHT this "BASICITEM_WEIGHT")
    (set-field! f_NEWORUSED this "BASICITEM_NEW_OR_USED")
    (set-field! f_SUMMARY this "BASICITEM_SUMMARY")
    (set-field! f_DISTRIBUTOR this "BASICITEM_DISTRIBUTOR")
    (set-field! f_IDUSEDBYDISTRIBUTOR this "BASICITEM_IDUSEDBYDISTRIBUTOR")
    (set-field! f_PRODUCEDBY this "BASICITEM_PRODUCEDBY")
    (set-field! f_PRODUCTIONDATE this "BASICITEM_PRODUCTIONDATE")
    (set-field! f_STARTPRODUCTIONDATE this "BASICITEM_STARTPRODUCTIONDATE")
    (set-field! f_DESCRIPTION this "BASICITEM_DESCRIPTION")
    (set-field! f_KEYWORDS this "BASICITEM_KEYWORDS")
    (set-field! f_CATEGORY this "BASICITEM_CATEGORY")
    (set-field! f_TYPE this "BASICITEM_TYPE")
    (set-field! f_IMAGE this "BASICITEM_IMG")
    (set-field! f_SMALLIMAGE this "BASICITEM_SMALL_IMG")
    (set-field! f_MEDIUMIMAGE this "BASICITEM_MEDIUM_IMG")
    (set-field! f_LARGEIMAGE this "BASICITEM_LARGE_IMG")
    (set-field! f_PRICE this "BASICITEM_PRICE")
    (set-field! f_COMMENT this "BASICITEM_COMMENT")
    (set-field! f_CUSTOMS this "BASICITEM_CUSTOMS")
    (set-field! f_DOWNLOADS this "BASICITEM_DOWNLOADS")
    (set-field! f_GROUPS this "BASICITEM_GROUPS")
    (set-field! f_OPTIONS this "BASICITEM_OPTIONS")
    (set-field! f_PERMISSIONS this "BASICITEM_PERMISSIONS")
    (set-field! f_SPECIALS this "BASICITEM_SPECIALS")
  (void))
(define (BasicItemData.jnew_0)
  (define this (new BasicItemData% [jclass "BasicItemData"]))
  (BasicItemData.jinit_0 this)
  this)

(define (BasicItemData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicItemData.jstatic_instance)))))



