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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/Calendar.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "./ItemInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_0 Money.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/data/generator/ProductIdGenerator.rkt" (ProductIdGenerator.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ItemInterface.rkt"))

(define BasicItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.BasicItem")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_basicItemData JR.null])
    (field [f_itemId JR.null])
    (field [f_number JR.null])
    (field [f_inBaskets JR.null])
    (field [f_weight JR.null])
    (field [f_enabled JR.null])
    (field [f_newOrUsed JR.null])
    (field [f_summary JR.null])
    (field [f_distributor JR.null])
    (field [f_idUsedByDistributor JR.null])
    (field [f_producedBy JR.null])
    (field [f_productionDate JR.null])
    (field [f_startProductionDate JR.null])
    (field [f_description JR.null])
    (field [f_keywords JR.null])
    (field [f_category JR.null])
    (field [f_type JR.null])
    (field [f_smallImage JR.null])
    (field [f_mediumImage JR.null])
    (field [f_largeImage JR.null])
    (field [f_price JR.null])
    (field [f_comment JR.null])
    (field [f_customs JR.null])
    (field [f_downloads JR.null])
    (field [f_groups JR.null])
    (field [f_options JR.null])
    (field [f_permissions JR.null])
    (field [f_specials JR.null])
    (field [f_downloadable #f])
    (field [f_timeEntered JR.null])
    (field [f_lastModified JR.null])
    (define/public (jm_setId_1 _itemId)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_itemId this _itemId))))
    (define/public (jm_setNumber_1 _number)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_number this _number))))
    (define/public (jm_setInBaskets_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inBaskets this _value))))
    (define/public (jm_setWeight_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_weight this _value))))
    (define/public (jm_setNewOrUsed_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newOrUsed this _value))))
    (define/public (jm_setSummary_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_summary this _value))))
    (define/public (jm_setDistributor_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_distributor this _value))))
    (define/public (jm_setIdUsedByDistributor_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_idUsedByDistributor this _value))))
    (define/public (jm_setProducedBy_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_producedBy this _value))))
    (define/public (jm_setProductionDate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_productionDate this _value))))
    (define/public (jm_setStartProductionDate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_startProductionDate this _value))))
    (define/public (jm_setDescription_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_description this _value))))
    (define/public (jm_setKeywords_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_keywords this _value))))
    (define/public (jm_setCategory_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_category this _value))))
    (define/public (jm_setType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _value))))
    (define/public (jm_setSmallImage_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_smallImage this _value))))
    (define/public (jm_setMediumImage_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mediumImage this _value))))
    (define/public (jm_setLargeImage_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_largeImage this _value))))
    (define/public (jm_setTimeEntered_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeEntered this _value))))
    (define/public (jm_setLastModified_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastModified this _value))))
    (define/public (jm_setPrice_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_price this _value))))
    (define/public (jm_setComment_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_comment this _value))))
    (define/public (jm_setCustoms_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_customs this _value))))
    (define/public (jm_setDownloads_1 _value)
    (let ([_downloadInteger JR.null])
      (let/ec jreturn
        (JR.set-field! f_downloads this _value)
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_downloads this)))
            (begin
            (set! _downloadInteger (Integer.jm_valueOf_1 (JR.get-field f_downloads this)))
            (when (not (eq? (JR.i32 (JR.toIntegral _downloadInteger)) 0))
                (begin
                (JR.send this jm_setDownloadable_1 #t))))))))
    (define/public (jm_setGroups_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_groups this _value))))
    (define/public (jm_setOptions_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_options this _value))))
    (define/public (jm_setPermissions_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_permissions this _value))))
    (define/public (jm_setSpecials_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_specials this _value))))
    (define/public (jm_setEnabled_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_enabled this _value))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_itemId this)))))
    (define/public (jm_getNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_number this)))))
    (define/public (jm_getInBaskets_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inBaskets this)))))
    (define/public (jm_getWeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_weight this)))))
    (define/public (jm_getNewOrUsed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_newOrUsed this)))))
    (define/public (jm_getSummary_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_summary this)))))
    (define/public (jm_getDistributor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_distributor this)))))
    (define/public (jm_getIdUsedByDistributor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_idUsedByDistributor this)))))
    (define/public (jm_getProducedBy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_producedBy this)))))
    (define/public (jm_getProductionDate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_productionDate this)))))
    (define/public (jm_getStartProductionDate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_startProductionDate this)))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_getKeywords_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_keywords this)))))
    (define/public (jm_getCategory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_category this)))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/public (jm_getSmallImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_smallImage this)))))
    (define/public (jm_getMediumImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mediumImage this)))))
    (define/public (jm_getLargeImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_largeImage this)))))
    (define/public (jm_getTimeEntered_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeEntered this)))))
    (define/public (jm_getLastModified_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastModified this)))))
    (define/public (jm_getPrice_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_price this)))))
    (define/public (jm_getComment_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_comment this)))))
    (define/public (jm_getCustoms_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_customs this)))))
    (define/public (jm_getDownloads_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_downloads this)))))
    (define/public (jm_getGroups_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_groups this)))))
    (define/public (jm_getOptions_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_options this)))))
    (define/public (jm_getPermissions_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_permissions this)))))
    (define/public (jm_getSpecials_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_specials this)))))
    (define/public (jm_setDownloadable_1 _downloadable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_downloadable this _downloadable))))
    (define/public (jm_isDownloadable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_downloadable this)))))
    (define/public (jm_getEnabled_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_enabled this)))))
    (define/public (jm_getTotal_0)
    (let ([_itemTotal JR.null])
      (let/ec jreturn
        (set! _itemTotal (Money.jnew_1 (JR.get-field f_price this)))
        (JR.send _itemTotal jm_multiply_1 (JR.i32 (JR.toIntegral (JR.get-field f_number this))))
        (jreturn _itemTotal))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "toHashMap")))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_ID (JR.get-field f_basicItemData this)) (JR.get-field f_itemId this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NUMBER (JR.get-field f_basicItemData this)) (JR.get-field f_number this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_INBASKETS (JR.get-field f_basicItemData this)) (JR.get-field f_inBaskets this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_WEIGHT (JR.get-field f_basicItemData this)) (JR.get-field f_weight this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)) (JR.get-field f_enabled this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NEWORUSED (JR.get-field f_basicItemData this)) (JR.get-field f_newOrUsed this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SUMMARY (JR.get-field f_basicItemData this)) (JR.get-field f_summary this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DISTRIBUTOR (JR.get-field f_basicItemData this)) (JR.get-field f_distributor this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_IDUSEDBYDISTRIBUTOR (JR.get-field f_basicItemData this)) (JR.get-field f_idUsedByDistributor this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PRODUCEDBY (JR.get-field f_basicItemData this)) (JR.get-field f_producedBy this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PRODUCTIONDATE (JR.get-field f_basicItemData this)) (JR.get-field f_productionDate this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_STARTPRODUCTIONDATE (JR.get-field f_basicItemData this)) (JR.get-field f_startProductionDate this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DESCRIPTION (JR.get-field f_basicItemData this)) (JR.get-field f_description this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)) (JR.get-field f_keywords this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_CATEGORY (JR.get-field f_basicItemData this)) (JR.get-field f_category this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TYPE (JR.get-field f_basicItemData this)) (JR.get-field f_type this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SMALLIMAGE (JR.get-field f_basicItemData this)) (JR.get-field f_smallImage this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_MEDIUMIMAGE (JR.get-field f_basicItemData this)) (JR.get-field f_mediumImage this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_LARGEIMAGE (JR.get-field f_basicItemData this)) (JR.get-field f_largeImage this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.str (JR.send _calendar jm_getTimeInMillis_0)))
        (JR.send _hashMap jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (JR.send _hashMap jm_put_2 (JR.get-field f_PRICE (JR.get-field f_basicItemData this)) (JR.send (JR.get-field f_price this) jm_toString_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_COMMENT (JR.get-field f_basicItemData this)) (JR.get-field f_comment this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_CUSTOMS (JR.get-field f_basicItemData this)) (JR.get-field f_customs this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DOWNLOADS (JR.get-field f_basicItemData this)) (JR.send this jm_getDownloads_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_GROUPS (JR.get-field f_basicItemData this)) (JR.get-field f_groups this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_OPTIONS (JR.get-field f_basicItemData this)) (JR.get-field f_options this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PERMISSIONS (JR.get-field f_basicItemData this)) (JR.get-field f_permissions this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SPECIALS (JR.get-field f_basicItemData this)) (JR.get-field f_specials this))
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "toVector")))
        (set! _values (BasicArrayListD.jnew_0))
        (JR.send _values jm_add_1 (JR.get-field f_itemId this))
        (JR.send _values jm_add_1 (JR.get-field f_number this))
        (JR.send _values jm_add_1 (JR.get-field f_inBaskets this))
        (JR.send _values jm_add_1 (JR.get-field f_weight this))
        (JR.send _values jm_add_1 (JR.get-field f_enabled this))
        (JR.send _values jm_add_1 (JR.get-field f_newOrUsed this))
        (JR.send _values jm_add_1 (JR.get-field f_summary this))
        (JR.send _values jm_add_1 (JR.get-field f_distributor this))
        (JR.send _values jm_add_1 (JR.get-field f_idUsedByDistributor this))
        (JR.send _values jm_add_1 (JR.get-field f_producedBy this))
        (JR.send _values jm_add_1 (JR.get-field f_productionDate this))
        (JR.send _values jm_add_1 (JR.get-field f_startProductionDate this))
        (JR.send _values jm_add_1 (JR.get-field f_description this))
        (JR.send _values jm_add_1 (JR.get-field f_keywords this))
        (JR.send _values jm_add_1 (JR.get-field f_category this))
        (JR.send _values jm_add_1 (JR.get-field f_type this))
        (JR.send _values jm_add_1 (JR.send this jm_getSmallImage_0))
        (JR.send _values jm_add_1 (JR.send this jm_getMediumImage_0))
        (JR.send _values jm_add_1 (JR.send this jm_getLargeImage_0))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.str (JR.send _calendar jm_getTimeInMillis_0)))
        (JR.send _values jm_add_1 _time)
        (JR.send _values jm_add_1 _time)
        (JR.send _values jm_add_1 (JR.send (JR.get-field f_price this) jm_toString_0))
        (JR.send _values jm_add_1 (JR.get-field f_comment this))
        (JR.send _values jm_add_1 (JR.get-field f_customs this))
        (JR.send _values jm_add_1 (JR.send this jm_getDownloads_0))
        (JR.send _values jm_add_1 (JR.get-field f_groups this))
        (JR.send _values jm_add_1 (JR.get-field f_options this))
        (JR.send _values jm_add_1 (JR.get-field f_permissions this))
        (JR.send _values jm_add_1 (JR.get-field f_specials this))
        (jreturn _values))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getId_0)))))))
