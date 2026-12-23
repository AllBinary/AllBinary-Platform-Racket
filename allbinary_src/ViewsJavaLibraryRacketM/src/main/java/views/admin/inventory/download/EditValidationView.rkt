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
;; package views.admin.inventory.download

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Boolean.rkt"
  "./DownloadableInventoryItemView.rkt")
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData.rkt" (DownloadItemData.jstatic_ID)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityFactory.rkt" (DownloadItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DownloadableInventoryItemView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define EditValidationView%
  (class DownloadableInventoryItemView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.download.EditValidationView")
    (field [f_downloadItemId JR.null])
    (define/override (jm_getFormData_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (RequestParams.jnew_1 (JR.get-field f_request this)) jm_toHashMap_0))
        (when (JR.null? _hashMap)
            (begin
            (raise (JR.newException "Exception" "No Request Params Found"))))
        (JR.set-field! f_id this (JR.send _hashMap jm_get_1 (JR.get-field f_ID (JR.get-field f_basicItemData this))))
        (JR.set-field! f_downloadItemId this (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_ID))))))
    (define/public (jm_isValid_0)
    (let ([_downloadable JR.null][_downloadItemsEntity JR.null][_vector JR.null])
      (let/ec jreturn
        (when (or (JR.null? (JR.get-field f_id this)) (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 (JR.get-field f_id this))))
            (begin
            (jreturn #f)))
        (JR.set-field! f_itemInterface this (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_getItem_1 (JR.get-field f_id this)))
        (when (JR.null? (JR.get-field f_itemInterface this))
            (begin
            (jreturn #f)))
        (set! _downloadable (Integer.jm_parseInt_1 (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0)))
        (if (not (= _downloadable 0))
            (begin
            (set! _downloadItemsEntity (JR.send (DownloadItemsEntityFactory.jm_getInstance_0) jm_getDownloadItemsEntityInstance_0))
            (set! _vector (JR.send _downloadItemsEntity jm_getForItem_2 (JR.get-field f_id this) (JR.get-field f_downloadItemId this)))
            (when (not (= (JR.send _vector jm_size_0) 1))
                (begin
                (jreturn #f)))
            (JR.set-field! f_downloadableItem this (JR.send _vector jm_get_1 0)))
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_downloadable JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (or (JR.null? (JR.get-field f_id this)) (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 (JR.get-field f_id this))))
            (begin
            (JR.send _stringBuffer jm_append_1 "Id is not valid.<br />")))
        (when (JR.null? (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_getItem_1 (JR.get-field f_id this)))
            (begin
            (JR.send _stringBuffer jm_append_1 "Item does not exist.<br />")))
        (set! _downloadable (Integer.jm_parseInt_1 (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0)))
        (if (not (= _downloadable 0))
            (begin
            (when (JR.null? (JR.get-field f_downloadableItem this))
                (begin
                (JR.send _stringBuffer jm_append_1 "DownloadableItem does not exist for item.<br />"))))
            (begin
            (JR.send _stringBuffer jm_append_1 "Item should not have DownloadableItem.<br />")))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (EditValidationView.jclassValue) EditValidationView%)
(JR.registerType "EditValidationView" EditValidationView%)

(JR.registerClass! EditValidationView% DownloadableInventoryItemView% #f)

(define (EditValidationView.jinit_1 this _transformInfoInterface)
  (DownloadableInventoryItemView.jinit_2 this _transformInfoInterface (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_getFormData_0))))
(define (EditValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain DownloadableInventoryItemView%)
  (define this (new EditValidationView% [jclass "EditValidationView"]))
  (EditValidationView.jinit_1 this _transformInfoInterface)
  this)



