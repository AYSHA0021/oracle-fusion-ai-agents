{
  "toolId": "999000000000037",
  "$context": {
    "etag": "4"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-11-02",
  "toolCode": "SUBMIT_SPEND_AUTH",
  "name": "Submit Spend Auth",
  "description": "\tSubmits a prospective supplier for spend authorization approval",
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
          "description": "Submit supplier for spend authorization approval",
          "name": "submit spend auth",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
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
              "name": "justification",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/suppliers/{supplier_id}/action/submitSpendAuthorizationRequest",
          "bodyTemplate": "{\n  \"justification\": \"{justification}\"\n}",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "application/vnd.oracle.adf.action+json"
            },
            {
              "name": "REST-Framework-Version",
              "value": "4"
            }
          ]
        }
      ],
      "instanceURL": "https://your-pod.fa.ocs.oraclecloud.com",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "basic",
        "credentialKey": "FAI_REST_TOOL_SUBMIT_SPEND_AUTH",
        "userName": "service.account"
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
