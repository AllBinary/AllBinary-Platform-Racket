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
;; package org.allbinary.business.context.modules.storefront

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/Calendar.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/Long.rkt"
  "../../../../../../java/lang/Boolean.rkt"
  "./StoreFrontInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/context/configuration/ContextConfiguration.rkt" (ContextConfiguration.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/context/configuration/ContextConfigurationDomDocumentMapping.rkt" (ContextConfigurationDomDocumentMapping.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/business/context/configuration/ContextConfigurationInterfaceFactory.rkt" (ContextConfigurationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_MAINEMAIL)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getTestHtmlPath_0 URLGLOBALS.jm_isTestingMode_0 URLGLOBALS.jm_getMainPath_0 URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathUtil.rkt" (AbPathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/SpecialCharacterUtil.rkt" (SpecialCharacterUtil.jm_getHashMap_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/string/tokens/Tokenizer.rkt" (Tokenizer.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/apache/commons/lang3/StringEscapeUtils.rkt" (StringEscapeUtils.jm_escapeHtml3_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontInterface.rkt"))

(define StoreFront%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.StoreFront")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_directory JR.null])
    (field [f_stringUtil JR.null])
    (field [f_abPathUtil JR.null])
    (field [f_name JR.null])
    (field [f_basketName JR.null])
    (field [f_homeHostName JR.null])
    (field [f_homeHostNamePath JR.null])
    (field [f_hostName JR.null])
    (field [f_hostNamePath JR.null])
    (field [f_testHomeHostName JR.null])
    (field [f_testHomeHostNamePath JR.null])
    (field [f_testHostName JR.null])
    (field [f_testHostNamePath JR.null])
    (field [f_imagePath JR.null])
    (field [f_staticPath JR.null])
    (field [f_categoryPath JR.null])
    (field [f_inventoryControl JR.null])
    (field [f_contextConfigurationInterface JR.null])
    (field [f_subStores JR.null])
    (field [f_tagLocation JR.null])
    (field [f_packageLocation JR.null])
    (field [f_ftp JR.null])
    (field [f_ftpPath JR.null])
    (field [f_ftpUserName JR.null])
    (field [f_ftpPassword JR.null])
    (field [f_testFtp JR.null])
    (field [f_testFtpPath JR.null])
    (field [f_testFtpUserName JR.null])
    (field [f_testFtpPassword JR.null])
    (field [f_timeCreated JR.null])
    (field [f_lastModified JR.null])
    (field [f_MINCHAR 0])
    (field [f_MINSTORENAMELENGTH 0])
    (field [f_MAXCHAR 0])
    (field [f_EMPTY_STRING JR.null])
    (field [f_ONE_EMPTY_STRING_ARRAY JR.null])
    (define/public (jm_isColumn_1 _columnName)
    (let ()
      (let/ec jreturn
        (if (or (= (JR.compareTo _columnName (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) 0) (= (JR.compareTo _columnName (UserData.jstatic_MAINEMAIL)) 0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_createPath_2 _key _hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.send this jm_create_3 (JR.get-field f_EMPTY_STRING this) _key _hashMap) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_createPath_3 _append _key _hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jnew_2 (JR.send this jm_create_3 _append _key _hashMap) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_get_2 _key _hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_create_3 (JR.get-field f_EMPTY_STRING this) _key _hashMap)))))
    (define/public (jm_create_3 _append _key _hashMap)
    (let ([_path JR.null])
      (let/ec jreturn
        (set! _path (JR.send _hashMap jm_get_1 _key))
        (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _path)
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING this)))
            (begin
            (if (JR.send this jm_isColumn_1 _path)
                (begin
                (jreturn (JR.concat (JR.str (JR.send _hashMap jm_get_1 _path)) _append)))
                (begin
                (jreturn _path))))))))
    (define/public (jm_getFormData_1 _storeHashMap)
    (let ([_storeFrontData JR.null])
      (let/ec jreturn
        (set! _storeFrontData (StoreFrontData.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _storeHashMap jm_get_1 (JR.get-field f_NAME _storeFrontData)))
        (JR.set-field! f_basketName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_NAME _storeFrontData)))
        (JR.set-field! f_homeHostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_HOMEHOSTNAME _storeFrontData)))
        (JR.set-field! f_homeHostNamePath this (JR.send this jm_createPath_2 (JR.get-field f_HOMEHOSTNAMEPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_hostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_HOSTNAME _storeFrontData)))
        (JR.set-field! f_hostNamePath this (JR.send this jm_createPath_2 (JR.get-field f_HOSTNAMEPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_testHomeHostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTHOMEHOSTNAME _storeFrontData)))
        (JR.set-field! f_testHomeHostNamePath this (JR.send this jm_createPath_2 (JR.get-field f_TESTHOMEHOSTNAMEPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_testHostName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTHOSTNAME _storeFrontData)))
        (JR.set-field! f_testHostNamePath this (JR.send this jm_createPath_2 (JR.get-field f_TESTHOSTNAMEPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_imagePath this (JR.send this jm_createPath_3 (StoreFront.jstatic_RESOURCES) (JR.get-field f_IMAGEPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_staticPath this (JR.send this jm_createPath_3 (JR.concat " Products" (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))) (JR.get-field f_STATICPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_categoryPath this (JR.send this jm_createPath_3 (StoreFront.jstatic_RESOURCES) (JR.get-field f_CATEGORYPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_inventoryControl this (JR.send _storeHashMap jm_get_1 (JR.get-field f_INVENTORYCONTROL _storeFrontData)))
        (JR.set-field! f_subStores this (JR.send _storeHashMap jm_get_1 (JR.get-field f_SUBSTORES _storeFrontData)))
        (JR.set-field! f_tagLocation this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TAGLOCATION _storeFrontData)))
        (JR.set-field! f_packageLocation this (JR.send _storeHashMap jm_get_1 (JR.get-field f_PACKAGELOCATION _storeFrontData)))
        (JR.set-field! f_ftp this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTP _storeFrontData)))
        (JR.set-field! f_ftpPath this (JR.send this jm_createPath_2 (JR.get-field f_FTPPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_ftpUserName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTPUSERNAME _storeFrontData)))
        (JR.set-field! f_ftpPassword this (JR.send _storeHashMap jm_get_1 (JR.get-field f_FTPPASSWORD _storeFrontData)))
        (JR.set-field! f_testFtp this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTP _storeFrontData)))
        (JR.set-field! f_testFtpPath this (JR.send this jm_createPath_2 (JR.get-field f_TESTFTPPATH _storeFrontData) _storeHashMap))
        (JR.set-field! f_testFtpUserName this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTPUSERNAME _storeFrontData)))
        (JR.set-field! f_testFtpPassword this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TESTFTPPASSWORD _storeFrontData)))
        (JR.set-field! f_timeCreated this (JR.send _storeHashMap jm_get_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))))
        (JR.set-field! f_lastModified this (JR.send _storeHashMap jm_get_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))))))
    (define/public (jm_isNameValid_0)
    (let ([_isEscapedCharactersContained JR.null][_storeNameEscaped JR.null][_stringValidationUtil JR.null][_isSpacesContained JR.null][_hashMap JR.null])
      (let/ec jreturn
        (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isValidRequired_3 (JR.get-field f_name this) (JR.get-field f_MINSTORENAMELENGTH this) (JR.get-field f_MAXCHAR this)))
            (begin
            (jreturn #f))
            (begin
            (set! _isEscapedCharactersContained #f)
            (set! _storeNameEscaped (StringEscapeUtils.jm_escapeHtml3_1 (JR.get-field f_name this)))
            (when (not (= (JR.compareTo (JR.get-field f_name this) _storeNameEscaped) 0))
                (begin
                (set! _isEscapedCharactersContained #t)))
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (set! _isSpacesContained #f)
            (when (JR.send _stringValidationUtil jm_containsSpaces_1 (JR.get-field f_name this))
                (begin
                (set! _isSpacesContained #t)))
            (when (or _isSpacesContained _isEscapedCharactersContained)
                (begin
                (set! _hashMap (SpecialCharacterUtil.jm_getHashMap_0))
                (JR.send _hashMap jm_put_2 (vector (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) (JR.get-field f_ONE_EMPTY_STRING_ARRAY this))
                (JR.set-field! f_name this (JR.send (Replace.jnew_1 _hashMap) jm_all_1 (JR.get-field f_name this)))))))
        (jreturn #t))))
    (define/public (jm_isValid_0)
    (let ([_valid JR.null][_stringValidationUtil JR.null])
      (let/ec jreturn
        (set! _valid #t)
        (set! _valid (JR.send this jm_isNameValid_0))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_basketName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_homeHostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_homeHostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_hostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_hostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testHomeHostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_testHomeHostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testHostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_testHostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_imagePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_staticPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_categoryPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_inventoryControl this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_subStores this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_tagLocation this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_packageLocation this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_ftp this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_ftpPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_ftpUserName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_ftpPassword this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testFtp this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_testFtpPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testFtpUserName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testFtpPassword this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _valid #f)))
        (if (eq? _valid #t)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_nameValidationInfo_0)
    (let ([_stringValidationUtil JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_name this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Name is invalid. Must be < ")
            (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXCHAR this))
            (JR.send _stringBuffer jm_append_1 " and > 0 characters.<br>")
            (jreturn (JR.send _stringBuffer jm_toString_0))))
        (jreturn (JR.get-field f_EMPTY_STRING this)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringValidationUtil JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_nameValidationInfo_0))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_basketName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Basket name is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXCHAR this))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters.<br>")))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_homeHostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Home host name is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXCHAR this))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters.<br>")))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_homeHostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Home host name path is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXCHAR this))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters.<br>")))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_hostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Host name is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXCHAR this))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters.<br>")))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_hostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 "Host name path is invalid. Must be < ")
                (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_MAXCHAR this))
                (JR.send _stringBuffer jm_append_1 " and > 0 characters.<br>")))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testHomeHostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test home host name is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_testHomeHostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test home host name path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testHostName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test host name is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_testHostNamePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test host name path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_imagePath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Image path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_staticPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Static path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.send (JR.get-field f_categoryPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Category path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_inventoryControl this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Inventory control is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_subStores this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Sub stores is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_tagLocation this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Tag location is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidRequired_3 (JR.get-field f_packageLocation this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Package location is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_ftp this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Ftp is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_ftpPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Ftp path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_ftpUserName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Ftp username is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_ftpPassword this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Ftp password is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testFtp this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test ftp is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.send (JR.get-field f_testFtpPath this) jm_toString_0) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test ftp Path is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testFtpUserName this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test ftp username is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (when (not (JR.send _stringValidationUtil jm_isValidNotRequired_3 (JR.get-field f_testFtpPassword this) (JR.get-field f_MINCHAR this) (JR.get-field f_MAXCHAR this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Test ftp password is invalid. Must be < " (JR.str (JR.get-field f_MAXCHAR this))) " and > 0 characters.<br>"))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_getTestHtmlPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.str (URLGLOBALS.jm_getTestHtmlPath_0)) (JR.send this jm_getCurrentHostNamePath_0))))))
    (define/public (jm_getCurrentHostName_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location (JR.get-field f_EMPTY_STRING this))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHostName_0)))
            (begin
            (set! _location (JR.send this jm_getHostName_0))))
        (jreturn _location))))
    (define/public (jm_getCurrentHostNamePath_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location (JR.get-field f_EMPTY_STRING this))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHostNamePath_0)))
            (begin
            (set! _location (JR.send this jm_getHostNamePath_0))))
        (jreturn _location))))
    (define/public (jm_getCurrentHomeHostName_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location (JR.get-field f_EMPTY_STRING this))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHomeHostName_0)))
            (begin
            (set! _location (JR.send this jm_getHomeHostName_0))))
        (jreturn _location))))
    (define/public (jm_getCurrentHomeHostNamePath_0)
    (let ([_location JR.null])
      (let/ec jreturn
        (set! _location (JR.get-field f_EMPTY_STRING this))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (begin
            (set! _location (JR.send this jm_getTestHomeHostNamePath_0)))
            (begin
            (set! _location (JR.send this jm_getHomeHostNamePath_0))))
        (jreturn _location))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getBasketName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basketName this)))))
    (define/public (jm_getHomeHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_homeHostName this)))))
    (define/public (jm_getHomeHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_homeHostNamePath this) jm_toString_0)))))
    (define/public (jm_getHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hostName this)))))
    (define/public (jm_getHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hostNamePath this) jm_toString_0)))))
    (define/public (jm_getTestHomeHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testHomeHostName this)))))
    (define/public (jm_getTestHomeHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_testHomeHostNamePath this) jm_toString_0)))))
    (define/public (jm_getTestHostName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testHostName this)))))
    (define/public (jm_getTestHostNamePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_testHostNamePath this) jm_toString_0)))))
    (define/public (jm_getStaticPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_staticPath this) jm_toString_0)))))
    (define/public (jm_getCategoryPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_categoryPath this) jm_toString_0)))))
    (define/public (jm_getInventoryControl_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inventoryControl this)))))
    (define/public (jm_getSubStores_0)
    (let ([_tokenizer JR.null][_subStoreVector JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _tokenizer (Tokenizer.jnew_1 (JR.get-field f_SEMICOLON (CommonSeps.jm_getInstance_0))))
            (set! _subStoreVector (JR.send _tokenizer jm_getTokensFromString_2 (JR.get-field f_subStores this) (BasicArrayListD.jnew_0)))
            (jreturn _subStoreVector)))))
    (define/public (jm_getTagLocation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tagLocation this)))))
    (define/public (jm_getPackageLocation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_packageLocation this)))))
    (define/public (jm_getFtp_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftp this)))))
    (define/public (jm_getFtpUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpUserName this)))))
    (define/public (jm_getFtpPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpPassword this)))))
    (define/public (jm_getTestFtp_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtp this)))))
    (define/public (jm_getTestFtpUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtpUserName this)))))
    (define/public (jm_getTestFtpPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_testFtpPassword this)))))
    (define/public (jm_getFtpPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_ftpPath this) jm_toString_0)))))
    (define/public (jm_getTestFtpPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_testFtpPath this) jm_toString_0)))))
    (define/public (jm_getTimeCreated_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeCreated this)))))
    (define/public (jm_getLastModified_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastModified this)))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setBasketName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basketName this _value))))
    (define/public (jm_setHomeHostName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_homeHostName this _value))))
    (define/public (jm_setHomeHostNamePath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_homeHostNamePath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setHostName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hostName this _value))))
    (define/public (jm_setHostNamePath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hostNamePath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setTestHomeHostName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testHomeHostName this _value))))
    (define/public (jm_setTestHomeHostNamePath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testHomeHostNamePath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setTestHostName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testHostName this _value))))
    (define/public (jm_setTestHostNamePath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testHostNamePath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setImagePath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imagePath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setStaticPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_staticPath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setCategoryPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setSubStores_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_subStores this _value))))
    (define/public (jm_setTagLocation_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tagLocation this _value))))
    (define/public (jm_setPackageLocation_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_packageLocation this _value))))
    (define/public (jm_setInventoryControl_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inventoryControl this _value))))
    (define/public (jm_getPackageLocation_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_packageLocation this _value))))
    (define/public (jm_setFtp_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftp this _value))))
    (define/public (jm_setFtpUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpUserName this _value))))
    (define/public (jm_setFtpPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpPassword this _value))))
    (define/public (jm_setTestFtp_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testFtp this _value))))
    (define/public (jm_setTestFtpUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testFtpUserName this _value))))
    (define/public (jm_setTestFtpPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testFtpPassword this _value))))
    (define/public (jm_setTimeCreated_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeCreated this _value))))
    (define/public (jm_setLastModified_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastModified this _value))))
    (define/public (jm_setFtpPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpPath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_setTestFtpPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testFtpPath this (AbPath.jnew_2 _value (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_createDirectories_0)
    (let ([_storeAbPath JR.null])
      (let/ec jreturn
        (set! _storeAbPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.str (JR.send this jm_getCurrentHomeHostNamePath_0))) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (when (not (JR.send (JR.get-field f_directory this) jm_create_1 _storeAbPath))
            (begin
            (jreturn #f)))
        (when (not (JR.send (JR.get-field f_directory this) jm_create_1 (AbPath.jnew_2 (JR.concat (JR.str _storeAbPath) (JR.send this jm_getCategoryPath_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (begin
            (jreturn #f)))
        (when (not (JR.send (JR.get-field f_directory this) jm_create_1 (AbPath.jnew_2 (JR.concat (JR.str _storeAbPath) (JR.send this jm_getStaticPath_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_install_2 _current _total)
    (let ([_stringBuffer JR.null][_viewPath JR.null][_fromDirectoryAbPath JR.null][_fromSpecialDirectoryAbPath JR.null][_toDirectoryAbPath JR.null][_viewTotal JR.null][_installTotal JR.null][_file JR.null][_halfViewTotal JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "install()" _e)))
            (raise _e)))])
            (when (not (JR.send this jm_createDirectories_0))
                (begin
                (raise (JR.newException "Exception" "Unable to create store directories"))))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
            (set! _viewPath (JR.send _stringBuffer jm_toString_0))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 _viewPath)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INSTALLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
            (set! _fromDirectoryAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 _viewPath)
            (JR.send _stringBuffer jm_append_1 "special")
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
            (set! _fromSpecialDirectoryAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 _viewPath)
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getName_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
            (set! _toDirectoryAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (when (= _current 0)
                (begin
                (when (not (JR.send (JR.get-field f_directory this) jm_create_1 _toDirectoryAbPath))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "Unable to create store view directory: " (JR.send _toDirectoryAbPath jm_toString_0))))))))
            (set! _viewTotal (JR.idiv (JR.i32 (* _total 85)) 100))
            (set! _installTotal (JR.idiv (JR.i32 (* _total 93)) 100))
            (if (< _current _viewTotal)
                (begin
                (set! _file (AbFile.jm_createAbFileFromAbPath_1 _fromSpecialDirectoryAbPath))
                (if (JR.send _file jm_isDirectory_0)
                    (begin
                    (set! _halfViewTotal (JR.idiv _viewTotal 2))
                    (if (< _current _halfViewTotal)
                        (begin
                        (JR.send this jm_installViews_4 _fromSpecialDirectoryAbPath _toDirectoryAbPath _current _halfViewTotal))
                        (when (< _current _viewTotal)
                        (begin
                        (JR.send this jm_installViews_4 _fromDirectoryAbPath _toDirectoryAbPath (JR.i32 (- _current _halfViewTotal)) (JR.i32 (- _viewTotal _halfViewTotal)))))))
                    (begin
                    (JR.send this jm_installViews_4 _fromDirectoryAbPath _toDirectoryAbPath _current _viewTotal))))
                (if (< _current _installTotal)
                (begin
                (JR.send this jm_installResources_3 _fromDirectoryAbPath (JR.i32 (- _current _viewTotal)) (JR.i32 (- _installTotal _viewTotal))))
                (begin
                (JR.send this jm_installMedia_3 _fromDirectoryAbPath (JR.i32 (- _current _installTotal)) (JR.i32 (- _total _installTotal))))))))))
    (define/public (jm_installViews_4 _fromDirectoryAbPath _toDirectoryAbPath _current _total)
    (let ()
      (let/ec jreturn
        (JR.send (FileUtil.jm_getInstance_0) jm_copyDirectoryPortion_6 _fromDirectoryAbPath _toDirectoryAbPath #t #f _current _total))))
    (define/public (jm_installResources_3 _fromDirectoryAbPath _current _total)
    (let ([_stringBuffer JR.null][_installCategoryAbPath JR.null][_categoryAbPath JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _fromDirectoryAbPath jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "Resources")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (set! _installCategoryAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getCurrentHomeHostNamePath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getCategoryPath_0))
        (set! _categoryAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send (FileUtil.jm_getInstance_0) jm_copyDirectoryPortion_6 _installCategoryAbPath _categoryAbPath #t #f _current _total))))
    (define/public (jm_installMedia_3 _fromDirectoryAbPath _current _total)
    (let ([_stringBuffer JR.null][_viewStoreImagesDirectoryAbPath JR.null][_storeAbPath JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _fromDirectoryAbPath jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TEMPLATEPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "images")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (set! _viewStoreImagesDirectoryAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _storeAbPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.str (JR.send this jm_getCurrentHomeHostNamePath_0))) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send (FileUtil.jm_getInstance_0) jm_copyDirectoryPortion_6 _viewStoreImagesDirectoryAbPath _storeAbPath #t #f _current _total))))
    (define/public (jm_toVector_0)
    (let ([_dataVector JR.null][_contextConfigurationDomDocumentMapping JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _dataVector (BasicArrayListD.jnew_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_name this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_homeHostName this))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_homeHostNamePath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_hostName this))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_hostNamePath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_testHomeHostName this))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_testHomeHostNamePath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_testHostName this))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_testHostNamePath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_imagePath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_staticPath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_categoryPath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_inventoryControl this))
        (set! _contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.jnew_1 (JR.send this jm_getContextConfigurationInterface_0)))
        (JR.send _dataVector jm_add_1 (JR.send _contextConfigurationDomDocumentMapping jm_toDomDocumentString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_subStores this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_tagLocation this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_packageLocation this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_ftp this))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_ftpPath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_ftpUserName this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_ftpPassword this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_testFtp this))
        (JR.send _dataVector jm_add_1 (JR.send (JR.get-field f_testFtpPath this) jm_toString_0))
        (JR.send _dataVector jm_add_1 (JR.get-field f_testFtpUserName this))
        (JR.send _dataVector jm_add_1 (JR.get-field f_testFtpPassword this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _dataVector jm_add_1 _time)
        (JR.send _dataVector jm_add_1 _time)
        (jreturn _dataVector))))
    (define/public (jm_toHashMap_0)
    (let ([_storeFrontData JR.null][_dataHashMap JR.null][_contextConfigurationDomDocumentMapping JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _storeFrontData (StoreFrontData.jm_getInstance_0))
        (set! _dataHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_NAME _storeFrontData) (JR.get-field f_name this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_HOMEHOSTNAME _storeFrontData) (JR.get-field f_homeHostName this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_HOMEHOSTNAMEPATH _storeFrontData) (JR.send (JR.get-field f_homeHostNamePath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_HOSTNAME _storeFrontData) (JR.get-field f_hostName this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_HOSTNAMEPATH _storeFrontData) (JR.send (JR.get-field f_hostNamePath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTHOMEHOSTNAME _storeFrontData) (JR.get-field f_testHomeHostName this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTHOMEHOSTNAMEPATH _storeFrontData) (JR.send (JR.get-field f_testHomeHostNamePath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTHOSTNAME _storeFrontData) (JR.get-field f_testHostName this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTHOSTNAMEPATH _storeFrontData) (JR.send (JR.get-field f_testHostNamePath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_IMAGEPATH _storeFrontData) (JR.send (JR.get-field f_imagePath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_STATICPATH _storeFrontData) (JR.send (JR.get-field f_staticPath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_CATEGORYPATH _storeFrontData) (JR.send (JR.get-field f_categoryPath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_INVENTORYCONTROL _storeFrontData) (JR.get-field f_inventoryControl this))
        (set! _contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.jnew_1 (JR.send this jm_getContextConfigurationInterface_0)))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_CONFIGURATION _storeFrontData) (JR.send _contextConfigurationDomDocumentMapping jm_toDomDocumentString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_SUBSTORES _storeFrontData) (JR.get-field f_subStores this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TAGLOCATION _storeFrontData) (JR.get-field f_tagLocation this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_PACKAGELOCATION _storeFrontData) (JR.get-field f_packageLocation this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_FTP _storeFrontData) (JR.get-field f_ftp this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_FTPPATH _storeFrontData) (JR.send (JR.get-field f_ftpPath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_FTPUSERNAME _storeFrontData) (JR.get-field f_ftpUserName this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_FTPPASSWORD _storeFrontData) (JR.get-field f_ftpPassword this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTFTP _storeFrontData) (JR.get-field f_testFtp this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTFTPPATH _storeFrontData) (JR.send (JR.get-field f_testFtpPath this) jm_toString_0))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTFTPUSERNAME _storeFrontData) (JR.get-field f_testFtpUserName this))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_TESTFTPPASSWORD _storeFrontData) (JR.get-field f_testFtpPassword this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _dataHashMap jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _dataHashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getName_0)))))
    (define/public (jm_getContextConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_contextConfigurationInterface this)))))
    (define/public (jm_setContextConfigurationInterface_1 _contextConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contextConfigurationInterface this _contextConfigurationInterface))))))
