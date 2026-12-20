{
  "toolId": "999000000000040",
  "$context": {
    "etag": "31"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-09-21",
  "toolCode": "SITE_ASSIGN",
  "name": "Site Assign",
  "description": "abc",
  "family": "PRC",
  "product": "SUPPLIER",
  "type": "EXTERNAL_REST",
  "status": "PUBLISHED",
  "seededFlag": false,
  "version": 1,
  "userInputRequiredFlag": false,
  "userInputMessage": "",
  "subType": "",
  "namespace": "PRC.SUPPLIER",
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
          "description": "abc",
          "name": "site assign",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "abc",
              "name": "supplier_id",
              "isToken": true,
              "location": "path",
              "required": true,
              "requiredLocked": true,
              "source": "resourcePath"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "site_check",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "ProcurementBUId",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "SupplierAddressId",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{supplier_id}/child/sites",
          "bodyTemplate": "{\n  \"SupplierSite\": \"{site_check}\",\n  \"ProcurementBUId\": \"{ProcurementBUId}\",\n  \"SupplierAddressId\": \"{SupplierAddressId}\",\n  \"SupplierAddressName\": \"PRIMARY\",\n  \"SitePurposePurchasingFlag\": true,\n  \"SitePurposePayFlag\": true\n}",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": []
        }
      ],
      "instanceURL": "https://your-pod.fa.ocs.oraclecloud.com/",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "basic",
        "credentialKey": "FAI_REST_TOOL_SITE_ASSIGN",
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
