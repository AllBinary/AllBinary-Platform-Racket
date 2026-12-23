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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/Calendar.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/Long.rkt"
  "./TransformInfoInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1 DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/control/crypt/Encoder.rkt" (Encoder.jm_encode_1)])
(lazy-require ["../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/OutputTypeData.rkt" (OutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbFilePath.rkt" (AbFilePath.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/data/TransformInfoDataData.rkt" (TransformInfoDataData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig.rkt" (TransformInfoObjectConfig.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory.rkt" (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData.rkt" (TransformInfoTemplateData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/viewObject/TransformInfoObjectData.rkt" (TransformInfoObjectData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoInterface.rkt"))

(define TransformInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfo")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_isChild #f])
    (field [f_name JR.null])
    (field [f_storeName JR.null])
    (field [f_objectFileName JR.null])
    (field [f_anyType JR.null])
    (field [f_objectConfigFileName JR.null])
    (field [f_objectConfigInterface JR.null])
    (field [f_template JR.null])
    (field [f_templateFileName JR.null])
    (field [f_dataFileName JR.null])
    (field [f_data JR.null])
    (define/public (jm_override_1 _hashMap)
    (let ([_transformInfoData JR.null][_stringValidationUtil JR.null][_aName JR.null][_stringBuffer JR.null][_aStoreName JR.null][_aObjectFileName JR.null][_fileAbPath JR.null][_aObject JR.null][_fileDataString JR.null][_objectConfigFileName JR.null][_type JR.null][_aTemplateFileName JR.null][_aTemplate JR.null][_aDataFileName JR.null][_aData JR.null])
      (let/ec jreturn
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (set! _aName (JR.send _hashMap jm_get_1 (JR.get-field f_NAME _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aName))
            (begin
            (JR.set-field! f_name this _aName)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "TransformInfo properties overridden for: ")
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getName_0))
            (JR.send _stringBuffer jm_append_1 "\n properties: ")
            (JR.send _stringBuffer jm_append_1 (JR.send _hashMap jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "override(HashMap hashMap)")))
        (set! _aStoreName (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aStoreName))
            (begin
            (JR.set-field! f_storeName this _aStoreName)))
        (set! _aObjectFileName (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTFILENAME _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aObjectFileName))
            (begin
            (JR.set-field! f_objectFileName this _aObjectFileName)))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_storeName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (set! _fileAbPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _aObject (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECT _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aObject))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TransformInfo override view Object for: " (JR.send this jm_getName_0)) this "override(HashMap hashMap)")))
            (set! _fileDataString (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoObjectData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoObjectData.jm_getInstance_0))) jm_get_1 (AbPath.jnew_2 (JR.send _fileAbPath jm_toString_0) _aObject)))
            (when (not (JR.null? _fileDataString))
                (begin
                (JR.set-field! f_anyType this _fileDataString)))))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIG _transformInfoData))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TransformInfo override ObjectConfig for: " (JR.send this jm_getName_0)) this "override(HashMap hashMap)")))
            (JR.send this jm_setObjectConfig_1 (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIG _transformInfoData)))))
        (set! _objectConfigFileName (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _objectConfigFileName))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TransformInfo override ObjectConfig File for: " (JR.send this jm_getName_0)) this "override(HashMap hashMap)")))
            (JR.send this jm_setObjectConfigFile_1 _objectConfigFileName)))
        (set! _type (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (OutputTypeData.jm_getInstance_0))))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _type))
            (begin
            (when (JR.null? (JR.send this jm_getObjectConfigInterface_0))
                (begin
                (JR.send this jm_setObjectConfigInterface_1 (TransformInfoObjectConfig.jnew_1 this))))
            (JR.send (JR.send this jm_getObjectConfigInterface_0) jm_setOutputTypeName_1 _type)))
        (set! _aTemplateFileName (JR.send _hashMap jm_get_1 (JR.get-field f_TEMPLATEFILENAME _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aTemplateFileName))
            (begin
            (JR.set-field! f_templateFileName this _aTemplateFileName)))
        (set! _aTemplate (JR.send _hashMap jm_get_1 (JR.get-field f_TEMPLATE _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aTemplate))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TransformInfo override Template for: " (JR.send this jm_getName_0)) this "override(HashMap hashMap)")))
            (set! _fileDataString (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoTemplateData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoTemplateData.jm_getInstance_0))) jm_get_1 (AbPath.jnew_2 (JR.send _fileAbPath jm_toString_0) _aTemplate)))
            (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _fileDataString))
                (begin
                (JR.set-field! f_template this _fileDataString)))))
        (set! _aDataFileName (JR.send _hashMap jm_get_1 (JR.get-field f_DATAFILENAME _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aDataFileName))
            (begin
            (JR.set-field! f_dataFileName this _aDataFileName)))
        (set! _aData (JR.send _hashMap jm_get_1 (JR.get-field f_DATA _transformInfoData)))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _aData))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TransformInfo override Data for: " (JR.send this jm_getName_0)) this "override(HashMap hashMap)")))
            (set! _fileDataString (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoDataData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoDataData.jm_getInstance_0))) jm_get_1 (AbPath.jnew_2 (JR.send _fileAbPath jm_toString_0) _aData)))
            (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _fileDataString))
                (begin
                (JR.set-field! f_data this _fileDataString)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Name: ")
            (JR.send _stringBuffer jm_append_1 _aName)
            (JR.send _stringBuffer jm_append_1 "\nTemp Object File: ")
            (JR.send _stringBuffer jm_append_1 _aObject)
            (JR.send _stringBuffer jm_append_1 "\nTemp Object Config File: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getObjectConfigFilePath_0) jm_toString_0))
            (JR.send _stringBuffer jm_append_1 "\nTemp Template File: ")
            (JR.send _stringBuffer jm_append_1 _aTemplate)
            (JR.send _stringBuffer jm_append_1 "\nTemp Data File: ")
            (JR.send _stringBuffer jm_append_1 _aData)
            (JR.send _stringBuffer jm_append_1 "\nStore Name: ")
            (JR.send _stringBuffer jm_append_1 _aStoreName)
            (JR.send _stringBuffer jm_append_1 "\nObjectFile: ")
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectFile_0))
            (JR.send _stringBuffer jm_append_1 "->TransformInfo")
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "TransformInfoInterface(HashMap)")))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_log_0) this "override"))))))
    (define/public (jm_log_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Name: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_name this))
        (JR.send _stringBuffer jm_append_1 "\nObject File: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_objectFileName this))
        (JR.send _stringBuffer jm_append_1 "\nObject Config File Path: ")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectConfigFile_0))
        (JR.send _stringBuffer jm_append_1 "\nTemplate File: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_templateFileName this))
        (JR.send _stringBuffer jm_append_1 "\nData File: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_dataFileName this))
        (JR.send _stringBuffer jm_append_1 "\nStore Name: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_storeName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getObjectFile_0))
        (JR.send _stringBuffer jm_append_1 "->TransformInfo")
        (JR.send _stringBuffer jm_append_1 "TransformInfoInterface(HashMap)")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _value))))
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeName this)))))
    (define/public (jm_setObject_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_anyType this _anyType))))
    (define/public (jm_setObjectFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectFileName this _value))))
    (define/public (jm_setTemplate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_template this _value))))
    (define/public (jm_setTemplateFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_templateFileName this _value))))
    (define/public (jm_setObjectConfigFileName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectConfigFileName this _value))))
    (define/public (jm_setObjectConfigFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectConfigFileName this _value)
        (JR.send this jm_setObjectConfigInterface_1 (JR.send (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) this (JR.send this jm_getObjectConfigFilePath_0))))))
    (define/public (jm_setObjectConfig_1 _value)
    (let ([_document JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_1 _value))
        (JR.send this jm_setObjectConfigInterface_1 (JR.send (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) this _document)))))
    (define/public (jm_setDataFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dataFileName this _value))))
    (define/public (jm_setData_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_data this _value))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getObject_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_anyType this)))))
    (define/public (jm_getObjectFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_objectFileName this)))))
    (define/public (jm_getTemplate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_template this)))))
    (define/public (jm_getTemplateFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_templateFileName this)))))
    (define/public (jm_getTemplateFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbFilePath.jnew_1 (JR.send this jm_getTemplateFile_0))))))
    (define/public (jm_getObjectConfigFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbFilePath.jnew_1 (JR.send this jm_getObjectConfigFile_0))))))
    (define/public (jm_getDataFilePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbFilePath.jnew_1 (JR.send this jm_getDataFile_0))))))
    (define/public (jm_getObjectConfigFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_objectConfigFileName this)))))
    (define/public (jm_getData_0)
    (let ([_stringValidationUtil JR.null][_dataFileString JR.null][_fileData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (set! _dataFileString (JR.send this jm_getDataFile_0))
        (when (not (JR.send _stringValidationUtil jm_isEmpty_1 _dataFileString))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Could Not Load Data from: " (JR.str (JR.send this jm_getDataFile_0))) this "getData()" _e)))))])
                (set! _fileData (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoDataData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoDataData.jm_getInstance_0))) jm_get_1 (JR.send this jm_getDataFilePath_0)))
                (when (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.get-field f_data this)))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Data File overriding existing data: " (JR.str (JR.send this jm_getDataFilePath_0))) this "getData()")))))
                (JR.set-field! f_data this _fileData))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Could Not Preview Data: " (JR.get-field f_data this)) this "getData()" _e)))))])
            (if (not (JR.send _stringValidationUtil jm_isEmpty_1 (JR.get-field f_data this)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Data: " (XmlDocumentHelper.jm_toString_1 (DomDocumentHelper.jm_create_1 (JR.get-field f_data this)))) this "getData()"))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 "Name: ")
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_name this))
                    (JR.send _stringBuffer jm_append_1 "\nEmpty Data For: ")
                    (JR.send _stringBuffer jm_append_1 _dataFileString)
                    (JR.send _stringBuffer jm_append_1 "\nPath: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getDataFilePath_0) jm_toFileSystemString_0))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "getData()"))))))))
        (jreturn (JR.get-field f_data this)))))
    (define/public (jm_getDataDocument_0)
    (let ([_localData JR.null][_stringValidationUtil JR.null][_document JR.null])
      (let/ec jreturn
        (set! _localData (JR.send this jm_getData_0))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (JR.send _stringValidationUtil jm_isEmpty_1 _localData)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "No Data So Creating New Document" this "getDataDocument()")))
            (jreturn (DomDocumentHelper.jm_create_0)))
            (begin
            (set! _document (DomDocumentHelper.jm_create_1 _localData))
            (jreturn _document))))))
    (define/public (jm_getDataFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dataFileName this)))))
    (define/public (jm_toHashMap_0)
    (let ([_transformInfoData JR.null][_hashMap JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME _transformInfoData) (JR.get-field f_name this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_OBJECTFILENAME _transformInfoData) (JR.get-field f_objectFileName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_OBJECT _transformInfoData) (JR.get-field f_anyType this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData) (JR.send this jm_getObjectConfigFile_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_OBJECTCONFIG _transformInfoData) (Encoder.jm_encode_1 (JR.getBytes (JR.send (JR.send this jm_getObjectConfigInterface_0) jm_toString_0))))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TEMPLATEFILENAME _transformInfoData) (JR.get-field f_templateFileName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TEMPLATE _transformInfoData) (JR.get-field f_template this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DATAFILENAME _transformInfoData) (JR.get-field f_dataFileName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DATA _transformInfoData) (Encoder.jm_encode_1 (JR.getBytes (JR.get-field f_data this))))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _hashMap jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.get-field f_name this))
        (JR.send _vector jm_add_1 (JR.get-field f_storeName this))
        (JR.send _vector jm_add_1 (JR.get-field f_objectFileName this))
        (JR.send _vector jm_add_1 (JR.get-field f_anyType this))
        (JR.send _vector jm_add_1 (JR.send this jm_getObjectConfigFile_0))
        (JR.send _vector jm_add_1 (Encoder.jm_encode_1 (JR.getBytes (JR.send (JR.send this jm_getObjectConfigInterface_0) jm_toString_0))))
        (JR.send _vector jm_add_1 (JR.get-field f_templateFileName this))
        (JR.send _vector jm_add_1 (JR.get-field f_template this))
        (JR.send _vector jm_add_1 (JR.get-field f_dataFileName this))
        (JR.send _vector jm_add_1 (Encoder.jm_encode_1 (JR.getBytes (JR.get-field f_data this))))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _vector jm_add_1 _time)
        (JR.send _vector jm_add_1 _time)
        (jreturn _vector))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getName_0)))))
    (define/public (jm_setChild_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isChild this #t))))
    (define/public (jm_isChild_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isChild this)))))
    (define/public (jm_getObjectConfigInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_objectConfigInterface this)))))
    (define/public (jm_setObjectConfigInterface_1 _objectConfigInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectConfigInterface this _objectConfigInterface))))))