(define (StoreFront.jclassValue) StoreFront%)
(JR.registerType "StoreFront" StoreFront%)

(define StoreFront.jcell_RESOURCES 'jnone)
(define (StoreFront.jstatic_RESOURCES)
  (when (eq? StoreFront.jcell_RESOURCES 'jnone) (set! StoreFront.jcell_RESOURCES (JR.concat " Resources" (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))))
  StoreFront.jcell_RESOURCES)
(define (StoreFront.jsetstatic_RESOURCES value) (set! StoreFront.jcell_RESOURCES value))

(define (StoreFront.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_abPathUtil this (AbPathUtil.jm_getInstance_0))
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_basketName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_homeHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_homeHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_hostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_hostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testHomeHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testHomeHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_imagePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_staticPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_categoryPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_inventoryControl this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    
    (set-field! f_subStores this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_tagLocation this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_packageLocation this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftp this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftpPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_ftpUserName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftpPassword this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtp this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtpPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testFtpUserName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtpPassword this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_timeCreated this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_lastModified this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_MINCHAR this 0)
    (set-field! f_MINSTORENAMELENGTH this 1)
    (set-field! f_MAXCHAR this 255)
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_ONE_EMPTY_STRING_ARRAY this (JR.get-field f_ONE_EMPTY_STRING_ARRAY (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contextConfigurationInterface this (ContextConfiguration.jnew_0)))))
(define (StoreFront.jnew_0)
  (define this (new StoreFront% [jclass "StoreFront"]))
  (StoreFront.jinit_0 this)
  this)

(define (StoreFront.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_request)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_abPathUtil this (AbPathUtil.jm_getInstance_0))
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_basketName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_homeHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_homeHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_hostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_hostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testHomeHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testHomeHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_imagePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_staticPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_categoryPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_inventoryControl this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    
    (set-field! f_subStores this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_tagLocation this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_packageLocation this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftp this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftpPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_ftpUserName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftpPassword this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtp this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtpPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testFtpUserName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtpPassword this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_timeCreated this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_lastModified this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_MINCHAR this 0)
    (set-field! f_MINSTORENAMELENGTH this 1)
    (set-field! f_MAXCHAR this 255)
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_ONE_EMPTY_STRING_ARRAY this (JR.get-field f_ONE_EMPTY_STRING_ARRAY (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 (JR.send (RequestParams.jnew_1 _request) jm_toHashMap_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "TWB- needs update for adding and updating context configuration - currently defaults to admin context config" this "StoreFront")))
        (JR.send this jm_setContextConfigurationInterface_1 (JR.send (ContextConfigurationInterfaceFactory.jm_getInstance_0) jm_getInstance_1 "Admin"))))) jp1)]
        [else
         ((lambda (_hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_abPathUtil this (AbPathUtil.jm_getInstance_0))
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_basketName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_homeHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_homeHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_hostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_hostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testHomeHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testHomeHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testHostName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testHostNamePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_imagePath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_staticPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_categoryPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_inventoryControl this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    
    (set-field! f_subStores this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_tagLocation this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_packageLocation this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftp this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftpPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_ftpUserName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_ftpPassword this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtp this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtpPath this (JR.get-field f_NO_ABPATH (JR.get-field f_abPathUtil this)))
    (set-field! f_testFtpUserName this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_testFtpPassword this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_timeCreated this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_lastModified this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_MINCHAR this 0)
    (set-field! f_MINSTORENAMELENGTH this 1)
    (set-field! f_MAXCHAR this 255)
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_ONE_EMPTY_STRING_ARRAY this (JR.get-field f_ONE_EMPTY_STRING_ARRAY (StringUtil.jm_getInstance_0)))
    (let ([_domDocumentString JR.null][_document JR.null])
      (let/ec jreturn
        (JR.send this jm_getFormData_1 _hashMap)
        (set! _domDocumentString (JR.send _hashMap jm_get_1 (JR.get-field f_CONFIGURATION (StoreFrontData.jm_getInstance_0))))
        (when (JR.null? _domDocumentString)
            (begin
            (set! _document (DomDocumentHelper.jm_create_1 _domDocumentString))
            (JR.send this jm_setContextConfigurationInterface_1 (JR.send (ContextConfigurationInterfaceFactory.jm_getInstance_0) jm_getInstance_1 _document))))))) jp1)]))

(define (StoreFront.jnew_1 jp1)
  (define this (new StoreFront% [jclass "StoreFront"]))
  (StoreFront.jinit_1 this jp1)
  this)



