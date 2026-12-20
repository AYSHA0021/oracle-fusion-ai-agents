{
  "toolId": "999000000000041",
  "$context": {
    "etag": "1"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-11-10",
  "toolCode": "ASSIGNMENT_ASSIGN_BY_CHAT",
  "name": "Assignment Assign by chat",
  "description": ".",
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
          "description": ".",
          "name": "Assignment Assign",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": ".",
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
              "name": "supplier_site_id",
              "isToken": true,
              "location": "path",
              "required": true,
              "requiredLocked": true,
              "source": "resourcePath"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "ClientBUId",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "BillToBUId",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{supplier_id}/child/sites/{supplier_site_id}/child/assignments",
          "bodyTemplate": "{\n  \"ClientBUId\": \"{ClientBUId}\",\n  \"BillToBUId\": \"{BillToBUId}\"\n}",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": []
        }
      ],
      "instanceURL": "https://your-pod.fa.ocs.oraclecloud.com",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "basic",
        "credentialKey": "FAI_REST_TOOL_ASSIGNMENT_ASSIGN_BY_CHAT",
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
