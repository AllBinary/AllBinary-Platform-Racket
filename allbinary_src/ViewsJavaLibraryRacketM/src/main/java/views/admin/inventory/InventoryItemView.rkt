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
;; package views.admin.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../java/util/Set.rkt"
  "../../../org/allbinary/logic/communication/http/request/RequestMapInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItem.rkt" (BasicItem.jnew_1)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemView.rkt" (BasicItemView.jnew_2)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemView.rkt" (DownloadableItemView.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.rkt" (HttpFileUploadUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/http/request/HttpRequestUtil.rkt" (HttpRequestUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/http/request/MultipartRequestParams.rkt" (MultipartRequestParams.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/path/PathUtil.rkt" (PathUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/visual/media/MediaData.rkt" (MediaData.jm_get_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventoryUploadMediaUtil.rkt" (InventoryUploadMediaUtil.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/communication/http/request/RequestMapInterface.rkt"))

(define InventoryItemView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.InventoryItemView")
    (field [f_basicItemData JR.null])
    (field [f_request JR.null])
    (field [f_imageFileName JR.null])
    (field [f_mediaData JR.null])
    (field [f_itemInterface JR.null])
    (field [f_downloadableItemVector JR.null])
    (field [f_requestHashMap JR.null])
    (define/override (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (InventoryItemView.jstatic_TYPE_ID)))))
    (define/public (jm_getFormData_0)
    (let ([_imageFileItemObject JR.null][_fileItem JR.null][_pathData JR.null][_pathUtil JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (JR.send this jm_setRequestHashMap_1 (JR.send (MultipartRequestParams.jnew_1 (JR.get-field f_request this)) jm_toHashMap_0))
        (set! _imageFileItemObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (JR.get-field f_IMAGE (JR.get-field f_basicItemData this))))
        (when (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _imageFileItemObject)
            (begin
            (set! _fileItem _imageFileItemObject)
            (when (and (not (JR.null? _fileItem)) (> (JR.send _fileItem jm_getSize_0) 1))
                (begin
                (JR.set-field! f_imageFileName this (JR.send (HttpRequestUtil.jm_getInstance_0) jm_generateFileName_1 (JR.send _fileItem jm_getName_0)))
                (set! _pathData (AbPathData.jm_getInstance_0))
                (set! _pathUtil (PathUtil.jm_getInstance_0))
                (JR.set-field! f_mediaData this (MediaData.jm_get_1 (JR.send _pathData jm_getExtension_1 (JR.get-field f_imageFileName this))))
                (JR.set-field! f_imageFileName this (JR.send _pathUtil jm_getWithoutExtension_1 (JR.get-field f_imageFileName this)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "Uploaded File Data: ")
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_imageFileName this))
                    (JR.send _stringBuffer jm_append_1 " Extension: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_mediaData this) jm_getName_0))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "getFormData()")))))))
        (JR.set-field! f_itemInterface this (BasicItem.jnew_1 (JR.send this jm_getRequestHashMap_0))))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ([_vector JR.null][_downloadableItem JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _downloadableItem JR.null)
        (set! _size (JR.send (JR.get-field f_downloadableItemVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _downloadableItem (JR.send (JR.get-field f_downloadableItemVector this) jm_get_1 _index))
            (JR.send _vector jm_add_1 (DownloadableItemView.jnew_1 _downloadableItem)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_addDomNodeInterface_1 (BasicItemView.jnew_2 (JR.get-field f_itemInterface this) _vector)))))
    (define/public (jm_getItemInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_itemInterface this)))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))
    (define/public (jm_processImageFiles_0)
    (let ([_set JR.null][_fieldNameArray JR.null][_size JR.null][_fieldName JR.null][_storeFrontInterface JR.null][_inventoryUploadMediaUtil JR.null][_fileItem JR.null][_index JR.null])
      (let/ec jreturn
        (set! _set (JR.send (JR.send this jm_getRequestHashMap_0) jm_keySet_0))
        (set! _fieldNameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _fieldNameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _fieldName (vector-ref _fieldNameArray _index))
            (when (eq? (JR.compareTo _fieldName (JR.get-field f_IMAGE (JR.get-field f_basicItemData this))) 0)
                (begin
                (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
                (set! _inventoryUploadMediaUtil (InventoryUploadMediaUtil.jnew_2 _storeFrontInterface (JR.get-field f_itemInterface this)))
                (set! _fileItem (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (JR.get-field f_IMAGE (JR.get-field f_basicItemData this))))
                (JR.set-field! f_itemInterface this (JR.send _inventoryUploadMediaUtil jm_saveFiles_3 (JR.send _fileItem jm_get_0) (JR.get-field f_imageFileName this) (JR.get-field f_mediaData this))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_setRequestHashMap_1 _requestHashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_requestHashMap this _requestHashMap))))
    (define/public (jm_getRequestHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_requestHashMap this)))))))
(define (InventoryItemView.jclassValue) InventoryItemView%)
(JR.registerType "InventoryItemView" InventoryItemView%)

(JR.registerClass! InventoryItemView% HttpStoreComponentView% #f)

(define InventoryItemView.jcell_TYPE_ID 'jnone)
(define (InventoryItemView.jstatic_TYPE_ID)
  (JR.clinitChain HttpStoreComponentView%)
  (when (eq? InventoryItemView.jcell_TYPE_ID 'jnone) (set! InventoryItemView.jcell_TYPE_ID 10))
  InventoryItemView.jcell_TYPE_ID)
(define (InventoryItemView.jsetstatic_TYPE_ID value)
  (JR.clinitChain HttpStoreComponentView%) (set! InventoryItemView.jcell_TYPE_ID value))

(define (InventoryItemView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (InventoryItemView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new InventoryItemView% [jclass "InventoryItemView"]))
  (InventoryItemView.jinit_1 this _transformInfoInterface)
  this)

(define (InventoryItemView.jinit_2 this _transformInfoInterface _empty)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0)))))
(define (InventoryItemView.jnew_2 _transformInfoInterface _empty)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new InventoryItemView% [jclass "InventoryItemView"]))
  (InventoryItemView.jinit_2 this _transformInfoInterface _empty)
  this)