(define (TransformInfo.jclassValue) TransformInfo%)
(JR.registerType "TransformInfo" TransformInfo%)

(define (TransformInfo.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (set-field! f_isChild this #f)
    
    
    
    
    
    
    
    
    
    (set-field! f_data this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfo.jnew_0)
  (define this (new TransformInfo% [jclass "TransformInfo"]))
  (TransformInfo.jinit_0 this)
  this)

(define (TransformInfo.jinit_1 this _name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (set-field! f_isChild this #f)
    
    
    
    
    
    
    
    
    
    (set-field! f_data this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name))))
(define (TransformInfo.jnew_1 _name)
  (define this (new TransformInfo% [jclass "TransformInfo"]))
  (TransformInfo.jinit_1 this _name)
  this)

(define (TransformInfo.jinit_5 this _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (set-field! f_isChild this #f)
    
    
    
    
    
    
    
    
    
    (set-field! f_data this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.send this jm_setObjectFile_1 _objectFileName)
        (JR.send this jm_setObjectConfigFile_1 _objectConfigFileName)
        (JR.send this jm_setTemplateFile_1 _templateFileName)
        (JR.send this jm_setDataFile_1 _dataFileName))))
(define (TransformInfo.jnew_5 _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)
  (define this (new TransformInfo% [jclass "TransformInfo"]))
  (TransformInfo.jinit_5 this _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)
  this)



