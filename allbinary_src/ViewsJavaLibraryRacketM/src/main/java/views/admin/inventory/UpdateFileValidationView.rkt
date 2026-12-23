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
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./InventoryItemView.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/item/BasicItemValidation.rkt" (BasicItemValidation.jnew_1)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_ADMINCOMMAND)])
(lazy-require ["../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.rkt" (HttpFileUploadUtil.jm_log_1 HttpFileUploadUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../org/allbinary/logic/io/file/FileData.rkt" (FileData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./InventoryItemView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define UpdateFileValidationView%
  (class InventoryItemView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.UpdateFileValidationView")
    (define/public (jm_isValid_0)
    (let ([_command JR.null][_storeFrontInterface JR.null][_stringBuffer JR.null][_fullCategory JR.null][_categoryFile JR.null][_inventoryEntity JR.null][_anyType JR.null][_fileItem JR.null][_size JR.null][_fileName JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception in validation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _command (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (GLOBALS2.jstatic_ADMINCOMMAND)))
            (when (or (JR.null? _command) (not (= (JR.compareTo _command (UpdateFileValidationView.jstatic_UPDATEPRODUCT)) 0)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Invalid AdminCommand=" _command) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (when (eq? (JR.send (BasicItemValidation.jnew_1 (JR.get-field f_itemInterface this)) jm_isValid_0) #f)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BasicItem is not valid" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
            (JR.send _stringBuffer jm_append_1 (JR.send _storeFrontInterface jm_getCurrentHostNamePath_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0))
            (set! _fullCategory (JR.send _stringBuffer jm_toString_0))
            (set! _categoryFile (AbFile.jm_createAbFile_1 _fullCategory))
            (when (not (JR.send _categoryFile jm_isDirectory_0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Category Does Not Exist: " _fullCategory) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (set! _inventoryEntity (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
            (when (JR.null? (JR.send _inventoryEntity jm_getItem_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0)))
                (begin
                (jreturn #f)))
            (set! _anyType (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (JR.get-field f_IMAGE (JR.get-field f_basicItemData this))))
            (when (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _anyType)
                (begin
                (set! _fileItem _anyType)
                (set! _size (JR.send _fileItem jm_getSize_0))
                (set! _fileName (JR.send _fileItem jm_getName_0))
                (HttpFileUploadUtil.jm_log_1 _fileItem)
                (when (eq? (JR.send this jm_isValid_2 _fileName _size) #f)
                    (begin
                    (jreturn #f)))))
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
    (let ([_stringBuffer JR.null][_command JR.null][_storeFrontInterface JR.null][_fullCategory JR.null][_anyType JR.null][_fileItem JR.null][_size JR.null][_fileName JR.null][_fileItemFieldName JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _command (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (GLOBALS2.jstatic_ADMINCOMMAND)))
        (when (or (JR.null? _command) (not (= (JR.compareTo _command (UpdateFileValidationView.jstatic_UPDATEPRODUCT)) 0)))
            (begin
            (jreturn (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))))
        (JR.send _stringBuffer jm_append_1 (JR.send (BasicItemValidation.jnew_1 (JR.get-field f_itemInterface this)) jm_validationInfo_0))
        (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))
        (set! _fullCategory (JR.concat (JR.concat (JR.str (URLGLOBALS.jm_getWebappPath_0)) (JR.send _storeFrontInterface jm_getCurrentHostNamePath_0)) (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Category: " _fullCategory) this "validationInfo()")))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "MoneyException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Existing Item With MoneyException" this "validationInfo()")))))])
            (when (JR.null? (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_getItem_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Item does not exist.<br>"))))
        (set! _anyType (JR.send (JR.send this jm_getRequestHashMap_0) jm_get_1 (JR.get-field f_IMAGE (JR.get-field f_basicItemData this))))
        (when (JR.send (HttpFileUploadUtil.jm_getInstance_0) jm_isValid_1 _anyType)
            (begin
            (set! _fileItem _anyType)
            (set! _size (JR.send _fileItem jm_getSize_0))
            (set! _fileName (JR.send _fileItem jm_getName_0))
            (set! _fileItemFieldName (JR.send _fileItem jm_getFieldName_0))
            (JR.send this jm_validationInfo_4 _stringBuffer _fileName _fileItemFieldName _size)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_isValid_2 _fileName _size)
    (let ([_fileData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _fileData (FileData.jm_getInstance_0))
        (when (> _size (JR.get-field f_MINIMAGEFILESIZE _fileData))
            (begin
            (if (< _size (JR.get-field f_MAXIMAGEFILESIZE _fileData))
                (begin
                (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 _fileName (JR.get-field f_MINLEN _fileData) (JR.get-field f_MAXLEN _fileData)))
                    (begin
                    (jreturn #f))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "File Size To Large: ")
                    (JR.send _stringBuffer jm_appendlong_1 _size)
                    (JR.send _stringBuffer jm_append_1 ">")
                    (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXIMAGEFILESIZE _fileData))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
                (jreturn #f)))
            (JR.send this jm_processImageFiles_0)))
        (jreturn #t))))
    (define/public (jm_validationInfo_4 _stringBuffer _fileName _fileItemFieldName _size)
    (let ([_fileData JR.null])
      (let/ec jreturn
        (set! _fileData (FileData.jm_getInstance_0))
        (when (> _size (JR.get-field f_MINIMAGEFILESIZE _fileData))
            (begin
            (when (= (JR.compareTo _fileItemFieldName (JR.get-field f_IMAGE (JR.get-field f_basicItemData this))) 0)
                (begin
                (if (< _size (JR.get-field f_MAXIMAGEFILESIZE _fileData))
                    (begin
                    (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 _fileName (JR.get-field f_MINLEN _fileData) (JR.get-field f_MAXLEN _fileData)))
                        (begin
                        (JR.send _stringBuffer jm_append_1 "FileName must be >")
                        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MINLEN _fileData))
                        (JR.send _stringBuffer jm_append_1 "and <")
                        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXLEN _fileData))
                        (JR.send _stringBuffer jm_append_1 "<br />"))))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Image File Is Not The Right Size. ")
                    (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MINIMAGEFILESIZE _fileData))
                    (JR.send _stringBuffer jm_append_1 "< > ")
                    (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXIMAGEFILESIZE _fileData))
                    (JR.send _stringBuffer jm_append_1 "<br />"))))))))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (UpdateFileValidationView.jclassValue) UpdateFileValidationView%)
(JR.registerType "UpdateFileValidationView" UpdateFileValidationView%)

(JR.registerClass! UpdateFileValidationView% InventoryItemView% #f)

(define UpdateFileValidationView.jcell_UPDATEPRODUCT 'jnone)
(define (UpdateFileValidationView.jstatic_UPDATEPRODUCT)
  (JR.clinitChain InventoryItemView%)
  (when (eq? UpdateFileValidationView.jcell_UPDATEPRODUCT 'jnone) (set! UpdateFileValidationView.jcell_UPDATEPRODUCT (JR.get-field f_UPDATE (CommonStrings.jm_getInstance_0))))
  UpdateFileValidationView.jcell_UPDATEPRODUCT)
(define (UpdateFileValidationView.jsetstatic_UPDATEPRODUCT value)
  (JR.clinitChain InventoryItemView%) (set! UpdateFileValidationView.jcell_UPDATEPRODUCT value))

(define (UpdateFileValidationView.jinit_1 this _transformInfoInterface)
  (InventoryItemView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (UpdateFileValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain InventoryItemView%)
  (define this (new UpdateFileValidationView% [jclass "UpdateFileValidationView"]))
  (UpdateFileValidationView.jinit_1 this _transformInfoInterface)
  this)