(define (BasicItem.jclassValue) BasicItem%)
(JR.registerType "BasicItem" BasicItem%)

(define (BasicItem.jinit_1 this _itemHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "Constructor(HashMap)")))
        (JR.set-field! f_itemId this (JR.send _itemHashMap jm_get_1 (JR.get-field f_ID (JR.get-field f_basicItemData this))))
        (JR.set-field! f_number this (JR.send _itemHashMap jm_get_1 (JR.get-field f_NUMBER (JR.get-field f_basicItemData this))))
        (JR.set-field! f_inBaskets this (JR.send _itemHashMap jm_get_1 (JR.get-field f_INBASKETS (JR.get-field f_basicItemData this))))
        (JR.set-field! f_weight this (JR.send _itemHashMap jm_get_1 (JR.get-field f_WEIGHT (JR.get-field f_basicItemData this))))
        (JR.set-field! f_enabled this (JR.send _itemHashMap jm_get_1 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0))))
        (JR.set-field! f_newOrUsed this (JR.send _itemHashMap jm_get_1 (JR.get-field f_NEWORUSED (JR.get-field f_basicItemData this))))
        (JR.set-field! f_summary this (JR.send _itemHashMap jm_get_1 (JR.get-field f_SUMMARY (JR.get-field f_basicItemData this))))
        (JR.set-field! f_distributor this (JR.send _itemHashMap jm_get_1 (JR.get-field f_DISTRIBUTOR (JR.get-field f_basicItemData this))))
        (JR.set-field! f_idUsedByDistributor this (JR.send _itemHashMap jm_get_1 (JR.get-field f_IDUSEDBYDISTRIBUTOR (JR.get-field f_basicItemData this))))
        (JR.set-field! f_producedBy this (JR.send _itemHashMap jm_get_1 (JR.get-field f_PRODUCEDBY (JR.get-field f_basicItemData this))))
        (JR.set-field! f_productionDate this (JR.send _itemHashMap jm_get_1 (JR.get-field f_PRODUCTIONDATE (JR.get-field f_basicItemData this))))
        (JR.set-field! f_startProductionDate this (JR.send _itemHashMap jm_get_1 (JR.get-field f_STARTPRODUCTIONDATE (JR.get-field f_basicItemData this))))
        (JR.set-field! f_description this (JR.send _itemHashMap jm_get_1 (JR.get-field f_DESCRIPTION (JR.get-field f_basicItemData this))))
        (JR.set-field! f_keywords this (JR.send _itemHashMap jm_get_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))))
        (JR.set-field! f_category this (JR.send _itemHashMap jm_get_1 (JR.get-field f_CATEGORY (JR.get-field f_basicItemData this))))
        (JR.set-field! f_type this (JR.send _itemHashMap jm_get_1 (JR.get-field f_TYPE (JR.get-field f_basicItemData this))))
        (JR.set-field! f_smallImage this (JR.send _itemHashMap jm_get_1 (JR.get-field f_SMALLIMAGE (JR.get-field f_basicItemData this))))
        (JR.set-field! f_mediumImage this (JR.send _itemHashMap jm_get_1 (JR.get-field f_MEDIUMIMAGE (JR.get-field f_basicItemData this))))
        (JR.set-field! f_largeImage this (JR.send _itemHashMap jm_get_1 (JR.get-field f_LARGEIMAGE (JR.get-field f_basicItemData this))))
        (JR.set-field! f_timeEntered this (JR.send _itemHashMap jm_get_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))))
        (JR.set-field! f_lastModified this (JR.send _itemHashMap jm_get_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0))))
        (JR.set-field! f_price this (Money.jnew_1 (JR.send _itemHashMap jm_get_1 (JR.get-field f_PRICE (JR.get-field f_basicItemData this)))))
        (JR.set-field! f_comment this (JR.send _itemHashMap jm_get_1 (JR.get-field f_COMMENT (JR.get-field f_basicItemData this))))
        (JR.set-field! f_customs this (JR.send _itemHashMap jm_get_1 (JR.get-field f_CUSTOMS (JR.get-field f_basicItemData this))))
        (JR.send this jm_setDownloads_1 (JR.send _itemHashMap jm_get_1 (JR.get-field f_DOWNLOADS (JR.get-field f_basicItemData this))))
        (JR.set-field! f_groups this (JR.send _itemHashMap jm_get_1 (JR.get-field f_GROUPS (JR.get-field f_basicItemData this))))
        (JR.set-field! f_options this (JR.send _itemHashMap jm_get_1 (JR.get-field f_OPTIONS (JR.get-field f_basicItemData this))))
        (JR.set-field! f_permissions this (JR.send _itemHashMap jm_get_1 (JR.get-field f_PERMISSIONS (JR.get-field f_basicItemData this))))
        (JR.set-field! f_specials this (JR.send _itemHashMap jm_get_1 (JR.get-field f_SPECIALS (JR.get-field f_basicItemData this)))))))
