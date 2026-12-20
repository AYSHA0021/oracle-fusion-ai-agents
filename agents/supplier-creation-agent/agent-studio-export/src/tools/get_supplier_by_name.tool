{
  "toolId": "999000000000042",
  "$context": {
    "etag": "23"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-11-12",
  "toolCode": "GET_SUPPLIER_BY_NAME",
  "name": "GEt_supplier",
  "description": "Read-only access to Oracle Fusion suppliers. Search a supplier by name or supplier number (SEARCH_SUPPLIER), then use SupplierId to get the supplier header, sites, contacts and addresses.",
  "family": "COMMON",
  "product": "OTHER",
  "type": "EXTERNAL_REST",
  "status": "PUBLISHED",
  "seededFlag": false,
  "version": 1,
  "userInputRequiredFlag": false,
  "userInputMessage": "",
  "subType": "",
  "namespace": "COMMON.OTHER",
  "specification": {
    "baseObjectCode": "",
    "customFlag": false,
    "jsonSchemaName": "Tool.spec",
    "jsonSchemaVersion": "1",
    "businessObjectMetadata": {
      "functions": []
    },
    "externalRestMetadata": {
      "endpoints": [
        {
          "description": ".",
          "name": "SEARCH_SUPPLIER_BY_NAME",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "Search suppliers by name. Returns SupplierId, Supplier name, Supplier Number and Status",
              "name": "SupplierName",
              "isToken": true,
              "location": "query",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers?q=Supplier%20LIKE%20%27%25{SupplierName}%25%27&limit=25",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        },
        {
          "description": "Get the full header details of one supplier using SupplierId from SEARCH_SUPPLIER.",
          "name": "GET_SUPPLIER_BY_ID",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "SupplierId",
              "isToken": true,
              "location": "path",
              "required": true,
              "requiredLocked": true,
              "source": "resourcePath"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{SupplierId}",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        },
        {
          "description": "List all sites of a supplier. To find one site, pass q with the site name. Returns SupplierSiteId, needed for site details and BU assignments.",
          "name": "GET_SUPPLIER_SITES",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": ".",
              "name": "SupplierId",
              "isToken": true,
              "location": "path",
              "required": true,
              "requiredLocked": true,
              "source": "resourcePath"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{SupplierId}/child/sites?onlyData=true&limit=100",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        },
        {
          "description": "List all contacts of a supplier (name, email, phone).",
          "name": "GET_SUPPLIER_CONTACTS",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": ".",
              "name": "SupplierId",
              "isToken": true,
              "location": "path",
              "required": true,
              "requiredLocked": true,
              "source": "resourcePath"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{SupplierId}/child/contacts?onlyData=true&limit=100",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        },
        {
          "description": "This will get supplier Address",
          "name": "GET_SUPPLIER_ADDRESS",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": ".",
              "name": "SupplierId",
              "isToken": true,
              "location": "path",
              "required": true,
              "requiredLocked": true,
              "source": "resourcePath"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{SupplierId}/child/addresses?onlyData=true&limit=100",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        },
        {
          "description": "Get a supplier by its Supplier Number. Returns supplier details",
          "name": "GET_SUPPLIER_BY_NUMBER",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": ".",
              "name": "SupplierNumber",
              "isToken": true,
              "location": "query",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers?q=SupplierNumber='{SupplierNumber}'&onlyData=true&fields=SupplierId,SupplierPartyId,Supplier,SupplierNumber,AlternateName,SupplierType,BusinessRelationship,Status,TaxpayerId,TaxOrganizationType,CreationDate",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        }
      ],
      "instanceURL": "https://your-pod.fa.ocs.oraclecloud.com/",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "basic",
        "credentialKey": "FAI_REST_TOOL_GET_SUPPLIER_BY_NAME",
        "userName": "admin.user"
      }
    },
    "mcpConfig": {
      "credentialId": "",
      "credentialType": "none",
      "instanceURL": "",
      "tools": [],
      "type": "sse"
    },
    "kmConnectorConfig": {
      "connectorReferenceKey": "",
      "externalDocId": "",
      "externalDocVersionId": "",
      "type": "",
      "filters": [],
      "tools": []
    },
    "ragDocumentMetadata": {
      "authorization": {},
      "content": {},
      "contentArray": []
    },
    "sourceObjectCode": "",
    "uiInput": {
      "responseSpec": "",
      "uiPatternSpec": "",
      "uiPatternType": "",
      "userInputType": ""
    }
  },
  "retrievalDocuments": [],
  "messageDeliveryOptions": []
}
