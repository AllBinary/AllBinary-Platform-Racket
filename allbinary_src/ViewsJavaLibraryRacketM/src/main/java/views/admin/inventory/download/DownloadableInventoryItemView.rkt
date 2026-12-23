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
  "../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../org/allbinary/logic/communication/http/request/RequestMapInterface.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemView.rkt" (BasicItemView.jnew_2)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemView.rkt" (DownloadableItemView.jnew_1)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/MultipartRequestParams.rkt" (MultipartRequestParams.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/zip/ZipFileUtil.rkt" (ZipFileUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/communication/http/request/RequestMapInterface.rkt"))

(define DownloadableInventoryItemView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.download.DownloadableInventoryItemView")
    (field [f_basicItemData JR.null])
    (field [f_request JR.null])
    (field [f_id JR.null])
    (field [f_itemInterface JR.null])
    (field [f_downloadableItem JR.null])
    (field [f_requestHashMap JR.null])
    (define/override (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (DownloadableInventoryItemView.jstatic_TYPE_ID)))))
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setRequestHashMap_1 (JR.send (MultipartRequestParams.jnew_1 (JR.get-field f_request this)) jm_toHashMap_0))
        (JR.set-field! f_id this (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (JR.get-field f_ID (JR.get-field f_basicItemData this)))))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (when (not (JR.null? (JR.get-field f_downloadableItem this)))
            (begin
            (JR.send _vector jm_add_1 (DownloadableItemView.jnew_1 (JR.get-field f_downloadableItem this)))))
        (JR.send this jm_addDomNodeInterface_1 (BasicItemView.jnew_2 (JR.get-field f_itemInterface this) _vector)))))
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
    (define/public (jm_processFile_1 _fileItem)
    (let ([_fileName JR.null][_fullPath JR.null][_itemResourceFile JR.null][_stringBuffer JR.null][_file JR.null][_byteArray JR.null])
      (let/ec jreturn
        (set! _fileName (JR.send _fileItem jm_getName_0))
        (set! _fullPath (JR.send this jm_getItemFilePath_0))
        (set! _itemResourceFile (AbFile.jm_createAbFile_1 _fullPath))
        (JR.send _itemResourceFile jm_mkdir_0)
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 _fullPath)
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "FileName: " _fileName) this "processFile()")
        (set! _file (AbFile.jm_createAbFile_1 (JR.send _stringBuffer jm_toString_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _file jm_getPath_0) this "processFiles()")
        (JR.send _file jm_createNewFile_0)
        (set! _byteArray (JR.send _fileItem jm_get_0))
        (JR.send (FileUtil.jm_getInstance_0) jm_write_2 (ByteArrayInputStream.jnew_1 _byteArray) _file))))
    (define/public (jm_unzip_1 _fileItem)
    (let ([_fileName JR.null][_fullPath JR.null][_stringBuffer JR.null][_file JR.null])
      (let/ec jreturn
        (set! _fileName (JR.send _fileItem jm_getName_0))
        (set! _fullPath (JR.send this jm_getItemFilePath_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 _fullPath)
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "FileName: " _fileName) this "unzip()")
        (set! _file (AbFile.jm_createAbFile_1 (JR.send _stringBuffer jm_toString_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _file jm_getPath_0) this "unzip()")
        (JR.send (ZipFileUtil.jm_getInstance_0) jm_unzip_3 _fullPath _file _fileName))))
    (define/public (jm_getItemFilePath_0)
    (let ([_storeFrontInterface JR.null][_filePathData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
        (set! _filePathData (FilePathData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _storeFrontInterface jm_getCurrentHostNamePath_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0))
        (JR.send _stringBuffer jm_appendchar_1 (JR.get-field f_SEPARATORCHAR _filePathData))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0))
        (JR.send _stringBuffer jm_appendchar_1 (JR.get-field f_SEPARATORCHAR _filePathData))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_downloadableItem this) jm_getId_0))
        (JR.send _stringBuffer jm_appendchar_1 (JR.get-field f_SEPARATORCHAR _filePathData))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_setRequestHashMap_1 _requestHashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_requestHashMap this _requestHashMap))))
    (define/public (jm_getRequestHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_requestHashMap this)))))
    (define/public (jm_getDownloadableItem_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_downloadableItem this)))))))
(define (DownloadableInventoryItemView.jclassValue) DownloadableInventoryItemView%)
(JR.registerType "DownloadableInventoryItemView" DownloadableInventoryItemView%)

(JR.registerClass! DownloadableInventoryItemView% HttpStoreComponentView% #f)

(define DownloadableInventoryItemView.jcell_TYPE_ID 'jnone)
(define (DownloadableInventoryItemView.jstatic_TYPE_ID)
  (JR.clinitChain HttpStoreComponentView%)
  (when (eq? DownloadableInventoryItemView.jcell_TYPE_ID 'jnone) (set! DownloadableInventoryItemView.jcell_TYPE_ID 11))
  DownloadableInventoryItemView.jcell_TYPE_ID)
(define (DownloadableInventoryItemView.jsetstatic_TYPE_ID value)
  (JR.clinitChain HttpStoreComponentView%) (set! DownloadableInventoryItemView.jcell_TYPE_ID value))

(define (DownloadableInventoryItemView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (DownloadableInventoryItemView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new DownloadableInventoryItemView% [jclass "DownloadableInventoryItemView"]))
  (DownloadableInventoryItemView.jinit_1 this _transformInfoInterface)
  this)

(define (DownloadableInventoryItemView.jinit_2 this _transformInfoInterface _empty)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0)))))
(define (DownloadableInventoryItemView.jnew_2 _transformInfoInterface _empty)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new DownloadableInventoryItemView% [jclass "DownloadableInventoryItemView"]))
  (DownloadableInventoryItemView.jinit_2 this _transformInfoInterface _empty)
  this)



