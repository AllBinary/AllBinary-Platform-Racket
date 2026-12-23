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
;; package org.allbinary.logic.communication.http.request

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/util/Set.rkt"
  "./RequestParams.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_INDEX DomData.jstatic_VALUE)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2 DomSearchHelper.jm_getAllNodesNoThrow_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3 ModDomHelper.jm_createTextNode_3)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./NameSpaceRequestParamData.rkt" (NameSpaceRequestParamData.jstatic_VALUE NameSpaceRequestParamData.jstatic_NAME NameSpaceRequestParamData.jstatic_DOCUMENT)])
(lazy-require ["./NameSpaceRequestParam.rkt" (NameSpaceRequestParam.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./RequestParams.rkt"))

;containing string values and other hashmaps of the like
(define NameSpaceRequestParams%
  (class RequestParams%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.NameSpaceRequestParams")
    (define/public (jm_createPackageNode_3 _document _packageName _packagePropertiesHashMap)
    (let ([_node JR.null][_propertyKeySet JR.null][_propertyKeySetArray JR.null][_size JR.null][_propertyName JR.null][_propertyValue JR.null][_propertyNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 _packageName))
        (set! _propertyKeySet (JR.send _packagePropertiesHashMap jm_keySet_0))
        (set! _propertyKeySetArray (JR.send _propertyKeySet jm_toArray_0))
        (set! _size (JR.length _propertyKeySetArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _propertyName (vector-ref _propertyKeySetArray _index))
            (set! _propertyValue (JR.send _packagePropertiesHashMap jm_get_1 _propertyName))
            (set! _propertyNode (ModDomHelper.jm_createTextNode_3 _document _propertyName _propertyValue))
            (JR.send _node jm_appendChild_1 _propertyNode))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_createPackageMultiNode_4 _document _nameSpaceRequestParam _packageName _packagePropertiesHashMap)
    (let ([_beginIndex JR.null][_indexValue JR.null][_multiElementPackage JR.null][_selectedValue JR.null][_propertyValue JR.null][_nextNode JR.null][_indexNode JR.null])
      (let/ec jreturn
        (set! _beginIndex (JR.indexOf _packageName (char->integer #\[)))
        (set! _indexValue (JR.substring _packageName (JR.i32 (+ _beginIndex 1)) (JR.i32 (- (string-length _packageName) 1))))
        (set! _multiElementPackage (JR.substring _packageName 0 _beginIndex))
        (set! _selectedValue (JR.send _nameSpaceRequestParam jm_getValue_0))
        (set! _propertyValue (JR.send _packagePropertiesHashMap jm_get_1 (DomData.jstatic_VALUE)))
        (when (not (eq? (JR.compareTo _propertyValue (NameSpaceRequestParamData.jstatic_VALUE)) 0))
            (begin
            (set! _selectedValue _propertyValue)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "\nAppending Multinode Element: " _multiElementPackage) "[") _indexValue) "] ") _selectedValue) this "createPackageMultiNode")))
        (set! _nextNode (ModDomHelper.jm_createNameValueNodes_3 _document _multiElementPackage _selectedValue))
        (set! _indexNode (ModDomHelper.jm_createTextNode_3 _document (DomData.jstatic_INDEX) _indexValue))
        (JR.send _nextNode jm_appendChild_1 _indexNode)
        (jreturn _nextNode))))
    (define/public (jm_getRootNode_3 _rootElementPackage _packagePropertiesHashMap _document)
    (let ([_rootNode JR.null][_node JR.null])
      (let/ec jreturn
        (set! _rootNode (DomSearchHelper.jm_getNodeNoThrow_2 _rootElementPackage (JR.send _document jm_getChildNodes_0)))
        (if (JR.null? _rootNode)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat "\nAppending Document Root: " "\nElementName: ") _rootElementPackage) "\nProperties: ") (JR.send _packagePropertiesHashMap jm_toString_0)) this "getRootNode")))
            (set! _node (JR.send this jm_createPackageNode_3 _document _rootElementPackage _packagePropertiesHashMap))
            (JR.send _document jm_appendChild_1 _node)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nAppended Document Created: " (XmlDocumentHelper.jm_toString_1 _document)) this "getRootNode")))
            (jreturn _node))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "\nUsing Existing Root Node" this "getRootNode")))
            (jreturn _rootNode))))))
    (define/public (jm_addNewProperties_3 _document _node _nextPackagePropertiesHashMap)
    (let ([_propertyNameSet JR.null][_propertyNameSetArray JR.null][_size JR.null][_nextPropertyName JR.null][_propertyValue JR.null][_valueNode JR.null][_newPropertyNode JR.null][_existingElementNodeTextNodeValue JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "\nAdding Any New Properties: ") jm_append_1 (JR.send _nextPackagePropertiesHashMap jm_toString_0)) jm_append_1 "\nto node: ") jm_append_1 (JR.send _node jm_getNodeName_0)) jm_toString_0) this "addNewProperties")))
        (set! _propertyNameSet (JR.send _nextPackagePropertiesHashMap jm_keySet_0))
        (set! _propertyNameSetArray (JR.send _propertyNameSet jm_toArray_0))
        (set! _size (JR.length _propertyNameSetArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextPropertyName (vector-ref _propertyNameSetArray _index))
            (set! _propertyValue (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 (JR.send _nextPackagePropertiesHashMap jm_get_1 _nextPropertyName)))
            (set! _valueNode (DomSearchHelper.jm_getNodeNoThrow_2 _nextPropertyName (JR.send _node jm_getChildNodes_0)))
            (if (not (JR.null? _valueNode))
                (begin
                (set! _existingElementNodeTextNodeValue (DomNodeHelper.jm_getTextNodeValue_1 _valueNode))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "\nIf property: \"" _nextPropertyName) " is the same as:\n") "Node: ") (JR.str (JR.send _node jm_getNodeName_0))) " then: ") _propertyValue) "==") _existingElementNodeTextNodeValue) this "addNewProperties")))
                (when (not (eq? (JR.compareTo _propertyValue _existingElementNodeTextNodeValue) 0))
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "At least one Property from NameSpaceRequest Package was different from Node" this "addNewProperties")))
                    (raise (JR.newException "Exception" "Property Modifications Should Not Occur")))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Adding a new Property: " _nextPropertyName) "=") _propertyValue) this "addNewProperties")))
                (set! _newPropertyNode (ModDomHelper.jm_createTextNode_3 _document _nextPropertyName _propertyValue))
                (JR.send _node jm_appendChild_1 _newPropertyNode))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_isElementValueTextNodeEqual_2 _nextPackagePropertiesHashMap _node)
    (let ([_propertyValue JR.null][_valueNode JR.null][_existingElementNodeTextNodeValue JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "\nComparing the value property in: " (JR.send _nextPackagePropertiesHashMap jm_toString_0)) "\nto node child leaves of node: ") (JR.str (JR.send _node jm_getNodeName_0))) this "isElementValueTextNodeEqual")))
        (set! _propertyValue (JR.send _nextPackagePropertiesHashMap jm_get_1 (DomData.jstatic_VALUE)))
        (set! _valueNode (DomSearchHelper.jm_getNodeNoThrow_2 (DomData.jstatic_VALUE) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _valueNode))
            (begin
            (set! _existingElementNodeTextNodeValue (DomNodeHelper.jm_getTextNodeValue_1 _valueNode))
            (when (eq? (JR.compareTo _propertyValue _existingElementNodeTextNodeValue) 0)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Value Node is the same" this "isElementValueTextNodeEqual")))
                (jreturn #t))))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_isElementValueTextNodeUnique_2 _nextPackagePropertiesHashMap _elementNodeVector)
    (let ([_size JR.null][_existingElementNode JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "\nComparing Properties of: " (JR.str (JR.send _elementNodeVector jm_size_0))) " Nodes") this "isElementValueTextNodeUnique")))
        (set! _size (JR.send _elementNodeVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _existingElementNode (JR.send _elementNodeVector jm_get_1 _index))
            (when (JR.send this jm_isElementValueTextNodeEqual_2 _nextPackagePropertiesHashMap _existingElementNode)
                (begin
                (jreturn _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_addChildren_3 _document _rootNode _nameSpaceRequestParam)
    (let ([_node JR.null][_packageVector JR.null][_size JR.null][_nextPackageName JR.null][_nextPackagePropertiesHashMap JR.null][_elementNodeVector JR.null][_isElementValueTextNodeUniqueIndex JR.null][_nodeNameDuplicateNode JR.null][_nextNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node _rootNode)
        (set! _packageVector (JR.send _nameSpaceRequestParam jm_getPackages_0))
        (set! _size (JR.send _packageVector jm_size_0))
        (begin
            (set! _index 1)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextPackageName (JR.send _packageVector jm_get_1 _index))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "\nTrying to Add Child to Node: ") jm_append_1 (JR.send _node jm_getNodeName_0)) jm_append_1 "\nwith new PackageName: ") jm_append_1 _nextPackageName) jm_toString_0) this "addChildren")))
            (set! _nextPackagePropertiesHashMap (JR.send _nameSpaceRequestParam jm_getPackageProperties_1 _index))
            (set! _elementNodeVector (DomSearchHelper.jm_getAllNodesNoThrow_2 _nextPackageName (JR.send _node jm_getChildNodes_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "\nDocument Contains " (JR.str (JR.send _elementNodeVector jm_size_0))) " Node(s) With Same Name") this "addChildren")))
            (set! _isElementValueTextNodeUniqueIndex (JR.send this jm_isElementValueTextNodeUnique_2 _nextPackagePropertiesHashMap _elementNodeVector))
            (if (and (or (= (JR.send _elementNodeVector jm_size_0) 0) (= _isElementValueTextNodeUniqueIndex (JR.i32 (- 1)))) (not (JR.endsWith _nextPackageName (JR.get-field f_BRACKET_CLOSE (CommonSeps.jm_getInstance_0)))))
                (begin
                (set! _nextNode (JR.send this jm_createPackageNode_3 _document _nextPackageName _nextPackagePropertiesHashMap))
                (JR.send _node jm_appendChild_1 _nextNode)
                (set! _node _nextNode)
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nAppended Package: " (JR.str (JR.send _node jm_getNodeName_0))) this "addChildren")
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nAppended Document Created: " (XmlDocumentHelper.jm_toString_1 _document)) this "addChildren"))))
                (if (JR.endsWith _nextPackageName (JR.get-field f_BRACKET_CLOSE (CommonSeps.jm_getInstance_0)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Package is MultiNode: just append" this "addChildren")))
                (set! _nextNode (JR.send this jm_createPackageMultiNode_4 _document _nameSpaceRequestParam _nextPackageName _nextPackagePropertiesHashMap))
                (JR.send _node jm_appendChild_1 _nextNode)
                (set! _node _nextNode)
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nAppended Multinode Element: " (XmlDocumentHelper.jm_toString_1 _document)) this "addChildren"))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Value Node already exists: Now compare (properties to leaf nodes)" this "addChildren")))
                (set! _nodeNameDuplicateNode (JR.send _elementNodeVector jm_get_1 _isElementValueTextNodeUniqueIndex))
                (set! _node (JR.send this jm_addNewProperties_3 _document _nodeNameDuplicateNode _nextPackagePropertiesHashMap))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "\nDuplicate Node Found: Moving to next child ^" this "addChildre")))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _document))))
    (define/public (jm_addNameSpace_3 _key _value _document)
    (let ([_nameSpaceRequestParam JR.null][_packageVector JR.null][_size JR.null][_packageName JR.null][_packagePropertiesHashMap JR.null][_rootNode JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "NameSpace key: ") jm_append_1 _key) jm_append_1 " Value: ") jm_append_1 _value) jm_toString_0) this "addNameSpace")))
        (set! _nameSpaceRequestParam (NameSpaceRequestParam.jnew_2 _key _value))
        (set! _packageVector (JR.send _nameSpaceRequestParam jm_getPackages_0))
        (set! _size (JR.send _packageVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _packageName (JR.send _packageVector jm_get_1 _index))
            (set! _packagePropertiesHashMap (JR.send _nameSpaceRequestParam jm_getPackageProperties_1 (JR.send _packageVector jm_indexOf_1 _packageName)))
            (set! _rootNode (JR.send this jm_getRootNode_3 _packageName _packagePropertiesHashMap _document))
            (when (< _index (JR.i32 (- _size 1)))
                (begin
                (jreturn (JR.send this jm_addChildren_3 _document _rootNode _nameSpaceRequestParam)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _document))))
    (define/override (jm_toHashMap_0)
    (let ([_document JR.null][_hashMap JR.null][_keys JR.null][_keyArray JR.null][_keySize JR.null][_key JR.null][_anyType JR.null][_className JR.null][_values JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _keys (JR.send (JR.send this jm_getMap_0) jm_keySet_0))
        (set! _keyArray (JR.send _keys jm_toArray_0))
        (set! _keySize (JR.length _keyArray))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "NameSpace Request Size: " (JR.str (JR.send _keys jm_size_0))) this "toHashMap")))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _keySize)
                (let/ec jcontinue
            (set! _key (vector-ref _keyArray _i))
            (set! _anyType (JR.send (JR.send this jm_getMap_0) jm_get_1 _key))
            (set! _className (JR.javaClass _anyType))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Request Param Class: " _className) this "toHashMap")))
            (if (string? (JR.send (JR.send this jm_getMap_0) jm_get_1 _key))
                (begin
                (set! _value (JR.send (JR.send this jm_getMap_0) jm_get_1 _key))
                (if (< (JR.indexOf _key (NameSpaceRequestParamData.jstatic_NAME)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Not NameSpace key: " _key) " Value: ") _value) this "toHashMap()")))
                    (JR.send _hashMap jm_put_2 (JR.copyString _key) (JR.copyString _value)))
                    (begin
                    (set! _document (JR.send this jm_addNameSpace_3 (JR.copyString _key) (JR.copyString _value) _document)))))
                (when (vector? (JR.send (JR.send this jm_getMap_0) jm_get_1 _key))
                (begin
                (set! _values (JR.send (JR.send this jm_getMap_0) jm_get_1 _key))
                (if (< (JR.indexOf _key (NameSpaceRequestParamData.jstatic_NAME)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Not NameSpace key: " _key) " Value: ") (vector-ref _values 0)) this "toHashMap()")))
                    (JR.send _hashMap jm_put_2 (JR.copyString _key) (JR.copyString (vector-ref _values 0))))
                    (begin
                    (set! _document (JR.send this jm_addNameSpace_3 (JR.copyString _key) (JR.copyString (vector-ref _values 0)) _document))))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "NameSpaceRequestParams: " (JR.toString (JR.send this jm_getMap_0))) "\ntoHashMap(): ") (JR.send _hashMap jm_toString_0)) "\nDocument Created: ") (XmlDocumentHelper.jm_toString_1 _document)) this "toHashMap()")))
        (JR.send _hashMap jm_put_2 (NameSpaceRequestParamData.jstatic_DOCUMENT) _document)
        (jreturn _hashMap))))))
(define (NameSpaceRequestParams.jclassValue) NameSpaceRequestParams%)
(JR.registerType "NameSpaceRequestParams" NameSpaceRequestParams%)

(JR.registerClass! NameSpaceRequestParams% RequestParams% #f)

(define (NameSpaceRequestParams.jinit_0 this)
  (RequestParams.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Constructing empty" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (NameSpaceRequestParams.jnew_0)
  (JR.clinitChain RequestParams%)
  (define this (new NameSpaceRequestParams% [jclass "NameSpaceRequestParams"]))
  (NameSpaceRequestParams.jinit_0 this)
  this)

(define (NameSpaceRequestParams.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_httpServletRequest)
  (RequestParams.jinit_1 this _httpServletRequest)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Constructing from HttpServletRequest" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))) jp1)]
        [else
         ((lambda (_pageContext)
  (RequestParams.jinit_1 this _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Constructing from PageContext" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))) jp1)]))

(define (NameSpaceRequestParams.jnew_1 jp1)
  (JR.clinitChain RequestParams%)
  (define this (new NameSpaceRequestParams% [jclass "NameSpaceRequestParams"]))
  (NameSpaceRequestParams.jinit_1 this jp1)
  this)



