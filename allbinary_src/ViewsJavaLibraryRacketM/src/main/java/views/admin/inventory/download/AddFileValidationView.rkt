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
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Boolean.rkt"
  "./DownloadableInventoryItemView.rkt")
(lazy-require ["../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemValidation.rkt" (BasicItemValidation.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData.rkt" (DownloadItemData.jstatic_SIZE DownloadItemData.jstatic_FILE DownloadItemData.jstatic_LICENSE_FILE DownloadItemData.jstatic_EXTRA_FILES)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem.rkt" (DownloadableItem.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemValidation.rkt" (DownloadableItemValidation.jnew_1)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_ADMINCOMMAND)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.rkt" (HttpFileUploadUtil.jm_log_1 HttpFileUploadUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileData.rkt" (FileData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./DownloadableInventoryItemView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define AddFileValidationView%
  (class DownloadableInventoryItemView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.download.AddFileValidationView")
    (define/public (jm_isValid_0)
    (let ([_command JR.null][_inventoryEntity JR.null][_storeFrontInterface JR.null][_fullCategory JR.null][_categoryFile JR.null][_downloadableFileObject JR.null][_fileItem JR.null][_fileName JR.null][_size JR.null][_licenseFileObject JR.null][_extraFilesObject JR.null][_hashMap JR.null][_licenseObject JR.null][_fileObject JR.null][_downloadableItemValidation JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception in validation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _command (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (GLOBALS2.jstatic_ADMINCOMMAND)))
            (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _command) (and (not (= (JR.compareTo _command (AddFileValidationView.jstatic_ADDPRODUCT)) 0)) (not (= (JR.compareTo _command (AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE)) 0))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Invalid AdminCommand=" _command) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "MoneyException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 "Existing Item With MoneyException" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))))])
                (set! _inventoryEntity (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
                (JR.set-field! f_itemInterface this (JR.send _inventoryEntity jm_getItem_1 (JR.get-field f_id this))))
            (when (JR.null? (JR.get-field f_itemInterface this))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Item Does Not Exist" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (when (eq? (JR.send (BasicItemValidation.jnew_1 (JR.get-field f_itemInterface this)) jm_isValid_0) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BasicItem is not valid" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
            (set! _fullCategory (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (URLGLOBALS.jm_getWebappPath_0)) jm_append_1 (JR.send _storeFrontInterface jm_getCurrentHostNamePath_0)) jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0)) jm_toString_0))
            (set! _categoryFile (AbFile.jm_createAbFile_1 _fullCategory))
            (when (not (JR.send _categoryFile jm_isDirectory_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Category Does Not Exist: " _fullCategory) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (set! _downloadableFileObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (DownloadItemData.jstatic_FILE)))
            (if (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _downloadableFileObject)
                (begin
                (set! _fileItem _downloadableFileObject)
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (set! _size (JR.send _fileItem jm_getSize_0))
                (HttpFileUploadUtil.jm_log_1 _fileItem)
                (if (eq? (JR.send this jm_isValid_2 _fileName _size) #f)
                    (begin
                    (jreturn #f))
                    (begin
                    (JR.send this jm_processFile_1 _fileItem)
                    (JR.send (JR.send this jm_getRequestHashMap_0) jm_put_2 (DownloadItemData.jstatic_SIZE) (JR.str _size)))))
                (begin
                (JR.send (JR.send this jm_getRequestHashMap_0) jm_remove_1 (DownloadItemData.jstatic_FILE))))
            (set! _licenseFileObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (DownloadItemData.jstatic_LICENSE_FILE)))
            (if (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _licenseFileObject)
                (begin
                (set! _fileItem _licenseFileObject)
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (set! _size (JR.send _fileItem jm_getSize_0))
                (HttpFileUploadUtil.jm_log_1 _fileItem)
                (if (eq? (JR.send this jm_isValid_2 _fileName _size) #f)
                    (begin
                    (void))
                    (begin
                    (JR.send this jm_processFile_1 _fileItem))))
                (begin
                (JR.send (JR.send this jm_getRequestHashMap_0) jm_remove_1 (DownloadItemData.jstatic_LICENSE_FILE))))
            (set! _extraFilesObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (DownloadItemData.jstatic_EXTRA_FILES)))
            (if (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _extraFilesObject)
                (begin
                (set! _fileItem _extraFilesObject)
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (set! _size (JR.send _fileItem jm_getSize_0))
                (HttpFileUploadUtil.jm_log_1 _fileItem)
                (if (eq? (JR.send this jm_isValid_2 _fileName _size) #f)
                    (begin
                    (void))
                    (begin
                    (JR.send this jm_processFile_1 _fileItem)
                    (JR.send this jm_unzip_1 _fileItem))))
                (begin
                (JR.send (JR.send this jm_getRequestHashMap_0) jm_remove_1 (DownloadItemData.jstatic_EXTRA_FILES))))
            (set! _hashMap (JR.send this jm_getRequestHashMap_0))
            (JR.send _hashMap jm_put_2 (JR.get-field f_ID (JR.get-field f_basicItemData this)) (JR.send (JR.get-field f_itemInterface this) jm_getId_0))
            (set! _licenseObject (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_LICENSE_FILE)))
            (if (not (JR.null? _licenseObject))
                (begin
                (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_LICENSE_FILE) (JR.send _licenseObject jm_getName_0)))
                (begin
                (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_LICENSE_FILE) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (set! _fileObject (JR.send _hashMap jm_get_1 (DownloadItemData.jstatic_FILE)))
            (if (not (JR.null? _fileObject))
                (begin
                (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_FILE) (JR.send _fileObject jm_getName_0)))
                (begin
                (JR.send _hashMap jm_put_2 (DownloadItemData.jstatic_FILE) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (JR.set-field! f_downloadableItem this (DownloadableItem.jnew_1 _hashMap))
            (set! _downloadableItemValidation (DownloadableItemValidation.jnew_1 (JR.get-field f_downloadableItem this)))
            (when (eq? (JR.send _downloadableItemValidation jm_isValid_0) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "DownloadableItem is not valid" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (jreturn #t)))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_command JR.null][_ITEM_NOT_FOUND JR.null][_basicItemValidation JR.null][_storeFrontInterface JR.null][_fullCategory JR.null][_categoryFile JR.null][_downloadableFileObject JR.null][_fileItem JR.null][_fileName JR.null][_size JR.null][_licenseFileObject JR.null][_extraFilesObject JR.null][_downloadableItemValidation JR.null][_log JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _command (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (GLOBALS2.jstatic_ADMINCOMMAND)))
            (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _command) (and (not (= (JR.compareTo _command (AddFileValidationView.jstatic_ADDPRODUCT)) 0)) (not (= (JR.compareTo _command (AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE)) 0))))
                (begin
                (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (when (JR.null? (JR.get-field f_itemInterface this))
                (begin
                (set! _ITEM_NOT_FOUND "Item Does Not Exist")
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 _ITEM_NOT_FOUND this "validationInfo()")))
                (jreturn _ITEM_NOT_FOUND)))
            (set! _basicItemValidation (BasicItemValidation.jnew_1 (JR.get-field f_itemInterface this)))
            (when (eq? (JR.send _basicItemValidation jm_isValid_0) #f)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send _basicItemValidation jm_validationInfo_0))
                (JR.send _stringBuffer jm_append_1 "<br/>")))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
            (set! _fullCategory (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (URLGLOBALS.jm_getWebappPath_0)) jm_append_1 (JR.send _storeFrontInterface jm_getCurrentHostNamePath_0)) jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0)) jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Category: " _fullCategory) this "validationInfo()")))
            (set! _categoryFile (AbFile.jm_createAbFile_1 _fullCategory))
            (when (not (JR.send _categoryFile jm_isDirectory_0))
                (begin
                (JR.send _stringBuffer jm_append_1 "Category ")
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0))
                (JR.send _stringBuffer jm_append_1 " does not exist.")
                (JR.send _stringBuffer jm_append_1 "<br />")))
            (set! _downloadableFileObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (DownloadItemData.jstatic_FILE)))
            (if (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _downloadableFileObject)
                (begin
                (set! _fileItem _downloadableFileObject)
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (set! _size (JR.send _fileItem jm_getSize_0))
                (JR.send this jm_validationInfo_3 _stringBuffer _fileName _size))
                (begin
                (JR.send _stringBuffer jm_append_1 "Download File Missing")
                (JR.send _stringBuffer jm_append_1 "<br/>")))
            (set! _licenseFileObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (DownloadItemData.jstatic_LICENSE_FILE)))
            (if (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _licenseFileObject)
                (begin
                (set! _fileItem _licenseFileObject)
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (set! _size (JR.send _fileItem jm_getSize_0))
                (JR.send this jm_validationInfo_3 _stringBuffer _fileName _size))
                (begin
                (void)))
            (set! _extraFilesObject (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (DownloadItemData.jstatic_EXTRA_FILES)))
            (if (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _extraFilesObject)
                (begin
                (set! _fileItem _extraFilesObject)
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (set! _size (JR.send _fileItem jm_getSize_0))
                (JR.send this jm_validationInfo_3 _stringBuffer _fileName _size))
                (begin
                (void)))
            (when (not (JR.null? (JR.get-field f_downloadableItem this)))
                (begin
                (set! _downloadableItemValidation (DownloadableItemValidation.jnew_1 (JR.get-field f_downloadableItem this)))
                (when (eq? (JR.send _downloadableItemValidation jm_isValid_0) #f)
                    (begin
                    (set! _log (JR.send _downloadableItemValidation jm_validationInfo_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 _log this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (JR.send _stringBuffer jm_append_1 _log)
                    (JR.send _stringBuffer jm_append_1 "<br/>")))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_isValid_2 _fileName _size)
    (let ([_fileData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _fileData (FileData.jm_getInstance_0))
        (if (> _size (JR.get-field f_MINDOWNLOADABLEFILESIZE _fileData))
            (begin
            (if (< _size (JR.get-field f_MAXDOWNLOADABLEFILESIZE _fileData))
                (begin
                (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 _fileName (JR.get-field f_MINLEN _fileData) (JR.get-field f_MAXLEN _fileData)))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "File name is not valid: ")
                        (JR.send _stringBuffer jm_append_1 _fileName)
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                    (jreturn #f))
                    (begin
                    (void))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "File Size To Large: ")
                    (JR.send _stringBuffer jm_appendlong_1 _size)
                    (JR.send _stringBuffer jm_append_1 ">")
                    (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXDOWNLOADABLEFILESIZE _fileData))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "File Size To Small: ")
                (JR.send _stringBuffer jm_appendlong_1 _size)
                (JR.send _stringBuffer jm_append_1 ">")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MINDOWNLOADABLEFILESIZE _fileData))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_validationInfo_3 _stringBuffer _fileName _size)
    (let ([_fileData JR.null])
      (let/ec jreturn
        (set! _fileData (FileData.jm_getInstance_0))
        (when (> _size (JR.get-field f_MINDOWNLOADABLEFILESIZE _fileData))
            (begin
            (if (< _size (JR.get-field f_MAXDOWNLOADABLEFILESIZE _fileData))
                (begin
                (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 _fileName (JR.get-field f_MINLEN _fileData) (JR.get-field f_MAXLEN _fileData)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "File Name must be more than ")
                    (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MINLEN _fileData))
                    (JR.send _stringBuffer jm_append_1 " and less than ")
                    (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXLEN _fileData))
                    (JR.send _stringBuffer jm_append_1 " characters in length: ")
                    (JR.send _stringBuffer jm_append_1 _fileName)
                    (JR.send _stringBuffer jm_append_1 "<br/>"))
                    (begin
                    (void))))
                (begin
                (JR.send _stringBuffer jm_append_1 "File Is Not The Right Size. ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MINDOWNLOADABLEFILESIZE _fileData))
                (JR.send _stringBuffer jm_append_1 "< >")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXDOWNLOADABLEFILESIZE _fileData))
                (JR.send _stringBuffer jm_append_1 "<br/>"))))))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (AddFileValidationView.jclassValue) AddFileValidationView%)
(JR.registerType "AddFileValidationView" AddFileValidationView%)

(JR.registerClass! AddFileValidationView% DownloadableInventoryItemView% #f)

(define AddFileValidationView.jcell_ADDPRODUCT 'jnone)
(define (AddFileValidationView.jstatic_ADDPRODUCT)
  (when (eq? AddFileValidationView.jcell_ADDPRODUCT 'jnone) (set! AddFileValidationView.jcell_ADDPRODUCT "Finish"))
  AddFileValidationView.jcell_ADDPRODUCT)
(define (AddFileValidationView.jsetstatic_ADDPRODUCT value)
  (JR.clinitChain DownloadableInventoryItemView%) (set! AddFileValidationView.jcell_ADDPRODUCT value))

(define AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE 'jnone)
(define (AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE)
  (when (eq? AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE 'jnone) (set! AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE "Add Another"))
  AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE)
(define (AddFileValidationView.jsetstatic_ADDANOTHERDOWNLOADABLE value)
  (JR.clinitChain DownloadableInventoryItemView%) (set! AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE value))

(define (AddFileValidationView.jinit_1 this _transformInfoInterface)
  (DownloadableInventoryItemView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (AddFileValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain DownloadableInventoryItemView%)
  (define this (new AddFileValidationView% [jclass "AddFileValidationView"]))
  (AddFileValidationView.jinit_1 this _transformInfoInterface)
  this)