(define (BasicItem.jnew_1 _itemHashMap)
  (define this (new BasicItem% [jclass "BasicItem"]))
  (BasicItem.jinit_1 this _itemHashMap)
  this)

(define (BasicItem.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_EMPTY JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (set! _EMPTY (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.set-field! f_itemId this (JR.send (ProductIdGenerator.jnew_0) jm_getNext_0))
        (JR.set-field! f_number this (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))
        (JR.set-field! f_inBaskets this _EMPTY)
        (JR.set-field! f_weight this _EMPTY)
        (JR.set-field! f_enabled this _EMPTY)
        (JR.set-field! f_newOrUsed this _EMPTY)
        (JR.set-field! f_summary this _EMPTY)
        (JR.set-field! f_distributor this _EMPTY)
        (JR.set-field! f_idUsedByDistributor this _EMPTY)
        (JR.set-field! f_producedBy this _EMPTY)
        (JR.set-field! f_productionDate this _EMPTY)
        (JR.set-field! f_startProductionDate this _EMPTY)
        (JR.set-field! f_description this _EMPTY)
        (JR.set-field! f_keywords this _EMPTY)
        (JR.set-field! f_category this _EMPTY)
        (JR.set-field! f_type this _EMPTY)
        (JR.set-field! f_smallImage this _EMPTY)
        (JR.set-field! f_mediumImage this _EMPTY)
        (JR.set-field! f_largeImage this _EMPTY)
        (JR.set-field! f_timeEntered this _EMPTY)
        (JR.set-field! f_lastModified this _EMPTY)
        (JR.set-field! f_price this (Money.jnew_0))
        (JR.set-field! f_comment this _EMPTY)
        (JR.set-field! f_customs this _EMPTY)
        (JR.send this jm_setDownloads_1 _EMPTY)
        (JR.set-field! f_groups this _EMPTY)
        (JR.set-field! f_options this _EMPTY)
        (JR.set-field! f_permissions this _EMPTY)
        (JR.set-field! f_specials this _EMPTY))))
(define (BasicItem.jnew_0)
  (define this (new BasicItem% [jclass "BasicItem"]))
  (BasicItem.jinit_0 this)
  this)



